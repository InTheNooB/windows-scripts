# windows-scripts

Small Windows scripts (mostly PowerShell) for stuff I want to automate or disable.

## Run a script

- Open **PowerShell as Administrator** (some scripts write to `HKLM`).
- Run from the repo folder:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\script-name.ps1
```

## Scripts

- **`disable-start-bing-search.ps1`**: Disables web/Bing results in Windows Start/Search (touches registry + restarts Explorer).

## Notes

- These scripts may change registry/policies. Read them before running.
- If something doesn’t apply immediately, try logging out/in or rebooting.

