# Character kits: create a puppet from a description

Use this when someone says "make me a bear" instead of handing over a picture. The model that designs the character also writes its skeleton, so nothing has to be guessed from pixels afterwards.

## Instructions given to the model

> Design a 2D cut-out puppet of: "{description}". Art style: {style, or pick one that suits it}.
> You do not draw it. You write the plan: an image model paints every piece as its own picture, the app masks each one out and places it on a canvas at your coordinates. So your coordinates ARE the skeleton.
>
> 1. **Rest pose:** standing, front or three-quarter view, arms (or front legs) slightly away from the body, legs straight down.
> 2. **Pieces (6–12):** a root body drawn *without* head or limbs; head; upper and lower piece per limb (hand into lower arm, foot into lower leg); tail, ears, wings or a prop only if they move on their own.
> 3. **Overlap:** every piece ends in a rounded joint end reaching about 15% past its pivot into the parent.
> 4. **Coordinates:** pick a canvas W×H (e.g. 800×1000, y down). `box = [x,y,w,h]` is where the piece's picture goes; `pivot = [x,y]` is the joint centre, inside both the piece's box and its parent's box. The root pivot sits at the hips.
> 5. **z:** body 0, head and near limbs positive, far limbs negative.
> 6. **min/max:** natural rotation range in degrees from rest, positive = clockwise on screen.
> 7. **prompt:** this piece only, isolated, in the exact orientation it has in its box ("bear's left upper arm, hanging straight down, rounded shoulder end at top"), with colours and details.
> 8. **style:** one line appended to every prompt so the pieces match: medium, outline, shading, palette with hex colours.
> 9. **key:** a flat background colour that appears nowhere on the character (`#00ff00`; `#ff00ff` for green characters).
> 10. **fullPrompt:** the whole character in the same pose on the key colour.

Reply format:

```json
{"character": {"name": "", "description": "", "facing": "front", "style": ""},
 "style": "", "key": "#00ff00", "canvas": {"w": 800, "h": 1000},
 "parts": [{"id": "body", "name": "Body", "parent": null, "z": 0,
            "box": [300, 320, 200, 340], "pivot": [400, 620],
            "min": -15, "max": 15, "notes": "", "prompt": ""}],
 "fullPrompt": "",
 "environment": {"title": "", "description": "", "prompt": ""}}
```

## What the app does with the plan

1. **Paint.** Each piece goes to Spicy as `prompt + "single separate piece of a 2D paper cut-out puppet, isolated, centred, margin around it, flat solid {key} background, no shadow, no ground, no text" + style`. The image size follows the box's shape (longest side 768, multiples of 64).
2. **Mask.** Flood-fill the key colour from the image edges, soften the edge by one pixel, crop to what is left.
3. **Place.** Scale the piece to fit its box. Keep the joint end on the pivot side: a pivot near the top aligns the picture to the top of the box, near the bottom to the bottom, and so on.
4. **Assemble.** Each piece is its own complete picture, so there is no gap to fill: pieces fully overlap at the joints, like a paper puppet held together with brads.
5. **Fix.** In *Edit shapes*, drag a piece to move it, scroll to resize, drag the ring to move a pivot. Under a piece's *Settings*, edit its prompt and *Repaint this piece*.

## Two methods

| | Parts kit | One picture, then auto-rig |
|---|---|---|
| Painting | one image per piece | one full-body image |
| Skeleton | exact, from the plan | found by image analysis |
| Overlap | complete (separate pieces) | joint caps plus filled gaps |
| Look | pieces can drift in style; repaint any that don't match | most consistent |
