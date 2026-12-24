@set "DIR=D:\dev\projects\walled_city_sim"
@echo off
rem Usage: c.bat [claude|codex] [count]
if "%~2"=="" (set "N=5") else (set "N=%~2")
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0launch_sessions.ps1" -Dir "%DIR%" -Tool "%~1" -Count %N%
