---
name: scene-designer
description: Converts a script into numbered scenes with location, characters, actions, continuity and start/end frames. Use when the user provides a new story/script or asks for a storyboard or scene breakdown.
---
# Scene Designer
## Read first
`STORYTELLING_BIBLE.md` (beat map, comedy rules), `VISUAL_STYLE_BIBLE.md` §5 (the Kitchen) and §8, `CHARACTER_BIBLE.md` §9.
## Procedure
1. Analyse the script: premise, characters, beats mapped to HOOK/SETUP/ESCALATION/REVEAL/BUTTON; flag unsafe or off-brand content (storytelling §9).
2. Split into scenes of 1.5-7 s. One idea per scene. Each scene gets: number, duration, location, characters, expression id(s), body action, dialogue (<= 1 line), SFX cue, transition, **start-frame description**, **end-frame description**, continuity notes (object positions, hand held items, lighting side, which hand holds the phone).
3. Continuity pass: last frame of scene N must be matchable to the first frame of N+1 (or a deliberate cut). Track a continuity table of props and positions.
4. Total duration must match the target (15-35 s) and have the hook in the first 1.5-3 s.
## Output
Fill `templates/STORYBOARD_TEMPLATE.md` -> `episodes/EPxxx/storyboard.md`.
## Quality checks
Every scene has all fields; durations sum correctly; first and last frames loopable if requested; no new location without an environment prompt.
