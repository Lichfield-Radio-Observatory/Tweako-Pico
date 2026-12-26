@echo off
cd /d "%~dp0"
rem Makes a ZIP with Python, every package and Tweako Pico, for a computer with no internet
python Tweako_Pico_V4.3.py --make-offline
if errorlevel 1 pause
