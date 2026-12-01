# The automatic pipeline

What Animation Studio does, step by step, from a description (or a picture) to a dancing character, with no human in the loop. Each step names the rule it follows and where the rule lives in `index.html`.

```
describe ─▶ design ─▶ paint ─▶ cut out ─▶ rig ─▶ self-check ─▶ describe skeleton ─▶ direct ─▶ play
 (you)      model     image     app        model   model+app      app                  model     app
```

## 1. Design (Create character)
The model writes a plan (`KIT_PROMPT`). Rules:
- **Pose:** a symmetrical A-pose, front view: arms about 30° away from the body with background showing between arms and torso; legs apart.
- **Accessories sit on one piece.** A scarf, tie or necklace stays on the chest inside the torso outline; a hat stays on the head. Nothing drapes across a joint (no capes, long loose hair or wide sleeves) unless it is its own piece. *Why: a scarf end over a shoulder rides along with the arm when it lifts.*
- **Prompts** follow the prompt recipe in [prompt-guide.md](prompt-guide.md): subject, materials, pose, wear, light from the front-left, a long lens, palette, mood, constraints.

## 2. Paint
One entry point, `paint()`, chooses the image service:
- **OpenAI** (when OpenAI is the model, or chosen): the character on a **transparent background**; scenes at the nearest OpenAI size, cropped to each format. The image model is whatever the account offers (newest `gpt-image` by default).
- **Spicy:** the character on flat green, using the "professionally masked cut-out … composited onto a solid flat fill" wording that avoids floors and shadows.

## 3. Cut out (app)
`computeAlpha`:
- **Transparent picture:** use its alpha and drop faint haze (alpha < 24).
- **Coloured backdrop:** flood from the edges by colour direction (follows lighting gradients, stops at fur), then remove the colour spill only along the edge.
- **Specks:** removed, keeping the main subject.

## 4. Rig (model)
The model reads the picture and returns pieces (`ANALYZE_PROMPT`). Rules:
- **Limb outlines include everything that should swing with the limb**: fur or fabric hanging under it, and the whole paw or hand.
- **Limb outlines stop short of torso clothing** (scarf, tie, straps).
- **Shoulder and hip pivots** sit just inside the body's outline, where the limb meets the torso.
- **Split at visible elbows and knees;** otherwise one piece per limb.

The app then cuts the picture:
- Each pixel goes to the deepest piece whose outline covers it.
- **Leftover scraps** cut off from the body (claw tips just outside an outline) go to the piece they touch.
- **Joint caps:** the parent keeps a disc of the child at each pivot, so joints never open.
- **Gap fill:** where a front piece is lifted off, the body is filled with fur mirrored from across the edge, but **only a short way (3% of the picture)** past the real edge, so no flaps grow.

## 5. Self-check (model + app), automatic after every rig
`checkCuts`: the app draws a 2×2 sheet of test poses:
- **A:** rest, with each piece's outline in its own colour and labelled pivots
- **B:** every limb lifted
- **C:** every limb swung the other way
- **D:** lower joints bent and the head tilted

The model looks at the sheet with the rig coordinates and fixes, in order:
1. Torso clothing moving with a limb: shrink that limb's outline.
2. Scraps left behind, or holes: grow the limb's outline.
3. Bending at the wrong place: move the pivot.
4. Pieces cutting through the face.

It returns only the changed pieces; the app applies them and rebuilds. **Check cuts** on the Rig tab runs another round.

## 6. Describe the skeleton (app)
`rigSpec` writes the text the Director reads: every piece, its parent, draw order, pivot, range, the direction it points, and **which sign lifts it** (`liftSign`: clockwise lifts a limb that points left). *Why: "raise the right paw" is −110° for one arm and +110° for the other.*

## 7. Direct (model)
`DIRECTOR` rules:
- **Stay inside each range.**
- **Motion size:** subtle 5–15% of a range, ordinary gestures 30–50%, dancing, cheering and waving 60–90%.
- **Use each limb's lift sign** to raise it.
- **Move the body and root a little on the beat** (hip sway, a small bounce).
- **Shape:** 5–20 keyframes; loops end where they start.
- **Asked for ideas:** offer 4–5.

## 8. Play (app)
Keyframes interpolate per joint with easing; children inherit their parent's rotation. **Blend into background** adds a contact shadow and tints the character toward the scene's light. **Record video** saves a WebM.

## What still needs a person
- **Taste:** whether the dance is the one you wanted. Ask the Director for changes in plain words.
- **Rare cuts the self-check misses:** **Edit shapes** to drag an outline point or pivot, or **Check cuts** again.
