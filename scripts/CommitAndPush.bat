@echo off

set "msg=%~1"
if "%~1" == "" set msg=msg not set

for %%I in ("%~dp0..") do set "rootpath=%%~fI"
cd /D "%rootpath%"

set command=call "%~dp0Commit.bat" "%msg%" Push
rem echo %command%
%command%