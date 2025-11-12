@echo off
setlocal enabledelayedexpansion

echo Scanning for compatible files...

REM === Define Orange Color Theme and Size ===
REM Background: Very dark gray/black (your preferred dark mode vibe)
set "BG_COLOR=#1a1a1a"
REM Peak Waveform: Bright Orange (Hex: #ff8c00)
set "PEAK_COLOR=#FF5F1F"
REM RMS Waveform: Muted Orange/Yellow (Hex: #ffd700)
set "RMS_COLOR=#ff8c00"
set "SIZE=3640x1440"

REM === Process each audio/video file one by one ===
set i=0

for %%F in (*.mp3 *.wav *.flac *.m4a *.aac *.ogg *.wma *.aiff *.mp2 *.mp4 *.mkv *.mov *.avi *.webm *.wmv *.flv *.m4v) do (
    set /a i+=1
    set "input=%%~fF"
    set "output=%%~dpnF.png"

    echo ---------------------------------------------------
    echo [!i!] Processing: "%%~nxF"

	ffmpeg -hide_banner -loglevel error -i "%%~fF" ^
		-f lavfi -i "color=c=!BG_COLOR!:s=!SIZE!" ^
		-filter_complex "[0:a]showwavespic=s=!SIZE!:split_channels=1:colors=!PEAK_COLOR!:filter=peak[pk];[0:a]showwavespic=s=!SIZE!:split_channels=1:colors=!RMS_COLOR![rms];[pk][rms]overlay=format=auto[nobg];[1:v][nobg]overlay=format=auto" ^
		-frames:v 1 -update 1 -y "!output!"

    if exist "!output!" (
        echo ✅ Created: 
        echo "!output!"
    ) else (
        echo ⚠️ Failed: "%%~nxF"
    )
)

echo ---------------------------------------------------
echo All files processed!
pause