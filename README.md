# Animation Studio

Hand it a picture of a character. It cuts the picture into overlapping, jointed pieces (head, arms, legs, tail, whatever it can see), picks pivot points from the character's own geometry, and puts the puppet on a stage where you can rotate every piece on its joint. A large language model reads a plain-text description of that rig and animates the character from your prompts, inside the limits of the rig. Backgrounds are written from the image and rendered with the Spicy image creator in phone, tablet and widescreen formats.

Everything is one file: `index.html`.

## How it works, end to end

[docs/pipeline.md](docs/pipeline.md) defines every automatic step: design rules (A-pose, accessories on one piece), painting, cut-out, rigging rules, the self-check with test poses, the skeleton description (including which sign lifts each limb), and the Director's motion rules.

## Two ways in

- **New from image:** bring your own picture; the model finds the pieces and joints in it.
- **Create character:** describe one ("a brown bear in a red scarf"). The model designs the puppet and its skeleton, Spicy paints every piece on its own, and the app masks and assembles them, ready to animate. See [docs/character-kit.md](docs/character-kit.md) for the instructions the model follows. Image prompts follow the recipe in [docs/prompt-guide.md](docs/prompt-guide.md), with a worked bear example.

## How it works (from an image)

1. **Import.** Drop an image on the stage or press *New from image*. It is scaled to at most 1024 px and stored with a new profile.
2. **Analyze.** The model looks at the image and returns the pieces as polygons, a pivot for each joint, parent/child links, draw order (z) and rotation limits. It also says whether the background is plain enough to cut away and writes the character's environment. With no model, *Template rig* gives a humanoid starting point.
3. **Cut.** Each pixel goes to the deepest piece whose outline covers it. Overlap is built in two ways:
   - **Joint caps.** The parent keeps a disc of the child around each pivot, so a rotated limb never opens a gap at the shoulder or hip.
   - **Fill underneath.** Where a piece drawn *in front* is cut out of its parent, the hole is filled by push-pull diffusion from the surrounding pixels (colour and alpha), so the body underneath still reads as whole when the arm swings away. Pieces drawn *behind* (negative z, like a far arm) leave the parent untouched.
4. **Pose.** Drag a piece to rotate it on its joint (clamped to its range); drag the body to move the character, shift-drag to rotate it, scroll to resize. *Edit shapes* lets you drag outline points and pivots; click a **+** between two points to add one, select a point and press **Remove point** (or Delete) to remove it. Cuts rebuild live.
5. **Direct.** Type a motion, or press *Give me ideas* for 4–5 options in the vein you describe, then click one. The model replies with keyframes; the theater plays them. Every animation is saved on the profile. *Record video* saves a WebM.
6. **Backgrounds.** Edit the environment text or prompt, pick formats, press *Render with Spicy*. Results are saved as reusable backgrounds; choosing one also sets the stage aspect. You can import any image as a background too.

## Profiles

One profile per imported image, saved automatically:

| Field | Meaning |
|---|---|
| `image` | stored image reference, width, height |
| `bgRemoval` | background cut-out on/off and tolerance |
| `character` | name, description, facing, art style |
| `rig.parts[]` | `id, name, parent, z, polygon[x,y,…], pivot[x,y], min, max, notes` in image pixels |
| `pose` | current angle per piece, degrees from rest |
| `placement` | `x, y` (stage fractions of the image centre), `h` (height as a fraction of stage), `rot`, `flip` |
| `aspect` | `16:9`, `iphone`, `ipad`, `ipad-p`, `1:1` |
| `backgroundId` | chosen background |
| `environment` | title, description, image prompt |
| `animations[]` | saved keyframe animations |
| `chat` | director conversation |

*Export profile JSON* downloads all of it plus the rig spec.

## Rig spec (what the model reads)

```
RIG SPEC v1: "Tin Robot"
image: 600x820 px. Points are image pixels, origin top-left, +x right, +y down.
angles: degrees relative to the rest pose as drawn (0 = as drawn). Positive = clockwise on screen. A child piece inherits its parent's rotation.
stage: aspect 16:9 ... now x=0.5 y=0.55, height=0.82 of stage, rot=0, mirrored=false.

PIECES (indent = child of the line above; z: higher draws in front)
- body [root] "Body" z=0 pivot=(300,540) range=-20..20 extends up 480px from pivot
  - head "Head" z=3 pivot=(300,296) range=-30..30 extends up 244px from pivot | head with antenna
  - arm_r_up "Upper arm (screen right)" z=1 pivot=(427,335) range=-170..170 extends down 105px from pivot
    - arm_r_lo "Forearm + hand (screen right)" z=2 pivot=(427,442) range=-140..140 extends down 152px from pivot
CURRENT POSE: body=0, head=0, ...
```

## Animation format

```json
{"title": "Wave hello", "duration": 3, "loop": true,
 "keyframes": [
   {"t": 0,   "pose": {"arm_r_up": 0}, "root": {"x": 0.5, "y": 0.55}},
   {"t": 0.6, "ease": "out", "pose": {"arm_r_up": -150, "head": 8}},
   {"t": 3,   "pose": {"arm_r_up": 0, "head": 0}}
 ]}
```

Angles are degrees from rest. Each channel interpolates between the keyframes that set it. `ease` (`linear | in | out | inOut | step`) shapes the move into that keyframe. `root` takes `x, y, rot, scale, flip`.

## Models

*Model settings* picks the model:

- **Claude in this artifact.** The default when the page runs as a claude.ai artifact. Uses the viewer's own Claude account, no key.
- **Anthropic API.** Your key and model id, called from the browser.
- **OpenAI-compatible.** Base URL, key and model: OpenAI, OpenRouter, Ollama, LM Studio and others. Image analysis needs a vision model.

Keys are kept in the browser's localStorage only. claude.ai artifacts block requests to other hosts, so the API providers work when the page is hosted elsewhere: GitHub Pages, any static host, or opened as a local file.

## Image generation (Spicy)

Spicy is the Hugging Face Space `MarkTheArtist/Spicy-krea2` (Krea 2 Turbo on ZeroGPU). *Model settings → Image generator* picks how the page reaches it:

- **Claude connector:** inside claude.ai the page calls the *Marks Image Creator* connector as the viewer.
- **Hugging Face directly:** anywhere else, the page calls the Space's `/generate_image` endpoint with the official Gradio JS client (`@gradio/client@2.7.2`, loaded from jsDelivr), using **your Hugging Face access token**. ZeroGPU time is charged to the token's account: without a token you get a small anonymous quota; a free account gets more and PRO the most. Make a read token at <https://huggingface.co/settings/tokens>. *Test with a small image* checks it.
- **Automatic** (default): the connector inside claude.ai when no token is set, Hugging Face otherwise.

A GitHub login or token does not authenticate to Hugging Face, so the page never asks for one.

| Format | Size |
|---|---|
| 16:9 widescreen | 1344 × 768 |
| iPhone portrait | 704 × 1520 |
| iPad landscape 4:3 | 1152 × 864 |
| iPad portrait 3:4 | 864 × 1152 |
| Square | 1024 × 1024 |

## OpenAI for everything

Choose **OpenAI-compatible** with base URL `https://api.openai.com/v1` and your OpenAI key, and leave *Image generator* on **Automatic** (or pick **OpenAI images**). Then OpenAI does every step: reading the picture, finding the joints, writing environments, designing created characters, directing, and painting characters, pieces and backgrounds with its image model (automatic: the newest image model your OpenAI account lists; "Find my image models" shows them). Characters and pieces are requested on a transparent background, so no green-screen removal is needed; scenes are generated at the nearest OpenAI size and cropped to each format.

## Running outside claude.ai

**Live:** https://animation-studio-1mnv.netlify.app (Netlify; `netlify.toml` runs `scripts/build-site.sh`, which wraps `index.html` in a full HTML document into `dist/`).

The page is a single static file with no build step. Open `index.html` directly in a browser, or serve it from any static host (GitHub Pages, Netlify, `python3 -m http.server`). Then, in *Model settings*:

1. Pick **Anthropic API** or **OpenAI-compatible** and add a key (stored only in this browser). Step-by-step: [docs/getting-api-keys.md](docs/getting-api-keys.md); Anthropic keys come from https://platform.claude.com/settings/keys.
2. Under *Image generator*, choose **Hugging Face directly** (or leave Automatic) and paste a Hugging Face token from https://huggingface.co/settings/tokens.

Profiles, backgrounds and images are then kept in the browser's IndexedDB.

## Install as an app (PWA)

On the hosted site (GitHub Pages or Netlify) the app can be installed: **Install** in Chrome or Edge's address bar, **Add to Home Screen** on iPhone and iPad (Share menu), or Android's install prompt.

- `manifest.webmanifest`: standalone display, dark theme colour `#141317`, icons at 192 and 512 px as regular and maskable (Android crops maskable ones to a circle or squircle).
- `sw.js`: caches the app, the example bear and backgrounds, the help page and the Settings Hub loader, so it opens offline. The app's own files load network-first, so updates show up; Google Fonts and jsDelivr libraries are cache-first; AI and hub requests are never cached. Every build stamps the cache name with the commit (`animstudio-<commit>`), so each publish refreshes installed copies automatically; the version shows at the bottom of Model settings.
- `icons/`: painted by Spicy (`icons/source/icon-source.png`), resized to 192, 512, maskable 192 and 512, the 180 px `apple-touch-icon.png` for iOS, and a 32 px favicon.
- The manifest link, icon links and iOS web-app tags are added to the page head by `scripts/build-site.sh`; the service worker is registered by `index.html` (not inside claude.ai, which doesn't allow it).

## Saving to one file

**Profile tab → Save to file** writes a single `.animstudio.json` with everything for a character: picture, pieces and joints, poses, animations, backgrounds (images embedded), environment, chat and settings, plus API keys if you tick the box. **Back up all profiles** saves every profile in one file. **Open saved file** restores it on any device. Format: [docs/file-format.md](docs/file-format.md).

## Sync across devices (Settings Hub)

The **Sync across devices** panel at the bottom of *Model settings* connects the app to the Settings Hub (https://markplaga-settings-hub.netlify.app) with the hub token. App id: `animation-studio`.

- **Synced:** model and image-generator choices (no API keys), and for every character its pieces, joints, pose, animations, stage placement, environment text and look. Characters merge by id: an edit on one device never loses a character added on another, and deletions are kept as dated markers.
- **Not synced:** pictures, painted pieces, uploaded backgrounds, chats and API keys (device-only, too large for the hub's 256 KB, or secret). A character that arrives without its picture says so; open its saved file on that device once to add the picture.
- `settings-hub-loader.js` is the hub's unmodified loader.

## Storage

Inside claude.ai, profiles and backgrounds live in the artifact's shared database and images in its asset store. Elsewhere they live in the browser's IndexedDB.
