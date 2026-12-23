@echo off
setlocal
set "ELECTRON_RUN_AS_NODE="
cd /d "%~dp0"
set "PATH=%~dp0tmp\node-v24.16.0-win-x64;%PATH%;%ProgramFiles%\Git\bin"
set "NG_CLI_ANALYTICS=false"
if "%~1"=="" goto launch
call "%~dp0tmp\node-v24.16.0-win-x64\npm.cmd" %*
exit /b %errorlevel%

:launch
call "%~dp0tmp\node-v24.16.0-win-x64\npm.cmd" start
exit /b %errorlevel%
