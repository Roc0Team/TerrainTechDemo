@echo off
for %%I in ("%~dp0..") do set "rootpath=%%~fI"
set "viewerpath=%rootpath%\TheWorld_Viewer"
cd /D "%viewerpath%"

call "%~dp0!startEditor.bat" noedit noproject

