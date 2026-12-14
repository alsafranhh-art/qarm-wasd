@echo off
rem Opens MATLAB and starts keyboard control of the real QArm.
where matlab >nul 2>nul || (
  echo MATLAB was not found. Open MATLAB yourself, go to this folder and type:  qarm_wasd
  pause
  exit /b
)
start "" matlab -r "cd('%~dp0'); qarm_wasd"
