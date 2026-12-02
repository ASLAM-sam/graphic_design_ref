# REFERENCE ANALYSIS (ground truth)
Source: `reference/reference.mp4` — watermark "@HelloTinyOllie" (bottom-centre, ~94% height).

## Verified technical facts (measured with ffprobe/ffmpeg)
- 720x1280 (9:16), 24 fps, H.264 High / yuv420p / BT.709, ~0.98 Mbps, duration 27.04 s (649 frames)
- Audio: AAC stereo 44.1 kHz. Mean level -26 dB, peak -4.7 dB
- Silent gaps (<-40 dB): 6.8-7.6 s, 19.1-20.3 s, 22.4-23.0 s
- Visual change points (scene-detect >0.10): 2.9, 4.4, 5.5, 6.7, 11.4, 13.8, 14.9, 16.3, 17.1-17.5, 18.5, 20.2, 24.8 s (some are hard cuts, some are big expression/pose jumps inside one shot)

## NOT verified (limitation)
- Spoken words, language, voice pitch/accent, music and SFX identity: the audio could not be listened to or transcribed in this environment (no speech model available). Only loudness/silence were measured. `AUDIO_BIBLE.md` marks all voice details as TO-CONFIRM.
- Exact lens/camera-move data: inferred from framing only.

## Shot list (visual, from frame inspection at 1 fps + key frames)
| Time | Shot | Content |
|---|---|---|
| 0.0-2.9 | Wide-medium, eye level | Baby in high chair at counter (left), Mom washing dishes at sink (right, back to camera), phone on counter. Baby looks at phone, reaches, turns head (hat back visible) |
| 2.9-4.4 | Medium, side/back | Mom at sink, scrubbing, unaware (cutaway) |
| 4.4-6.7 | Close-up | Baby holds phone, wide-eyed "o" mouth, looks at screen then sideways. Cutaway to Mom (5.5) |
| 6.7-11.4 | Tight close-up | Curious -> suspicious side-eye -> frown -> furious, mouth opens |
| 11.4-18.5 | Tight close-up | Phone to ear: scolding the caller, finger-pointing, shouting mouth, eyebrows V-shaped |
| 18.5-20.2 | Close-up | Phone dropped to tray, arms crossed, eyes rolled up, pout |
| 20.2-24.8 | Medium, Mom | Mom turns, shock "O", wet hands raised, then gesturing/scolding-worried |
| 24.8-27.0 | Close-up | Baby arms crossed, half-lidded smug smirk (end beat / loop back to frame 1) |

## Story shape
Hook (0-3 s: baby grabs phone while Mom is distracted) -> escalation (baby "argues" on a phone call like an adult) -> reveal (Mom turns, shocked) -> button (baby's smug unbothered smirk). Pattern: **Innocent action + adult behaviour + authority reaction + smug button.**
