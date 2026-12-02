# SCENE PROMPT — EP### scene N
**START FRAME (image prompt)**
{BABY LOCK BLOCK} {MOM LOCK BLOCK if present} Expression {E-id}: {key shapes}. Pose: {pose}. Setting: {Kitchen detail}. Camera: {shot size, angle, lens}. {STYLE LOCK BLOCK} Negative: {character neg} {style neg}
**VIDEO PROMPT (image-to-video, 9:16, {n}s, 24 fps, first frame = start frame)**
{BABY LOCK BLOCK} ... Action: 0-{a}s {action/expression}; {a}-{b}s {action/expression}. Camera: {size}, {movement}. Lighting: golden-hour window {side}. Audio (if supported): {dialogue/sfx}. {STYLE LOCK BLOCK} Negative: {character neg} {style neg}, no text, no subtitles, no watermark, no camera shake.
**CONTINUITY**: end pose / props / hand positions -> next scene start frame.
PARAMS: seed {same all episode}, duration {n}, aspect 9:16
