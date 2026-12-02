#!/usr/bin/env bash
# Static checks only (does not test Antigravity itself).
cd "$(dirname "$0")/.."; fail=0
for f in README.md AGENTS.md CHARACTER_BIBLE.md VISUAL_STYLE_BIBLE.md STORYTELLING_BIBLE.md AUDIO_BIBLE.md VIDEO_PRODUCTION_WORKFLOW.md templates/EPISODE_TEMPLATE.md templates/STORYBOARD_TEMPLATE.md templates/SCENE_PROMPT_TEMPLATE.md prompts/character-prompts.md prompts/environment-prompts.md prompts/animation-prompts.md prompts/voice-prompts.md prompts/negative-prompts.md examples/sample-episode.md reference/reference.mp4; do
  [ -s "$f" ] || { echo "MISSING/EMPTY $f"; fail=1; }; done
for d in reference-video-analyzer character-consistency scene-designer cinematography-director 3d-animation-director video-prompt-engineer audio-director reel-editor quality-control production-orchestrator; do
  f=".agents/skills/$d/SKILL.md"; [ -s "$f" ] || { echo "MISSING $f"; fail=1; continue; }
  head -1 "$f" | grep -q '^---$' || { echo "NO FRONTMATTER $f"; fail=1; }
  grep -q "^name: $d$" "$f" || { echo "NAME MISMATCH $f"; fail=1; }
  grep -q '^description: .\{30,\}' "$f" || { echo "WEAK DESCRIPTION $f"; fail=1; }
  grep -qE 'BIBLE|STORYTELLING|AUDIO_BIBLE|WORKFLOW' "$f" || { echo "NO BIBLE REFERENCE $f"; fail=1; }
done
# lock block in prompts must equal the bible's block
python3 - <<'PY' || fail=1
import re,sys
cb=open('CHARACTER_BIBLE.md').read(); cp=open('prompts/character-prompts.md').read()
b=re.search(r"## 0\. CHARACTER LOCK.*?```\n(.*?)\n```",cb,re.S).group(1)
m=re.search(r"## 0b\. MOM LOCK.*?```\n(.*?)\n```",cb,re.S).group(1)
ok=b in cp and m in cp
print("lock blocks match prompts/character-prompts.md" if ok else "LOCK BLOCK DRIFT in prompts/character-prompts.md"); sys.exit(0 if ok else 1)
PY
[ $fail -eq 0 ] && echo "ALL CHECKS PASSED" || echo "CHECKS FAILED"; exit $fail
