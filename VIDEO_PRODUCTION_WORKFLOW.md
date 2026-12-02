# VIDEO PRODUCTION WORKFLOW
```
SCRIPT -> SCRIPT ANALYSIS -> STORYBOARD -> SCENE BREAKDOWN -> CHARACTER REFERENCE -> IMAGE PROMPTS
 -> VIDEO PROMPTS -> VOICE GENERATION -> SOUND DESIGN -> VIDEO EDITING -> QUALITY CONTROL -> FINAL 9:16 REEL
```
| Stage | Skill | Output file (`episodes/EPxxx/`) | Human action |
|---|---|---|---|
| 1 Script | (user) | `script.md` | give script/idea |
| 2 Script analysis | scene-designer | in `storyboard.md` | approve beats |
| 3 Storyboard / 4 Scene breakdown | scene-designer + cinematography-director + 3d-animation-director | `storyboard.md` | approve |
| 5 Character reference | character-consistency | uses `assets/character/*.png` | generate once, approve |
| 6 Image prompts | video-prompt-engineer | `prompts.md` (start frames) | generate start frames, approve |
| 7 Video prompts | video-prompt-engineer | `prompts.md` (clips) | generate clips (Antigravity / video model) |
| 8 Voice | audio-director | `audio.md` | generate voice (tool of choice) |
| 9 Sound design | audio-director | `audio.md` | generate/choose SFX, music |
| 10 Editing | reel-editor | `edit.md`, `final.mp4` | run `scripts/ffmpeg-export.sh` or NLE |
| 11 QC | quality-control | `qc.md` | fix and regenerate failures |
| 12 Delivery | reel-editor | `final.mp4` | upload |

## Per-scene required fields
Scene #, duration, location, characters, character appearance (lock blocks), facial expression (E-id), body action, camera angle, camera movement, lighting, dialogue, SFX, music, transition, start-frame description, end-frame description, continuity instructions. (`templates/STORYBOARD_TEMPLATE.md` enforces this.)

## Delivery specification (channel defaults)
9:16 · 1080x1920 · **24 fps** (locked, same as reference) · MP4 · H.264 High, yuv420p, BT.709, 8-12 Mbps · AAC 48 kHz stereo 192 kbps · integrated loudness about -14 LUFS · no black bars, no stretching · captions inside safe area (y 250-1450).

## Recommended duration
Single gag 12-20 s · standard escalation 22-32 s · max 45 s (only if every beat adds a new gag). Cut at the button; do not pad to a fixed length.

## Generation tips (model-agnostic)
Generate start frames first, then image-to-video. Clips 3-8 s. Keep motion modest; heavy motion causes drift. Reuse the same seed/reference images. Regenerate individual clips, not whole episodes.

## Status files
If a session stops early: `episodes/EPxxx/STATUS.md` lists completed and remaining stages.
