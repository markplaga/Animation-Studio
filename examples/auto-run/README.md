# Fully automatic run (OpenAI, no human edits)

Made in the app by typing one sentence into **Create character**, *"a brown bear in a red knitted scarf"* (One picture, then auto-rig), then asking the Director: *"do a fun little dance on the beat: sway your hips, raise one paw then the other, then both paws high."* Nothing was edited by hand.

| Step | Who | Time |
|---|---|---|
| Design (plan, prompts, environment) | gpt-5.5 | ~75 s |
| Paint the bear (transparent) | gpt-image-2.6-flare | |
| Rig: 8 pieces incl. both ears | gpt-5.5 (vision) | |
| Self-check with test poses: fixed 4 pieces (scarf scraps on the arms, underarm fur left behind, toe wisps) | gpt-5.5 (vision) + app | ~140 s total for rig + check |
| Backgrounds: 16:9, iPhone, iPad | gpt-image-2.6-flare | ~20 s |
| Choreography "Paw-Paw-Both-Paws Beat Dance" | gpt-5.5 | ~15 s |

`auto-dance.mp4` is the result; `auto-bear.animstudio.json` opens in the app with **Open saved file**.
