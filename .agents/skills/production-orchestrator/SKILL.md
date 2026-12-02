---
name: production-orchestrator
description: Master workflow. Given a new script, reads all bibles and runs every other skill in order to produce the full production package for a reel. Use whenever the user provides a script, idea, or says "make an episode/reel".
---
# Reel Production Orchestrator
The user should never have to re-explain the character, style or tone.
## Step 0: Load context (read once, in this order)
1. `CHARACTER_BIBLE.md` 2. `VISUAL_STYLE_BIBLE.md` 3. `STORYTELLING_BIBLE.md` 4. `AUDIO_BIBLE.md` 5. `VIDEO_PRODUCTION_WORKFLOW.md` 6. `templates/EPISODE_TEMPLATE.md`.
If `assets/character/` has no approved reference images, run `character-consistency` to create the reference-set prompts and ask the user to generate/approve them before continuing.
## Step 1: Intake
Take the script (or a one-line idea; then write the script with `STORYTELLING_BIBLE.md` formula). Create `episodes/EPxxx/` (next free number).
## Step 2: Run the chain
1. `scene-designer` -> storyboard
2. `cinematography-director` -> shots
3. `3d-animation-director` -> acting timeline
4. `character-consistency` -> lock blocks + references
5. `video-prompt-engineer` -> `prompts.md`
6. `audio-director` -> `audio.md`
7. `reel-editor` -> `edit.md`
8. `quality-control` -> `qc.md` (plan-level checks now; asset checks after generation)
## Step 3: Deliver
Summarise to the user in <= 15 lines: runtime, number of scenes, what to generate first (start frames), and open decisions. List paths of created files.
## Rules
Never skip the lock blocks; never invent audio facts; keep each episode's files inside its own folder; if context is running low, save what's done and write `episodes/EPxxx/STATUS.md` listing the remaining steps.
