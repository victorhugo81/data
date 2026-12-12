"""
Roster sync: turn a student information system (SIS) export into
one set of CSV roster files per third-party app.

Usage:  python roster_sync.py sis_day1
"""

import csv
import sys
from datetime import datetime
from pathlib import Path

VALID_GRADES = {"K"} | {str(n) for n in range(1, 13)}
REQUIRED = ["student_id", "first_name", "last_name", "grade", "school_id", "status"]
STUDENT_EMAIL_DOMAIN = "@students.example.org"
MAX_REMOVE_SHARE = 0.2   # stop if more than 20% of an app's students would disappear
EXPORT_FOLDER = Path("exports")
LOG_FILE = Path("sync_log.csv")

# Each app gets only the schools, subjects, and columns it needs.
# student_columns maps the app's column name -> the SIS column name.
VENDORS = {
    "reading_app": {
        "schools": {"101"},
        "subjects": {"ELA"},
        "student_columns": {
            "Student ID": "student_id",
            "First Name": "first_name",
            "Last Name": "last_name",
            "Grade": "grade",
        },
    },
    "math_app": {
        "schools": {"201"},
        "subjects": {"Math"},
        "student_columns": {
            "sis_id": "student_id",
            "given_name": "first_name",
            "family_name": "last_name",
            "grade_level": "grade",
            "email": "email",
        },
    },
}


def read_csv(path):
    """Reads a CSV file into a list of dictionaries, trimming extra spaces."""
    # utf-8-sig also handles the hidden marker Excel adds to the start of UTF-8 files
    with open(path, newline="", encoding="utf-8-sig") as file:
        return [
            {key.strip(): (value or "").strip() for key, value in row.items()}
            for row in csv.DictReader(file)
        ]


def write_csv(path, rows, columns):
    """Writes a list of dictionaries to a CSV file with the given columns."""
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=columns)
        writer.writeheader()
        writer.writerows(rows)


def validate_students(rows):
    """Returns (active students by ID, list of problems found)."""
    students, problems, seen = {}, [], set()
    for line, row in enumerate(rows, start=2):   # line 1 is the header
        missing = [column for column in REQUIRED if not row.get(column)]
        if missing:
            problems.append(f"line {line}: {row.get('student_id')} is missing {', '.join(missing)}")
            continue
        student_id = row["student_id"]
        if student_id in seen:
            problems.append(f"line {line}: duplicate student_id {student_id}")
            continue
        seen.add(student_id)
        if row["grade"] not in VALID_GRADES:
            problems.append(f"line {line}: {student_id} has grade {row['grade']!r}")
            continue
        if row["email"] and not row["email"].endswith(STUDENT_EMAIL_DOMAIN):
            problems.append(f"line {line}: {student_id} has a non-district email")
            continue
        if row["status"] == "active":
            students[student_id] = row
    return students, problems


def build_export(config, students, teachers, sections, enrollments):
    """Returns the student, class, and enrollment rows for one app."""
    classes = [
        section for section in sections
        if section["school_id"] in config["schools"] and section["subject"] in config["subjects"]
    ]
    class_ids = {section["section_id"] for section in classes}
    links = [
        row for row in enrollments
        if row["section_id"] in class_ids and row["student_id"] in students
    ]
    enrolled = sorted({row["student_id"] for row in links})

    student_rows = [
        {app_col: students[sid][sis_col] for app_col, sis_col in config["student_columns"].items()}
        for sid in enrolled
    ]
    class_rows = [
        {
            "class_id": section["section_id"],
            "class_name": section["course_name"],
            "teacher_id": section["teacher_id"],
            "teacher_email": teachers[section["teacher_id"]]["email"],
        }
        for section in classes
    ]
    enrollment_rows = [{"class_id": row["section_id"], "student_id": row["student_id"]} for row in links]
    return student_rows, class_rows, enrollment_rows


def compare(old_rows, new_rows, key):
    """Returns the IDs that were added, changed, and removed since the last sync."""
    old = {row[key]: row for row in old_rows}
    new = {row[key]: row for row in new_rows}
    added = [k for k in new if k not in old]
    changed = [k for k in new if k in old and new[k] != old[k]]
    removed = [k for k in old if k not in new]
    return added, changed, removed


def log_sync(vendor, students, added, changed, removed, result):
    """Appends one line per app and run to sync_log.csv."""
    new_file = not LOG_FILE.exists()
    with open(LOG_FILE, "a", newline="", encoding="utf-8") as file:
        writer = csv.writer(file)
        if new_file:
            writer.writerow(["timestamp", "vendor", "students", "added", "changed", "removed", "result"])
        writer.writerow([datetime.now().isoformat(timespec="seconds"), vendor, students,
                         len(added), len(changed), len(removed), result])


def main(sis_folder):
    sis = Path(sis_folder)
    students, problems = validate_students(read_csv(sis / "students.csv"))
    teachers = {row["teacher_id"]: row for row in read_csv(sis / "teachers.csv")}
    sections = read_csv(sis / "sections.csv")
    enrollments = read_csv(sis / "enrollments.csv")

    print(f"SIS export: {len(students)} active students, problems found: {len(problems)}")
    for problem in problems:
        print("  SKIPPED", problem)

    for vendor, config in VENDORS.items():
        folder = EXPORT_FOLDER / vendor
        student_rows, class_rows, enrollment_rows = build_export(
            config, students, teachers, sections, enrollments)

        key = next(iter(config["student_columns"]))   # the app's ID column
        old_file = folder / "students.csv"
        old_rows = read_csv(old_file) if old_file.exists() else []
        added, changed, removed = compare(old_rows, student_rows, key)

        if old_rows and len(removed) > len(old_rows) * MAX_REMOVE_SHARE:
            print(f"{vendor}: STOPPED, {len(removed)} of {len(old_rows)} students would be "
                  "removed. Check the SIS export; the last files were kept.")
            log_sync(vendor, len(student_rows), added, changed, removed, "stopped")
            continue

        write_csv(folder / "students.csv", student_rows, list(config["student_columns"]))
        write_csv(folder / "classes.csv", class_rows,
                  ["class_id", "class_name", "teacher_id", "teacher_email"])
        write_csv(folder / "enrollments.csv", enrollment_rows, ["class_id", "student_id"])
        log_sync(vendor, len(student_rows), added, changed, removed, "ok")

        print(f"{vendor}: {len(student_rows)} students, {len(class_rows)} classes "
              f"(added {added or 'none'}, changed {changed or 'none'}, removed {removed or 'none'})")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("Usage: python roster_sync.py <sis folder>")
    main(sys.argv[1])
