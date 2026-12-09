@echo off
setlocal EnableExtensions DisableDelayedExpansion
title EigenCube level developer
if "%~1"=="" goto usage
if /I not "%~nx1"=="EulerCube.exe" goto usage
if not exist "%~f1" goto usage
if not exist "%~dp0levels\Basic\set.json" goto missing_archive
set "GAME_EXE=%~f1"
pushd "%~dp1"
start "" "%GAME_EXE%" -- --dev-levels "--levels-dir=%~dp0levels"
popd
exit /b 0
:usage
echo Drag the actual EulerCube.exe onto "Open Level Developer.cmd".
pause
exit /b 1
:missing_archive
echo Editable levels folder is missing. Extract the entire update ZIP.
pause
exit /b 1
