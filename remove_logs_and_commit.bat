@echo off
REM This script removes flutter_*.log files from the git repository and commits the removal.
REM Run this script from the repository root using Windows cmd.
necho Removing flutter log files from git (if tracked)...
ngit rm -f flutter_01.log flutter_02.log flutter_03.log
nIF %ERRORLEVEL% NEQ 0 (
  echo git rm returned non-zero (files may be untracked). Proceeding.
) ELSE (
  echo git rm succeeded.
)
necho Committing removal...
ngit commit -m "chore: remove flutter log files" || echo No changes to commit.
echo Done. If you want to permanently delete the files locally, run:
necho del /Q flutter_01.log flutter_02.log flutter_03.log
nPAUSE

