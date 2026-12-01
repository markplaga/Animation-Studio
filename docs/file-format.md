# Saved file format (`.animstudio.json`)

**Profile tab → Save to file** writes one JSON document with everything for the open character. **Back up all profiles** writes the same format with every profile on the device. **Open saved file** (header or Profile tab), or dropping the file on the stage, restores it.

```jsonc
{
  "format": "animation-studio",       // always this string
  "version": 1,
  "app": "Animation Studio",
  "savedAt": "2026-12-01T02:32:50.000Z",
  "profiles": [ /* one or more profile objects, below */ ],
  "backgrounds": [ /* backgrounds the profiles use */ ],
  "settings": {
    "llm":    { "provider": "anthropic", "tier": "default", "anModel": "claude-sonnet-5-5", "oaBase": "...", "oaModel": "...",
                "anKey": "sk-ant-…", "oaKey": "…" },          // keys only if "Include my API keys" was ticked
    "images": { "mode": "auto", "space": "MarkTheArtist/Spicy-krea2", "token": "hf_…" }   // token likewise
  },
  "assets": { "a1": "data:image/png;base64,…", "a2": "data:image/jpeg;base64,…" }
}
```

Every image is embedded in `assets` as a data URL. Anything inside `profiles` or `backgrounds` that points at an image says `"embedded:<key>"`.

## Profile object

| Field | Contents |
|---|---|
| `id`, `name`, `createdAt`, `updatedAt` | identity; opening a file with an existing `id` updates that profile |
| `image` | `{ ref: "embedded:a1", w, h }`: the character picture (working size, at most 1024 px) |
| `bgRemoval` | `{ on, tol }`: background cut-out settings |
| `character` | `{ name, description, facing, style }` |
| `rig.parts[]` | `{ id, name, parent, z, polygon: [x,y,x,y,…], pivot: [x,y], min, max, notes }` in image pixels; created characters also have `box`, `prompt`, `texRef: "embedded:…"` |
| `kit`, `kitStyle`, `kitKey`, `look` | set for characters made with Create character → parts kit |
| `pose` | `{ partId: degrees }` |
| `placement` | `{ x, y, h, rot, flip }` on the stage |
| `aspect` | `16:9`, `iphone`, `ipad`, `ipad-p` or `1:1` |
| `backgroundId`, `blend` | chosen background; blend-into-scene on or off |
| `environment` | `{ title, description, prompt }` |
| `animations[]` | `{ id, title, duration, loop, keyframes: [{ t, ease, pose: {…}, root: { x, y, rot, scale, flip } }] }` |
| `chat[]` | the Director conversation |

## Background object

`{ id, name, aspect, w, h, ref: "embedded:a2", prompt, profileId, createdAt }`. `fromBuiltin: true` marks one of the built-in example backgrounds (the cabin and the forest).

## Notes

- A typical character file is 1–3 MB, mostly the embedded pictures.
- API keys are left out unless you tick **Include my API keys**. Anyone who has a file with keys can use them.
- The same profiles are also saved automatically in the browser (IndexedDB) on that device; the file is the portable copy and backup.
