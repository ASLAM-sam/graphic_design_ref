---
name: reference-video-analyzer
description: Analyses a reference MP4 (shots, cuts, expressions, camera, lighting, audio levels) and writes production notes. Use when the user supplies a new reference video or asks to update the style/character bibles from a video.
---
# Reference Video Analyzer
## Inputs
Path to an MP4 (default `reference/reference.mp4`).
## Procedure
1. Run `ffprobe -v error -show_entries stream=codec_type,codec_name,width,height,r_frame_rate,sample_rate,channels:format=duration -of default=nw=1 <file>`.
2. Cuts: `ffmpeg -i <file> -vf "select='gt(scene,0.1)',showinfo" -vsync vfr -f null - 2>&1 | grep -o "pts_time:[0-9.]*"`.
3. Contact sheet: `ffmpeg -i <file> -vf "fps=1,scale=240:-1,tile=7x4" -frames:v 1 contact.png`, then view it. Extract 6-10 key frames (`-ss <t> -frames:v 1`) at expression peaks and view them.
4. Audio: `volumedetect` and `silencedetect=n=-40dB:d=0.3`. Transcription/voice analysis ONLY if a speech tool is actually available. Otherwise state "audio content not verified". Never invent dialogue.
5. Fill the checklist: character (face, eyes, hair, body, clothes), expressions (E-ids from `CHARACTER_BIBLE.md` §9, add new ids if new), movement, lighting, lens/DoF, palette, shot list with durations, story beats.
## Output
`reference/REFERENCE_ANALYSIS.md` (same layout as the existing one) + proposed diffs to `CHARACTER_BIBLE.md`, `VISUAL_STYLE_BIBLE.md`, `STORYTELLING_BIBLE.md`, `AUDIO_BIBLE.md`. Do not overwrite bibles without user approval.
## Quality checks
Every claim tagged *measured*, *seen* or *inferred*; no audio claims without evidence; time-codes present for every shot.
