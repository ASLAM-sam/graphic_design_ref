# AI Animated Reels Production System
Reusable character-locked pipeline for 9:16 Instagram reels (tiny frog-hood baby + Mom, warm Pixar-style kitchen), built from `reference/reference.mp4`.

## What is here
- Bibles: `CHARACTER_BIBLE.md`, `VISUAL_STYLE_BIBLE.md`, `STORYTELLING_BIBLE.md`, `AUDIO_BIBLE.md`, `VIDEO_PRODUCTION_WORKFLOW.md`
- **10 skills** in `.agents/skills/*/SKILL.md` (Antigravity's workspace skill folder; legacy `.agent/skills` supported by `scripts/install-skills.sh`)
- `templates/`, `prompts/`, `examples/sample-episode.md`, `reference/` (video + analysis), `scripts/`

## Setup (Google Antigravity)
1. Put this folder in a Git repo and open it as the Antigravity workspace. Skills in `<workspace>/.agents/skills/` are listed by Antigravity (check the Customizations/skills panel). If yours does not show them: `scripts/install-skills.sh` (adds `.agent/skills`), or `scripts/install-skills.sh --global` (`~/.gemini/antigravity/skills`). Skills are discovered by their `description`; you can also invoke one by typing `/<skill-name>`.
2. Generate the reference images once with `prompts/character-prompts.md`, save them into `assets/character/` and approve them.
3. Listen to `reference/reference.mp4` and fill in the `[CONFIRM]` fields (voices) in `AUDIO_BIBLE.md`.
4. Optional: edit CHARACTER_BIBLE §7 to differentiate your brand from the reference creator's.

## Make your first reel
Copy `templates/EPISODE_TEMPLATE.md` fields into the Antigravity chat, paste your script, and say: *"Produce this episode using the production-orchestrator skill."* You get `episodes/EP001/{storyboard,prompts,audio,edit,qc}.md`. Generate start frames, then clips, then voice, then run `scripts/ffmpeg-export.sh clips.txt final.mp4 voice_mix.wav`.

## Requirements
Free: ffmpeg/ffprobe (QC + export). Optional/paid: image generator, image-to-video model, TTS / lip-sync tool, music library.

## Status and limits
- Verified: file structure, frontmatter, bible references (`scripts/verify.sh`), ffmpeg export script run on the reference.
- Not verified: Antigravity loading (could not run it), any generation model output, audio content of the reference.
- Colours in the bibles are estimated from compressed frames.
