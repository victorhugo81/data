# K-12 Roster Sync With Python and CSV

Sample files for [K-12 Data Management: Syncing Third-Party Apps With Python and CSV](https://victorhugosolis.com/posts/k12-schools-third-party-apps-roster-sync-python-csv/).

All names, IDs, and email addresses are made up.

## Files

| File or folder | Description |
|---|---|
| `roster_sync.py` | The sync script from the post. It only uses Python's standard library. |
| `sis_day1/` | The first SIS export: `students.csv`, `teachers.csv`, `sections.csv`, and `enrollments.csv`. Four student rows have problems on purpose (a missing last name, a duplicate row, an invalid grade, and a personal email address). |
| `sis_day2/` | The next export: three of those problems are fixed, one student withdrew, one changed their last name, and a new student enrolled. |
| `sis_bad/` | A broken export that only contains one school's students, used to show the safety check that stops a sync. |

## Running it

Download the folder, open a terminal in it, and run the three exports in order:

```bash
python roster_sync.py sis_day1
python roster_sync.py sis_day2
python roster_sync.py sis_bad
```

The script writes one folder per app under `exports/` and appends a line per app to `sync_log.csv`. Delete both to start over. Tested with Python 3.9 and 3.14.
