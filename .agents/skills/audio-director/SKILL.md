---
name: audio-director
description: Prepares dialogue, voice prompts, SFX, music, ambience and lip-sync timing for an episode. Use after the storyboard is approved, or when the user asks for voice/sound design.
---
# Voice and Audio Director
## Read first
`AUDIO_BIBLE.md` (voice lock block, delivery map, mix targets) and `STORYTELLING_BIBLE.md` §6.
## Procedure
1. If the VOICE LOCK block still has `[CONFIRM]` placeholders, ask the user once to pick voices, then save them in `AUDIO_BIBLE.md`.
2. Write the dialogue sheet: scene, character, line (3-8 words), emotion id, start/end time, mouth-shape notes.
3. Create voice jobs using the template in `prompts/voice-prompts.md` (one job per line; consistent voice id).
4. SFX cue sheet (time-coded), music brief (BPM, mood, ducking), ambience bed per location.
5. Lip sync: prefer the video model's native audio; else produce voice first and note the optional lip-sync tool. Dialogue starts 3-6 frames after mouth opening.
6. Mix plan: stems (voice, SFX, music, ambience), target about -14 LUFS integrated, true peak <= -1 dBTP, music ducked 6-8 dB under voice.
## Output
`episodes/EPxxx/audio.md`.
## Quality checks
Every line fits its scene duration (<= 3.5 words/s); no copyrighted music; sound works with captions only; silence/hit-pauses on reveal marked.
