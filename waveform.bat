@echo off
setlocal enabledelayedexpansion

REM === Define Orange Color Theme and Size ===
set "BG_COLOR=#1a1a1a"
set "PEAK_COLOR=#FF5F1F"
set "RMS_COLOR=#ff8c00"
set "SIZE=3640x1440"

REM === Check if files were passed as arguments (drag-and-drop or command line) ===
if "%~1"=="" (
    echo No files provided. Scanning current folder for compatible files...
    goto :process_folder
) else (
    echo Processing provided files...
    goto :process_args
)

:process_args
REM === Process files passed as arguments ===
set i=0
:arg_loop
if "%~1"=="" goto :end

set /a i+=1
set "input=%~f1"
set "output=%~dpn1.png"

echo ---------------------------------------------------
echo [!i!] Processing: "%~nx1"

ffmpeg -hide_banner -loglevel error -i "%~f1" ^
    -f lavfi -i "color=c=!BG_COLOR!:s=!SIZE!" ^
    -filter_complex "[0:a]showwavespic=s=!SIZE!:split_channels=1:colors=!PEAK_COLOR!:filter=peak[pk];[0:a]showwavespic=s=!SIZE!:split_channels=1:colors=!RMS_COLOR![rms];[pk][rms]overlay=format=auto[nobg];[1:v][nobg]overlay=format=auto" ^
    -frames:v 1 -update 1 -y "!output!"

if exist "!output!" (
    echo ✅ Created: 
    echo "!output!"
) else (
    echo ⚠️ Failed: "%~nx1"
)

shift
goto :arg_loop

:process_folder
REM === Process all compatible files in current folder ===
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

if !i!==0 (
    echo No compatible media files found in current folder.
)

:end
echo ---------------------------------------------------
echo All files processed!
pause