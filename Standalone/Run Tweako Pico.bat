@echo off
cd /d "%~dp0"
start "" pythonw Tweako_Pico_V3.9.py %*
if errorlevel 1 python Tweako_Pico_V3.9.py %*
