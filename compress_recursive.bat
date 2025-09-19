@echo off
setlocal enabledelayedexpansion
set ROOT_PATH=%~dp0

for /R "%ROOT_PATH%" %%F in (*.mp4 *.mkv *.avi *.mov *.flv *.wmv *.mpeg *.mpg *.vob) do (
  echo Processing: "%%F"
  set "FILENAME=%%~nF"
  set "EXT=%%~xF"
  set "DIR=%%~dpF"
  set "TEMPFILE=!DIR!!FILENAME!_temp!EXT!"

  :: فشرده‌سازی با H.265، حفظ ابعاد، preset کندتر برای کیفیت بهتر، CRF پایین‌تر
  ffmpeg -i "%%F" -c:v libx265 -preset slow -crf 20 -c:a copy "!TEMPFILE!"

  if exist "!TEMPFILE!" (
    del "%%F"
    ren "!TEMPFILE!" "%%~nxF"
  ) else (
    echo Failed to compress "%%F"
  )
)

echo Done.
pause
