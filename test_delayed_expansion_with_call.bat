@echo off

setlocal ENABLEDELAYEDEXPANSION

set A=123

set "B=%%A%% / ^!A^!"

call echo;%B%
call echo;!B!
