@echo off

setlocal

chcp.com 65001

rem does not recognize BOM
call :TYPE "%~dp0test-utf8-bom.txt"

rem OK
call :TYPE "%~dp0test-utf8.txt"

rem OK
call :TYPE "%~dp0test-utf16le-bom.txt"

rem does not recognize
call :TYPE "%~dp0test-utf16le.txt"

rem does not recognize
call :TYPE "%~dp0test-utf16be-bom.txt"

rem does not recognize
call :TYPE "%~dp0test-utf16be.txt"

exit /b 0

:TYPE
echo;--- %~nx1
type %* | "%SystemRoot%\System32\findstr.exe" /R /C:"^"
echo;---
