# Working With JSON and CSV Data in PowerShell

Sample files for [Working With JSON and CSV Data in PowerShell](https://victorhugosolis.com/posts/powershell-working-with-json-and-csv-data-files/).

## Files

| File | Description |
|---|---|
| `computers.csv` | A small computer inventory: 7 computers with department, operating system, RAM, and the date each was last seen on the network |
| `settings.json` | An application settings file with nested objects and a list of servers, used for the read, modify, and save examples |

Download both files into one folder, open PowerShell 7 in that folder, and follow the post. The examples also work in Windows PowerShell 5.1, except where the post says they need PowerShell 7 (`-AsHashtable` and `-AsArray`).

The "modify" example overwrites `settings.json`, so download it again if you want to start over.
