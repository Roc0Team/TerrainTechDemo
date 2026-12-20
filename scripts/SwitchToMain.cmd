@echo off
for %%I in ("%~dp0..") do set "rootpath=%%~fI"

set project=TerrainTechDemo
	echo %project%
	cd /D "%rootpath%"
	git checkout main
	git branch -a

set project=TheWorld_Viewer
	echo %project%
	cd /D "%rootpath%\%project%"
	git checkout main
	git branch -a

set project=TheWorld_GDN_Viewer
	echo %project%
	cd /D "%rootpath%\%project%"
	git checkout main
	git branch -a

set project=TheWorld_MapManager
	echo %project%
	cd /D "%rootpath%\%project%"
	git checkout main
	git branch -a

set project=TheWorld_MapManager_UnitTest
	echo %project%
	cd /D "%rootpath%\%project%"
	git checkout main
	git branch -a

set project=TheWorld_Utils
	echo %project%
	cd /D "%rootpath%\%project%"
	git checkout main
	git branch -a

set project=TheWorld_Utils_UnitTest
	echo %project%
	cd /D "%rootpath%\%project%"
	git checkout main
	git branch -a

pause