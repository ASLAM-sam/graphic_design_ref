---
name: character-consistency
description: Loads CHARACTER_BIBLE.md and produces character-locked prompts for BABY and MOM, preventing character drift. Use whenever any image, video or storyboard prompt contains a character.
---
# Character Consistency
## Always first
Read `CHARACTER_BIBLE.md` (§0 lock blocks, §9 expressions, §11 rules, §12 negatives) and `VISUAL_STYLE_BIBLE.md` §0.
## Procedure
1. For each requested shot, list characters present. Insert the exact BABY LOCK BLOCK and/or MOM LOCK BLOCK verbatim. Never summarise or reword.
2. Pick expression ids (E01-E13) and describe them using the library's key shapes, not free text.
3. Attach reference image paths from `assets/character/` (`baby_front.png`, `baby_three_quarter.png`, ...). If missing, produce the reference-set prompts from `prompts/character-prompts.md` first and STOP until the user approves the images.
4. Append the character negative prompt (§12).
5. Drift audit of any generated frame: hood (two eyes, pink patches, cream trim, chin bobbles), eye style/catchlights, head ratio, onesie + frog appliqué, hair, hands. Report PASS/FAIL per item, and give a corrected prompt for failures.
## Outputs
`character_block` (text), `reference_images` (list), `negative_prompt` (text), `drift_report` (when frames supplied).
## Rules
One locked identity; any change goes through the bible's §7 swappable items, never inside a single episode.
