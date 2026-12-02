# AUDIO BIBLE
## Honesty note
The reference MP4 contains an AAC stereo 44.1 kHz audio track. In the build environment it could only be **measured**, not listened to or transcribed. Everything marked **[CONFIRM]** must be filled in by listening to `reference/reference.mp4` once. Do not invent details.

## 1. Measured facts
Mean -26 dB, peak -4.7 dB. Silent gaps at 6.8-7.6 s, 19.1-20.3 s, 22.4-23.0 s (use as clues for dialogue breaks / beat resets). Loudness rises through the escalation section (~7-18 s) and drops out around the Mom reveal.

## 2. Voice identity (to confirm)
- BABY voice: **[CONFIRM]** pitch / language / accent. Default recommendation: cute, high-pitched child-like voice with an adult delivery (deadpan, indignant). Keep one voice across all episodes.
- MOM voice: **[CONFIRM]** default: warm female adult, mid pitch, startled/worried delivery.
- Speaking speed: **[CONFIRM]**. Default: baby lines 2.5-3.5 words/second, with pauses at each beat.
- Lock the chosen voice once: write the exact voice name/seed/settings into the VOICE LOCK block below.

## 3. VOICE LOCK BLOCK (fill once, then paste into every voice job)
```
BABY_VOICE: [tool] / [voice id or description] / pitch [..] / speed [..] / language [..] / style: indignant toddler talking like a serious adult
MOM_VOICE: [tool] / [voice id or description] / pitch [..] / speed [..] / language [..] / style: warm, flustered
```

## 4. Emotional delivery map
| Expression | Delivery |
|---|---|
| E03/E04 | low, flat, pause before words |
| E05 | clipped, louder, rising pitch |
| E06 | peak volume, breath sounds, short words, then abrupt stop |
| E07 | mumbled grumbles, sigh |
| E09 | tiny hum / satisfied "hmph" |
| MOM shock | sharp inhale, "what?!" level reaction |

## 5. Dialogue timing / lip sync
Mouth shapes: open vowels (A/O) = wide mouth, M/B/P = closed lips, E = smile slit. Dialogue begins 3-6 frames after the mouth begins to open. Max 1 line per shot. Lines are written in `templates/EPISODE_TEMPLATE.md` with frame-accurate in/out. Use the video model's native audio/lip-sync if available; otherwise generate the voice first and use an optional lip-sync tool (paid/optional).

## 6. Sound effects (SFX list, per beat)
Phone tap/swipe, phone pickup rustle, dish clink/water splash (ambient for MOM), crochet-fabric rustle on head turns, fabric of arms crossing, small "boing" for eyebrow snap (use sparingly), whoosh only on hard cuts, chair creak. Keep every SFX <= -12 dB under voice.

## 7. Music
Light playful pizzicato/ukulele or soft comedic orchestral bed, 90-110 BPM, instrumental, low (-24 to -20 LUFS under voice). Stop the music on the MOM reveal for a 0.3-0.6 s hit-silence, resume or cut at the button. Use royalty-free or platform-licensed audio only (Instagram library recommended for reels).

## 8. Ambient
Faint kitchen room tone, water running at the sink (MOM scenes), birds from outside window (very low). Ambient continuous across cuts to hide edits.

## 9. Mix targets
Voice -14 to -12 LUFS-short-term peaks to -3 dBTP; final integrated loudness about -14 LUFS (Instagram-friendly), true peak <= -1 dBTP; AAC 48 kHz stereo 192 kbps. Duck music 6-8 dB under voice.

## 10. Prompt templates
Voice job: `{VOICE LOCK} | line: "{text}" | emotion: {E-id} | duration: {s} | pause before: {s}`
SFX job: `{sound}, close mic, no music, 1.0 s, dry, cartoon-realistic`
Music job: `playful comedic ukulele and pizzicato bed, 100 BPM, instrumental, warm kitchen mood, loopable, 30 s`
