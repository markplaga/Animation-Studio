# Getting your keys

Animation Studio runs in your browser. To use it outside claude.ai (for example at https://animation-studio-1mnv.netlify.app) it needs two keys, which you paste into **Model settings**:

| Key | What it's for | Where to get it |
|---|---|---|
| **Anthropic API key** | Claude looks at your image, finds the joints, writes backgrounds and directs the animation | https://platform.claude.com/settings/keys |
| **Hugging Face token** | Spicy paints characters and backgrounds | https://huggingface.co/settings/tokens |

Both are saved only in your browser (localStorage) and are sent only to the service they belong to. They are never sent to the website or stored anywhere else. Using a different browser or device means pasting them again.

## Anthropic API key (about 3 minutes)

1. **Open the Claude Console:** https://platform.claude.com. Sign in, or create an account. The Console is a separate account from a claude.ai chat subscription; API use is billed there, not to a claude.ai plan.
2. **Add credit.** In the Console, go to **Settings → Billing** and buy credits. A small amount, such as $5, lasts a long time with this app: rigging one image or writing one animation costs a few cents at most.
   - If you have a claude.ai **Max** or **Team** plan, it may include monthly API credits. Claim them on claude.ai under **Settings → Billing** (Team: an owner, under Organization settings → Billing) by linking the plan to your Console organization. Free, Pro and Enterprise plans don't include them. Details: https://platform.claude.com/docs/en/about-claude/api-credits-for-subscribers
3. **Create the key.** Go to **Settings → API keys** (https://platform.claude.com/settings/keys), press **Create key**, and name it "Animation Studio".
4. **Copy it.** The key starts with `sk-ant-` and is shown only once. If you lose it, delete it and create a new one.
5. **Paste it into the app.** In Animation Studio, open **Model settings**, choose **Provider → Anthropic API (own key)**, paste the key into **API key**, and press **Done**. The badge at the top right should show the model name.

**Keep it safe:**
- Anyone with your key can spend your credit, so don't share it or paste it into a chat.
- Set a monthly spend limit in the Console under **Settings → Limits**.
- If a key may have leaked, delete it on the API keys page and create a new one.

**If it doesn't work:**

| Message | Fix |
|---|---|
| "Your credit balance is too low" | Add credit under Settings → Billing, in the same Console organization as the key. |
| "invalid x-api-key" | The key was copied incompletely or deleted; create a new one. |
| Nothing happens inside claude.ai | claude.ai blocks other hosts. Use "Claude in this artifact" there, or use the Netlify site. |

## Hugging Face token (about 2 minutes)

1. Sign in, or create a free account, at https://huggingface.co.
2. Open **Settings → Access Tokens** (https://huggingface.co/settings/tokens) and press **Create new token**.
3. Choose the **Read** type, name it "Animation Studio", and create it.
4. Copy the token (it starts with `hf_`).
5. In Animation Studio, open **Model settings**. Under **Image generator**, choose **Hugging Face directly** (or leave Automatic), paste the token, and press **Test with a small image**. It should say "Works".

Spicy runs on Hugging Face ZeroGPU, so each image uses your account's free GPU time, which refills over the day. Hugging Face PRO gives much more. A GitHub login or token does not work for Spicy.

## Other model providers (optional)

Instead of Anthropic, choose **OpenAI-compatible** in Model settings:
- **OpenAI:** key from https://platform.openai.com/api-keys; base URL `https://api.openai.com/v1`.
- **OpenRouter:** key from https://openrouter.ai/keys; base URL `https://openrouter.ai/api/v1`.
- **Ollama / LM Studio** on your own computer: no key; use their local base URL.

Image analysis needs a model that accepts images.
