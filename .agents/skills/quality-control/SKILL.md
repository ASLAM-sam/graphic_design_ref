---
name: quality-control
description: Audits generated frames/clips/final reel for character drift, expression accuracy, visual quality, continuity, audio sync and technical spec, and proposes fixes. Use after any generation step or before delivery.
---
# Quality Control
## Read first
`CHARACTER_BIBLE.md` §0/§11, `VISUAL_STYLE_BIBLE.md` §8, `AUDIO_BIBLE.md` §9.
## Procedure (run in this order; stop and fix at the first FAIL)
1. **Spec**: `ffprobe` -> 1080x1920, 9:16, 24 fps, H.264, yuv420p, AAC. FAIL on black bars or crop.
2. **Frames**: extract frames at 0.5 s (`ffmpeg -i f.mp4 -vf fps=2 q_%03d.png`) and a contact sheet; view them.
3. **Character**: hood (eyes, pink patches, cream trim, bobbles), eye style, head ratio, onesie/appliqué, MOM hair/outfit. PASS/FAIL each.
4. **Expressions**: do they match the storyboard E-ids? eyes not frozen? brows/mouth coherent?
5. **Quality defects**: melted hands, extra fingers, flicker, texture swim, background change, text artefacts, lighting side flips.
6. **Continuity**: prop positions, hand holding phone, kitchen layout, light direction between cuts.
7. **Audio**: lip sync within +-3 frames, levels, no clipping, dialogue clarity, music ducking.
8. **Safe area / pacing**: hook by 1.5 s; captions safe.
## Output
`episodes/EPxxx/qc.md`: table `check | PASS/FAIL | evidence (time-code) | fix`. Fix = regenerate prompt tweak (strengthen lock block, reduce motion, shorten clip, reuse seed/start frame) or edit fix.
## Rules
Only claim a check was done if it was actually run; otherwise mark `NOT RUN`.
