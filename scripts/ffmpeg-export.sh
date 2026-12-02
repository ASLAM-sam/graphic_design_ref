#!/usr/bin/env bash
# Usage: scripts/ffmpeg-export.sh clips.txt out.mp4 [audio.wav]
#   clips.txt = ffmpeg concat list: lines like  file 'scene01.mp4'
# Scales/pads to 1080x1920 (no stretch), locks 24 fps, light warm grade, loudnorm, H.264 High + AAC.
set -euo pipefail
LIST="${1:?clips.txt}"; OUT="${2:?out.mp4}"; AUD="${3:-}"
VF="scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2,setsar=1,fps=24,eq=saturation=1.05:contrast=1.03,format=yuv420p"
if [ -n "$AUD" ]; then
  ffmpeg -y -f concat -safe 0 -i "$LIST" -i "$AUD" -map 0:v -map 1:a -vf "$VF" -af "loudnorm=I=-14:TP=-1:LRA=9,aresample=48000" \
    -c:v libx264 -profile:v high -crf 18 -preset medium -color_primaries bt709 -color_trc bt709 -colorspace bt709 -c:a aac -b:a 192k -ar 48000 -movflags +faststart -shortest "$OUT"
else
  ffmpeg -y -f concat -safe 0 -i "$LIST" -vf "$VF" -af "loudnorm=I=-14:TP=-1:LRA=9,aresample=48000" \
    -c:v libx264 -profile:v high -crf 18 -preset medium -color_primaries bt709 -color_trc bt709 -colorspace bt709 -c:a aac -b:a 192k -ar 48000 -movflags +faststart "$OUT"
fi
ffprobe -v error -show_entries stream=codec_name,width,height,r_frame_rate,pix_fmt,sample_rate -of default=nw=1 "$OUT"
