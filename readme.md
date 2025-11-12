# Waveform Generator

A batch script that creates beautiful waveform visualizations from your audio and video files. Drop it in a folder, run it, and get stunning orange-themed waveform PNGs.

## What It Does

Scans your folder for media files and generates high-resolution waveform images for each one. The output uses a dark background with bright orange peaks and muted orange RMS values, perfect for album art, social media, or just seeing what your audio looks like.

## Requirements

- **FFmpeg** must be installed and accessible from your command line
- Windows (it's a .bat file)

If you don't have FFmpeg, grab it from [ffmpeg.org](https://ffmpeg.org/download.html)

## Supported Formats

**Audio:** mp3, wav, flac, m4a, aac, ogg, wma, aiff, mp2

**Video:** mp4, mkv, mov, avi, webm, wmv, flv, m4v (extracts audio track)

## How to Use

The script supports three modes:

### Batch Process (Folder Mode)
1. Copy `waveform.bat` into the folder with your media files
2. Double-click the batch file
3. It processes every compatible file in that folder

### Drag and Drop
1. Select one or more media files
2. Drag them onto `waveform.bat`
3. They'll be processed wherever they are

### Command Line (Single or Multiple Files)
```batch
waveform.bat audio.mp3
waveform.bat song1.mp3 song2.wav video.mp4
```

Each output file gets the same name as the input with a `.png` extension, saved in the same location as the source file.

## Output Specs

- **Resolution:** 3640 × 1440 pixels
- **Background:** Dark gray/black (#1a1a1a)
- **Peak waveform:** Bright orange (#FF5F1F)
- **RMS waveform:** Muted orange (#ff8c00)
- **Split channels:** Stereo files show left and right channels separately

## Customization

Want different colors or sizes? Edit these lines near the top of the script:

```batch
set "BG_COLOR=#1a1a1a"     REM Background color
set "PEAK_COLOR=#FF5F1F"   REM Peak waveform color
set "RMS_COLOR=#ff8c00"    REM RMS waveform color
set "SIZE=3640x1440"       REM Output resolution
```

## Notes

- The script overwrites existing PNG files with the same name
- Processing time depends on file size and your system specs
- Failed conversions will show a warning but won't stop the batch process

## Troubleshooting

**"FFmpeg is not recognized..."**  
FFmpeg isn't in your system PATH. Either add it or put ffmpeg.exe in the same folder as the script.

**No output files created**  
Check that your media files are valid and not corrupted. The script will note which files failed.

**Colors look wrong**  
Make sure you're using hex color codes with the # symbol.