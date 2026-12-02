---
name: video-prompt-engineer
description: Turns each storyboard scene into a complete image-to-video generation prompt (character lock, style lock, camera, lighting, action, negatives, continuity). Use when producing the actual clip prompts for Google Antigravity / video models.
---
# AI Video Prompt Engineer
## Read first
`CHARACTER_BIBLE.md` §0/0b/12, `VISUAL_STYLE_BIBLE.md` §0/§10, `templates/SCENE_PROMPT_TEMPLATE.md`, `prompts/negative-prompts.md`.
## Procedure
1. For each scene, output (a) a **start-frame image prompt** and (b) an **image-to-video prompt**. Always generate/approve the start frame first; use it as the first-frame input. For continuity, use the previous clip's last frame as the next start frame when the shot is continuous.
2. Prompt order (do not reorder): `[CHARACTER LOCK(s)] -> [ACTION with timing] -> [CAMERA: size, angle, movement] -> [SETTING from Kitchen] -> [STYLE LOCK] -> [AUDIO cue if model supports] -> [NEGATIVE]`.
3. Action text: present tense, one main action + one expression change, with seconds ("0-1s ... 1-3s ..."). Keep clips 3-8 s (most models are best <= 8 s). Longer scenes = multiple clips with a matching hold frame.
4. Two characters: either a start frame with both, or separate clips composited in editing. Never ask a model to invent MOM from text only.
5. Add "no text, no subtitles, no watermark" in every prompt. Add model-specific params only if known (seed, duration, aspect 9:16, resolution). If the model is unknown, keep params generic and list them as `PARAMS:`.
6. Continuity block: list object positions and the end pose so the next clip begins identically.
## Output
`episodes/EPxxx/prompts.md` with one block per scene, using the scene prompt template.
## Quality checks
Lock blocks present verbatim; 9:16 stated; start frame referenced; negatives attached; duration within model limit; no contradictory instructions.
