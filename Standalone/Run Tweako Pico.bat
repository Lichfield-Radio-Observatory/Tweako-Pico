@echo off
cd /d "%~dp0"
start "" pythonw Tweako_Pico_V4.3.py %*
if errorlevel 1 python Tweako_Pico_V4.3.py %*
