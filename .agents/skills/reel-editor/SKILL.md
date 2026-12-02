---
name: reel-editor
description: Produces editing instructions and an ffmpeg export for the final 1080x1920 Instagram Reel from generated clips, audio and subtitles. Use when clips exist or when the user wants the edit plan/export.
---
# Reel Editor
## Read first
`VIDEO_PRODUCTION_WORKFLOW.md` (Delivery), `VISUAL_STYLE_BIBLE.md` §3/§9, `AUDIO_BIBLE.md` §9.
## Procedure
1. Build the edit decision list (EDL): clip file, in/out, duration, transition (hard cut default, 3-6 frame audio crossfade), speed (100%).
2. Subtitles: short phrases, 1-2 lines, max ~32 chars/line, sentence case, placed inside the safe area (y 1100-1450 of 1920, never in the bottom 25%). Provide `.srt` (and optionally burn-in style).
3. Assemble with `scripts/ffmpeg-export.sh` (concat clips, scale/pad to 1080x1920 without distortion, fix 24 fps, grade preset, mix audio, loudnorm, H.264 High, AAC). Run only if clips are present locally.
4. Final checks via ffprobe: 1080x1920, 24 fps, yuv420p, AAC 48 kHz, duration within plan, no black bars.
## Output
`episodes/EPxxx/edit.md` (EDL + subtitle file) and, if clips exist, `episodes/EPxxx/final.mp4`.
## Quality checks
Hook visible by 1.0 s; cuts on action; consistent grade; loop point matches; captions readable and in safe area.
