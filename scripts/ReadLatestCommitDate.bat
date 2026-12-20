@echo off
for %%I in ("%~dp0..") do set "rootpath=%%~fI"

rem 	git log -1 --format="%at" | xargs -I{} date -d @{} +%Y/%m/%d_%H:%M:%S

set project=TerrainTechDemo
	echo %project%
	cd /D "%rootpath%"
	git log -1
	git -v

set project=TheWorld_Viewer
	echo %project%
	cd /D "%rootpath%\%project%"
	git log -1
	git -v

set project=TheWorld_GDN_Viewer
	echo %project%
	cd /D "%rootpath%\%project%"
	git log -1
	git -v

set project=TheWorld_MapManager
	echo %project%
	cd /D "%rootpath%\%project%"
	git log -1
	git -v

set project=TheWorld_MapManager_UnitTest
	echo %project%
	cd /D "%rootpath%\%project%"
	git log -1
	git -v

set project=TheWorld_Utils
	echo %project%
	cd /D "%rootpath%\%project%"
	git log -1
	git -v

set project=TheWorld_Utils_UnitTest
	echo %project%
	cd /D "%rootpath%\%project%"
	git log -1
	git -v

pause