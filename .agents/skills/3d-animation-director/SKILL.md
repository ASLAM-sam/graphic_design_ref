---
name: 3d-animation-director
description: Defines frame-timed character acting, expressions, body movement, secondary motion and transitions for each scene. Use when scenes need performance direction before video prompts.
---
# 3D Animation Director
## Read first
`CHARACTER_BIBLE.md` §9 (expressions), §10 (movement), `VISUAL_STYLE_BIBLE.md` §7.
## Procedure
1. Break each scene into an **acting timeline** at 24 fps: `t=0.0s E01 -> t=0.5s E02 (head turns 20° to phone) -> ...`. Every expression change = brows + lids + mouth + cheeks.
2. Include anticipation (2-4 frames before big moves), hold (12-24 frames on comedic reads), overshoot and settle.
3. Add idle layers always: blink every 3-5 s, head sway, breathing, finger fidget, hood bobbles swinging, MOM hair/sweater follow-through.
4. Anger ramp: E04 -> E05 -> E06 across >= 2 s, never a sudden jump unless the joke needs it.
5. Props: phone is oversized in baby hands; hand grip described each time (which hand, fingers wrapped).
6. Lip sync: map dialogue to mouth shapes; mouth opens 3-6 frames before audio peak.
7. Transitions: hard cut by default; "match cut" by repeating pose; no fancy wipes.
## Output
Acting timeline + movement notes per scene, written into the storyboard under `ACTING`.
## Quality checks
No frozen eyes; no sudden unmotivated pose; expression ids exist in the bible; physically plausible baby actions only.
