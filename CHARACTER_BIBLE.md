# CHARACTER BIBLE — permanent, authoritative
Ground truth: `reference/reference.mp4` (see `reference/REFERENCE_ANALYSIS.md`, `reference/key_frames.png`).
Names below are role placeholders: **BABY** (lead) and **MOM** (recurring support). Rename in one place: the "Identity" table.

> **Originality note.** The reference is another creator's branded character (@HelloTinyOllie). This bible reproduces it faithfully because you asked for that. To build a channel that is yours and not mistaken for theirs, change 2-3 signature items in section 7 (e.g. hood animal/colour, hair colour, onesie motif) *once, here*, and every skill follows. Never reuse their watermark.

## 0. CHARACTER LOCK BLOCK (paste verbatim at the start of EVERY image/video prompt for BABY)
```
BABY: a chubby toddler (about 12-18 months) in polished Pixar-style 3D animation. Very large round head (head about 1/2 of body height), soft round cheeks with pink blush, fair warm peach skin with subtle subsurface glow. Huge glossy dark-brown eyes with large white sclera and crisp window catchlights, thin arched dark-brown eyebrows, tiny button nose, small rosebud pink lips. Short chocolate-brown hair with side-swept bangs and wispy strands showing under the hood. Wears a chunky olive-green crochet frog-hood with two bulging white-and-black crochet eyes on top, pink oval crochet patches below the eyes, thick cream bobble-stitch trim around the face opening, and a knobby green bobble cluster hanging at each side of the chin. Cream ribbed long-sleeve onesie with a small smiling green frog applique on the chest. Tiny chubby hands with dimples, short fingers.
```

## 0b. MOM LOCK BLOCK (paste verbatim whenever MOM appears)
```
MOM: a young woman in the same polished Pixar-style 3D animation. Long voluminous wavy chestnut-brown hair to mid-back, warm tan skin, large expressive brown eyes with long lashes, soft stylised features, small gold hoop earrings, gold wedding ring. Off-shoulder soft pink knit sweater with a drawstring tie at the waist and matching pink shorts.
```

## 1. Identity
| Field | BABY | MOM |
|---|---|---|
| Role | Protagonist, tiny but dominant | Foil / authority figure, usually busy, reacts late |
| Apparent age | 12-18 months (acts like an adult) | late 20s |
| Name | `[CHOOSE]` | `[CHOOSE]` |
| Signature | Frog hood + adult-attitude on a baby face | Pink knit + long wavy hair |

## 2. Face (BABY)
- Head: wide, round, slightly flattened-oval; cheeks full and low, chin small and soft; head width about equal to shoulder width.
- Eyes: very large, set wide and slightly low on the face, roughly 1/4 of face width each. Iris dark brown, nearly black pupil, each eye has one large round catchlight (upper left) and one small secondary light. Visible white sclera all round enables side-eye gags. Upper lids heavy-capable (half-lid smirk), thin dark upper lash line, no heavy lashes.
- Eyebrows: thin, dark brown, softly arched at rest; they are the main anger tool (V-shaped, thick, pulled down and inward when angry) and sit well above the eyes when surprised.
- Nose: tiny rounded button, pink-tipped, minimal bridge.
- Mouth: small pink rosebud; extremely elastic. Shows a few tiny upper teeth and tongue only in shouting.
- Cheeks: constant pink blush, brighter when angry or embarrassed.
- Skin: fair warm peach, soft satin finish, light subsurface scattering (ears/nose glow in backlight), no pores, no wrinkles except anger creases between brows and on the nose bridge.
- Hair: short chocolate-brown, straight bangs swept to one side across the forehead, 3-6 wispy flyaway strands, tucked under the hood trim.

## 3. Body (BABY)
- Proportions: head about 1/2 of total height; short torso; very short limbs; chubby wrists with a baby fold.
- Hands: small chubby, dimpled knuckles, short stubby fingers; hold objects bigger than their hands (phone looks oversized). Index finger used for pointing gags.
- Seated by default (high chair). Standing/walking only on explicit script request, with the same proportions.

## 4. Clothing and accessories (BABY) — DO NOT CHANGE between episodes
- **Frog hood**: chunky crochet, olive/sage green (`#7A8F4E` approx.), popcorn/bobble stitch texture; two raised bulging eyes (white sphere, black pupil, small highlight) on top; two pink oval patches (`#E8798A` approx.) under them; thick cream (`#F3E9DA` approx.) bobble trim framing the face; a knobby green bobble cluster hangs from each side of the chin.
- **Onesie**: cream (`#F4EBDD` approx.) ribbed knit, long sleeves, snug at wrists; small green frog-face applique (smiling, lighter belly, two eye bumps) centred on the chest.
- No shoes shown in reference (feet not visible); if needed: bare feet.
- Colours above are estimated from frames; confirm with a colour-picker on `reference/key_frames.png` and update here once.

## 5. MOM details
Face: soft oval, large eyes, small nose, full lips, light blush. Expressions seen: absorbed/neutral (back to camera), shock (round "O" mouth, eyes huge), worried-scolding (brows up in the middle, hand gestures), hands raised and wet. Body: slim, stylised, realistic-cartoon proportions (head about 1/7 of height). Always in the pink knit set unless the script says otherwise (then record the change in `examples/` and keep hair/jewelry).

## 6. Palette
Hood green `#7A8F4E` · cream `#F3E9DA` · pink patch `#E8798A` · skin peach `#F2C2A4` · hair `#4A2E22` · MOM sweater `#EFB6BE` · MOM hair `#6B3F2A` · kitchen wood `#C99A63` · brass `#C9A04A` · sky `#8EC5F0`. (Approximate; refine with a picker.)

## 7. Swappable identity items (edit here to differentiate your brand)
- Hood animal and colour · onesie appliqué · hair colour · MOM hairstyle · brass faucet colour. Everything else stays locked.

## 8. Personality (BABY)
Tiny boss. Treats a phone call like a CEO. Dramatic, stubborn, entitled, secretly adorable. Never actually malicious. Ends escalations with a smug or sulky button. MOM: loving but frazzled, always one beat late to the chaos.

## 9. Expression library (BABY) — ids used by all skills
| ID | Look | Key shapes |
|---|---|---|
| E01 NEUTRAL | cute blank | eyes wide open, brows resting arch, tiny closed pout |
| E02 CURIOUS | "o" mouth | brows slightly up, small round mouth, eyes fixed on object |
| E03 SIDE-EYE | suspicious | irises pushed fully to one side, one brow lower, lips pressed flat |
| E04 ANNOYED | unamused | heavy upper lids, brows lowered, mouth a flat line, cheeks puffed slightly |
| E05 ANGRY | furious | brows V-shaped/thick, nostrils flared, jaw clenched, cheeks redder |
| E06 SHOUT | yelling | mouth wide open, teeth and tongue visible, eyes huge or squeezed, brows crushed down |
| E07 SULK | pout | arms crossed, lower lip pushed out, eyes rolled upward |
| E08 EYE-ROLL | dismissive | irises up and to the side, brows flat, head tilted back |
| E09 SMUG | win | half-lidded eyes, one corner of the mouth up, chin slightly raised |
| E10 SURPRISED | shock | huge round eyes, brows high, small round mouth |
| E11 HAPPY | giggle | eyes bright, wide smile, eyes squint slightly, cheeks lifted |
| E12 CRYING | tears | eyes glassy with large tears, brows tilted up in centre, wobbling lip, mouth open |
| E13 CONFUSED | head tilt | one brow up, mouth skewed, slight head tilt |
Rule: every expression changes eyebrows, eyelids, mouth and cheeks together. Eyes never stay frozen.

## 10. Movement library
Idle (always on): blink every 3-5 s (3-frame blink), micro head sway ±1°, breathing in chest, finger fidgets. Reaction timing: 6-12 frames to start an expression, hold 12-24 frames for comedic read. Anger ramps over 2-3 s through E04 -> E05 -> E06. Head: tilts and fast snaps toward things; Hands: grab, point (index finger), hold phone to ear, cross arms. Body: leans forward when arguing, sinks back when sulking.

## 11. Consistency rules (hard)
1. Always paste the LOCK BLOCK(s). Never paraphrase them.
2. Hood details (two eyes, pink patches, cream trim, chin bobbles) must be visible in every frame where the head is visible. If cropped, the pattern must still read as the same hood.
3. Same eye style and catchlights always; no realistic pupils, no changing iris colour.
4. Same head size ratio; no teen/adult face.
5. Same onesie and frog appliqué whenever the chest is visible.
6. One character per image/video generation unless the script needs two. For two-character shots, generate each from its reference image and composite, or use image-to-video from a start frame that already contains both.
7. Start every video clip from an approved start frame image of this character (image-to-video), never from text only.
8. Use the same seed / reference image set (section 13) across a whole episode.

## 12. NEGATIVE PROMPT (character)
```
different face, different hood, hood colour change, missing frog eyes, missing pink patches, missing chin bobbles, realistic human baby, photorealistic skin pores, uncanny valley, adult face on baby, teenager, extra fingers, fused fingers, missing fingers, deformed hands, asymmetric eyes, cross-eyed (unless E03/E08 requested), dead eyes, flat lighting, anime style, 2D cartoon, sketch, claymation, text, watermark, logo, subtitles burned in, blurry face, melting face, hair changes colour, extra limbs, wrong clothing
```

## 13. Reference image set (generate once, approve, store in `assets/character/`)
Use prompts in `prompts/character-prompts.md`: front, side, three-quarter, full-body seated, face close-up, expression sheet (E01-E13), standing, sitting-in-high-chair, MOM front/three-quarter/back. Name files `baby_front.png`, etc. These files are the only allowed visual anchors for later video generation.

## 14. Image prompts (copy-ready; each = LOCK BLOCK + view)
Defined in `prompts/character-prompts.md` (kept in a separate file so the bible stays small). All of them start with section 0.
