# Prompt guide: creative, realistic images for Spicy

The app no longer sends Spicy a one-line description. The model first writes a full prompt for every image, following the recipe below; Spicy then paints from that.

## The recipe (sent to the model with every request)

Write each prompt as **one paragraph of 70–130 words**, in this order:

1. **Shot and medium:** "Photorealistic studio photograph", "Cinematic matte painting".
2. **Subject and identity:** species or type, age, build, distinctive features; costume in real materials (hand-knitted chunky wool, scuffed oiled leather, brushed brass).
3. **Pose and orientation:** exactly what the rig needs.
4. **Surface and wear:** fur direction, frayed threads, dust, scratches.
5. **Light:** key from the **front-left at 45°**, the same for every image of the character, plus its quality, colour temperature, fill and rim.
6. **Camera:** lens, height, depth of field.
7. **Palette:** 3–5 named colours and the grade.
8. **Mood and atmosphere.**
9. **Constraints, last:** backdrop and what must not appear.

Use concrete nouns, never "beautiful", "amazing" or "masterpiece".

**Characters and pieces:**
- Isolate the subject on a flat seamless chroma backdrop, with soft even light, no cast shadow and no floor.
- Keep the whole subject in frame with a margin, sharp throughout.
- Use an **85–135 mm lens** so the view is near-orthographic and separately painted pieces line up.

**Environments:**
- Wide shot (24–35 mm), camera at the chest height of a standing character.
- Open ground in the centre foreground that reads as a floor.
- Three depth layers with atmospheric haze.
- Light from the front-left to match the character.
- No people, animals or text.

## Looks

The Create dialog and the Backgrounds tab have a **Look** choice that adds a style line:

| Look | Style line |
|---|---|
| Photoreal (default) | full-frame camera, physically accurate materials, natural grade, high dynamic range |
| Cinematic concept art | realistic light, painterly edges, rich colour script, film grain |
| Feature-animation 3D | appealing shapes, subsurface scattering, soft global illumination |
| Storybook painting | gouache, visible brush texture, warm limited palette |
| Flat vector | thick outlines, toy-like shapes, flat colour |

## Worked example: "a brown bear in a red knitted scarf", Photoreal

### 1. The skeleton the model designs (canvas 800 × 1000)

| Piece | Parent | z | Box [x, y, w, h] | Pivot | Range |
|---|---|---|---|---|---|
| body (torso + scarf) | — | 0 | 255, 300, 290, 400 | 400, 640 (hips) | −15..15 |
| head | body | 3 | 270, 70, 260, 270 | 400, 320 (neck) | −30..30 |
| arm_l_up | body | 1 | 175, 330, 100, 190 | 240, 355 (shoulder) | −160..160 |
| arm_l_lo (forearm + paw) | arm_l_up | 2 | 170, 490, 110, 210 | 225, 505 (elbow) | −120..120 |
| arm_r_up | body | 1 | 525, 330, 100, 190 | 560, 355 | −160..160 |
| arm_r_lo | arm_r_up | 2 | 520, 490, 110, 210 | 575, 505 | −120..120 |
| leg_l_up | body | −1 | 285, 640, 110, 170 | 340, 660 (hip) | −60..60 |
| leg_l_lo (shin + foot) | leg_l_up | −1 | 265, 780, 130, 200 | 335, 795 (knee) | −90..90 |
| leg_r_up | body | −1 | 405, 640, 110, 170 | 460, 660 | −60..60 |
| leg_r_lo | leg_r_up | −1 | 405, 780, 130, 200 | 465, 795 | −90..90 |

Each joint end is painted rounded and reaches about 15% past its pivot into the parent, so the pieces overlap at any angle.

### 2. Shared style line (added to every piece)

> Photorealistic, full-frame camera with a 105 mm lens, physically accurate fur and wool, key light from the front-left at 45° at 5200 K, soft fill, faint warm rim light; palette chestnut brown, umber, honey gold, cranberry red, charcoal; natural grade, high dynamic range.

### 3. Full character (the "one picture, then auto-rig" method), 832 × 1216

> Photorealistic full-body studio photograph of an adult brown bear standing upright on its hind legs like a person, facing the camera in a calm neutral rest pose: front paws hanging slightly away from its sides with a clear gap between arms and body, hind legs straight and slightly apart, head level and looking at the viewer. It wears a hand-knitted chunky red wool scarf wrapped once around its neck, fringed ends hanging over its chest. Dense layered fur in warm chestnut and umber with sun-bleached golden tips, damp black nose, amber eyes with bright catchlights, dark horn-coloured claws. Shot with an 85 mm lens at chest height, near-orthographic flat perspective, the entire body in frame with a generous margin. Soft even key light from the front-left, gentle fill, faint rim light, no cast shadow, no floor, isolated on a perfectly flat seamless pure chroma-key green #00FF00 backdrop. Tack-sharp head to toe, individual fur strands visible, natural colour grading.

### 4. Pieces (the "parts kit" method)

Every piece prompt ends with: *One separate piece only, isolated and centred, the whole piece in frame with a margin around it, near-orthographic long-lens view, soft even key light from the front-left, no cast shadow, no floor, flat seamless solid #00ff00 backdrop, no text.* + the style line.

**head**, 768 × 768:
> Photorealistic head and short neck of an adult brown bear facing the camera, ears rounded and alert, broad dished muzzle with a damp black nose, amber eyes with crisp catchlights, a gentle knowing expression. Thick chestnut fur with golden tips swept back from the brow, denser and darker around the ears. The neck ends in a soft rounded base where the fur thins slightly, with no scarf and no shoulders.

**body**, 576 × 768:
> Photorealistic torso of an adult brown bear seen from the front, upright, with no head, no arms and no legs: a barrel-shaped chest and belly with rounded shoulder, hip and neck sockets. A hand-knitted chunky cranberry-red wool scarf wraps the top of the chest, cable-knit texture with a few loose loops, fringed ends hanging down the left side of the belly. Fur lighter and softer on the belly, darker umber on the flanks.

**arm_l_up**, 448 × 768:
> Photorealistic upper arm of an adult brown bear, hanging straight down, the shoulder end at the top domed and full of thick fur, the elbow end at the bottom rounded. Coarse chestnut guard hairs over a woolly undercoat, fur flowing downward, a little dust caught in the tips.

**arm_l_lo**, 384 × 768:
> Photorealistic forearm and front paw of an adult brown bear, hanging straight down with the paw at the bottom, palm facing the body, five dark horn-coloured claws slightly curled. The elbow end at the top is rounded and furry. Leathery black paw pads just visible, fur shorter and darker toward the wrist.

**leg_l_up**, 448 × 704:
> Photorealistic thigh of an adult brown bear standing upright, pointing straight down, heavy and muscular, the hip end at the top rounded and furry, the knee end at the bottom rounded. Dense umber fur with golden tips catching the front-left light.

**leg_l_lo**, 448 × 704:
> Photorealistic lower leg and hind foot of an adult brown bear standing upright, shin pointing straight down, the broad flat foot at the bottom facing forward with five short dark claws, the knee end at the top rounded. Fur matted slightly at the ankle with a trace of dry mud.

Right-side pieces repeat these prompts mirrored ("…the paw turned toward the body on the right side…").

### 5. Background, 1344 × 768

> Cinematic wide establishing photograph of an old-growth Pacific Northwest forest clearing at golden hour, shot on a 28 mm lens from the chest height of a standing person. In the centre foreground, an open stretch of soft moss and pine needles forms a clear, level floor. Framing the left foreground, a fallen cedar log draped in ferns; in the mid-ground, towering Douglas firs with shafts of warm sunlight slanting from the front-left through drifting haze; far behind, blue misted ridgelines. A weathered wooden trail sign and a tin honey pail sit at the clearing's edge. Palette moss green, honey gold, bark brown, cool slate blue; rich natural grade, high dynamic range, crisp detail. No people, no animals, no text.

(The honey pail and the trail sign hint at the character's life, which the recipe asks for.)

## What the experiments showed (December 2026, Spicy / Krea 2 Turbo)

About 25 renders at roughly 5 seconds each; the results are in `examples/lab/`.

| Question | Finding | What the app does now |
|---|---|---|
| Pose for rigging | "Symmetrical A-pose, arms about 30° from the body with backdrop between arms and torso, legs apart" is followed reliably and gives clean shoulder and hip joints. | The model is told to ask for an A-pose for full characters. |
| Backdrop | "…on a seamless green backdrop" still paints a floor, horizon line and shadow. **"Professionally masked cut-out of … composited onto a solid flat #00ff00 fill like a product-photo cut-out"** gives a flat, even backdrop with no floor. | The app adds that wording itself; the model is told not to describe backdrops. |
| Backdrop colour | Grey blends into fur. Magenta keys away red clothing (the scarf vanished). Green is the safe default; blue for green characters. | `key` rules updated; magenta forbidden for red or pink characters. |
| Parts kit vs one picture (photoreal) | Separately painted realistic pieces don't share proportions: the torso grew small arms, the upper arms grew paws, and the lower legs turned sideways. One A-pose picture, auto-rigged, is consistent and poses well. | "One picture, then auto-rig" is the default; the parts kit is recommended for flat and storybook looks. |
| Cut-out | Matching by distance to a single average colour fails on lit gradients; matching by hue holds. Spill removal must stay at the edges or it tints the whole character. | Hue-based keying, edge-only despill, speck removal. |
| Approximate outlines | Claw tips outside an outline stayed behind as floating scraps when the limb moved. | Scraps cut off from the body are handed to the piece they touch. |
| Gap fill | A smooth fill reads as a smear on fur. | Mirrored-texture fill: the fill keeps its average tone but takes fur detail from across the edge. |
| Studio character on a scene | Studio light looks pasted on. | "Blend into background": a contact shadow plus a light match to the scene's colour (Profile tab, on by default). |
| Environments | The recipe holds across 16:9 and phone portrait, interiors and exteriors, and the photo and storybook looks; it invents story props (honey jars, a fishing float). | No change needed. |
