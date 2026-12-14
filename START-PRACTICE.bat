@echo off
rem Opens MATLAB in practice mode: no arm needed, nothing moves.
where matlab >nul 2>nul || (
  echo MATLAB was not found. Open MATLAB yourself, go to this folder and type:  qarm_wasd('sim')
  pause
  exit /b
)
start "" matlab -r "cd('%~dp0'); qarm_wasd('sim')"
