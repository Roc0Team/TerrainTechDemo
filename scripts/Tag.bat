@echo off
for %%I in ("%~dp0..") do set "rootpath=%%~fI"

rem set TAG=wip-2026-10-27
rem set TAG=v0.1.1
set TAG=before-porting-to-linux

set project=TerrainTechDemo
	echo %project%
	cd /D "%rootpath%"
	git tag %TAG%

set project=TheWorld_Viewer
	echo %project%
	cd /D "%rootpath%\%project%"
	git tag %TAG%

set project=TheWorld_GDN_Viewer
	echo %project%
	cd /D "%rootpath%\%project%"
	git tag %TAG%

set project=TheWorld_MapManager
	echo %project%
	cd /D "%rootpath%\%project%"
	git tag %TAG%

set project=TheWorld_MapManager_UnitTest
	echo %project%
	cd /D "%rootpath%\%project%"
	git tag %TAG%

set project=TheWorld_Utils
	echo %project%
	cd /D "%rootpath%\%project%"
	git tag %TAG%

set project=TheWorld_Utils_UnitTest
	echo %project%
	cd /D "%rootpath%\%project%"
	git tag %TAG%
