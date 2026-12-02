# VISUAL STYLE BIBLE — "Warm Pixar Kitchen"
Derived from `reference/reference.mp4`. Items marked (inferred) come from framing/appearance and should be confirmed by test renders.

## 0. STYLE LOCK BLOCK (paste verbatim in every image/video prompt, after the character lock block)
```
Polished Pixar-style 3D animated feature-film look. Soft cinematic golden-hour sunlight streaming through a large window as warm backlight and rim light, soft fill bounce from a cream kitchen, gentle ambient occlusion, creamy shallow depth of field with softly blurred bright background, crisp chunky yarn micro-detail on crochet, silky skin with subtle subsurface scattering, high-end render, warm peach-cream-green colour palette, vertical 9:16 composition, 24 fps, smooth natural animation, no camera shake.
```

## 1. Rendering
Stylised-realistic CG feature-animation: simplified, rounded forms; big expressive eyes; physically-plausible soft shading; no outlines; no toon shading; no photoreal skin.
- Skin: satin, subsurface scattering, slightly glowing ears/nose/cheeks in backlight.
- Fabric: crochet/knit shows individual stitches, fuzzy fibre edges and soft contact shadows. Knit sweater has visible rib pattern.
- Hair: grouped strands with fine flyaways and specular sheen; MOM's hair moves with secondary motion.
- Eyes: glossy cornea, large catchlights, slight reflections of the window.

## 2. Lighting (fixed setup)
- Key: low warm sun from the window behind/side (golden-hour, about 3200-4000K feeling), produces warm rim on hair and hood.
- Fill: soft cream bounce, low contrast shadows, never harsh black.
- Highlight bloom: mild glow on the window and edges.
- Shadows: soft, warm-tinted (brown-peach), not grey.
- Time of day: always bright morning/afternoon in this kitchen unless the script says otherwise.

## 3. Colour grading
Warm, slightly lifted blacks, soft contrast, saturation medium-high on greens/pinks, skin kept peachy (never orange or grey). Background blues (sky) slightly desaturated so skin and hood pop. Same grade on every clip; apply a single LUT or the ffmpeg `eq`/`colorbalance` preset in `scripts/ffmpeg-export.sh`.

## 4. Camera (the reel language)
- Format: vertical 9:16, 1080x1920 final (reference is 720x1280).
- Opening: wide-medium establishing, eye level or slightly low, character left, second character background right.
- Main coverage: tight close-ups (face fills most of frame, head crowns at top, chest/phone at bottom), about 85mm-equivalent look, f/1.8-2.8 depth.
- Reaction cutaways: medium shot of MOM, side/three-quarter.
- Movement (inferred): mostly locked-off with micro push-in and tiny drift; no whip pans; no handheld shake.
- Cut rhythm: 1.5-5 s per shot, with 7 s max holds on a tight face build-up.

## 5. Environment (permanent set: "THE KITCHEN")
Bright modern kitchen, cream/white quartz counters, light-oak wood cabinets and wall shelves, brass/gold faucet, big window with green trees and blue sky, small potted plants, soap bottles by the sink, cream high chair with beige seat and wood legs, dark smartphone on counter. Keep layout fixed: window behind-left of sink, high chair at the counter's left end, sink at right. Add new sets only via `prompts/environment-prompts.md` and keep the same style/lighting.

## 6. Composition rules
- Subject eyes in the upper third; face occupies 55-80% of frame width in close-ups.
- Instagram safe area on 1080x1920: keep eyes, mouths, key props and all text inside x 60-1020, y 250-1450 (top ~13% and bottom ~25% are covered by UI). Faces/hood may extend beyond this in tight close-ups, but never text. Never add a watermark in the frame.
- Background always softly blurred; bright window = bokeh blobs.
- Props must be larger than baby's hands for humour (phone).

## 7. Animation smoothness
24 fps. Ease-in/ease-out on all moves; squash and stretch on faces (jaw drop, cheek puff); overlap/follow-through on hood bobbles and MOM's hair; eyes lead head movement by 2-3 frames.

## 8. Continuity checklist
Same hood/outfit, same kitchen layout, same time-of-day light direction (window always the same side per shot), same phone model/colour, same colour grade, same watermark-free frame, same aspect ratio.

## 9. Output spec
1080x1920, 24 fps (locked for the whole channel), H.264 High, yuv420p, BT.709, AAC 48 kHz stereo, 8-12 Mbps video. See `VIDEO_PRODUCTION_WORKFLOW.md` §Delivery.

## 10. Negative prompt (style)
```
photorealistic, live action, anime, 2D, flat shading, cel shading, outlines, harsh shadows, overexposed, grey skin, cold blue tint, low-poly, noisy, grainy, text, captions burned in, watermark, logo, frame border, black bars, letterbox, camera shake, fisheye distortion, extreme motion blur, morphing background, flickering textures, changing kitchen layout
```
