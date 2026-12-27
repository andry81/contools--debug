@echo off

setlocal DISABLEEXTENSIONS

if "%CMDEXTVERSION%" == "" (
  echo;%0: error: `cmd.exe` extensions must be enabled.
  "%SystemRoot%\System32\cmd.exe" /D /c exit 255 & goto : 2>nul & rem `exit /b 255` replacement for disabled extensions
) >&2

echo unreachable code
