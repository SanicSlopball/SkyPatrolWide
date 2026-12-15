@echo off
cd /d "%~dp0"
for %%f in (*.gg) do (
  ggfrontend.exe "%%f"
  if errorlevel 1 pause
  goto :eof
)
echo Put your own Tails' Sky Patrol Game Gear ROM (.gg file) in this folder.
pause
