@echo off
for %%I in ("%~dp0..") do set "rootpath=%%~fI"

set project=TerrainTechDemo
	echo.
	echo [%project%]
	echo.
	cd /D "%rootpath%"
	git status

set project=TheWorld_Viewer
	echo.
	echo [%project%]
	echo.
	cd /D "%rootpath%\%project%"
	git status

set project=TheWorld_GDN_Viewer
	echo.
	echo [%project%]
	echo.
	cd /D "%rootpath%\%project%"
	git status

set project=TheWorld_MapManager
	echo.
	echo [%project%]
	echo.
	cd /D "%rootpath%\%project%"
	git status

set project=TheWorld_MapManager_UnitTest
	echo.
	echo [%project%]
	echo.
	cd /D "%rootpath%\%project%"
	git status

set project=TheWorld_Utils
	echo.
	echo [%project%]
	echo.
	cd /D "%rootpath%\%project%"
	git status

set project=TheWorld_Utils_UnitTest
	echo.
	echo [%project%]
	echo.
	cd /D "%rootpath%\%project%"
	git status

cd /D "%rootpath%"

pause