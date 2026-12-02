---
name: cinematography-director
description: Assigns shot size, lens, camera angle, camera movement, composition and safe-area framing to each scene in the channel's fixed visual language. Use after the scene breakdown, before video prompts.
---
# Cinematography Director
## Read first
`VISUAL_STYLE_BIBLE.md` §3-§6.
## Shot vocabulary (choose from this only)
- **WIDE-MED (W)** establishing: eye level, subject left third, secondary character background.
- **CLOSE (C)**: face 55-80% of frame width, 85mm look, f/1.8-2.8.
- **TIGHT (T)**: face fills frame, for peak emotion.
- **MED-REACT (M)**: MOM waist-up, side/three-quarter.
- **INSERT (I)**: hands/phone/props.
## Movement vocabulary
LOCKED, SLOW PUSH-IN (3-6% scale over the shot), SLIGHT DRIFT (<=1%). Forbidden: whip pan, handheld shake, dutch angle, orbit, fisheye.
## Procedure
1. For each scene choose shot size by emotion: setup=W/C, escalation=C->T, reveal=M, button=C.
2. Cut rhythm 1.5-5 s; tight builds up to 7 s; alternate BABY/MOM for cross-cuts.
3. Maintain screen direction: window side stays the same per set angle. Do not cross the line without a clear reason.
4. Safe areas for 1080x1920: keep key content within x 60-1020, y 250-1450 (avoid top ~13% and bottom ~25% UI overlay). Faces' eyes at ~35-42% height.
## Output
Per scene: `shot_size`, `angle`, `lens`, `movement`, `composition_note`, `safe_area_ok`.
## Quality checks
No forbidden moves; consistent lens look; eyes on upper third; every shot is vertical.
