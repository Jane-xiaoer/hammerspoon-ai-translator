# AI Translator for Hammerspoon

A macOS input helper that translates selected text using AI — Chinese ↔ English, auto-detected.

No switching apps. No copy-pasting to a translation window. Just select, hotkey, paste.

## How it works

```
Select text → Option+Q → (AI translates) → Option+W → pasted
```

- Chinese selected → outputs English
- English selected → outputs Chinese
- Works in any app: WeChat, browser, notes, email

## Install

**Requirements:** macOS, [Homebrew](https://brew.sh)

```bash
git clone https://github.com/Jane-xiaoer/hammerspoon-ai-translator
cd hammerspoon-ai-translator
bash install.sh
```

Then edit `~/.hammerspoon/ai-translator/config.lua` and fill in your API key.

## Configuration

Open `config.lua` and set your provider and key:

```lua
-- Choose provider: "gemini" | "openai" | "custom"
config.provider = "gemini"

config.gemini = {
  api_key = "YOUR_GEMINI_API_KEY",  -- https://aistudio.google.com/app/apikey
  model   = "gemini-2.5-flash",
}
```

### Supported providers

| Provider | Where to get key | Recommended model |
|----------|-----------------|-------------------|
| **Gemini** (Google) | [aistudio.google.com](https://aistudio.google.com/app/apikey) | `gemini-2.5-flash` |
| **OpenAI** | [platform.openai.com](https://platform.openai.com/api-keys) | `gpt-4o-mini` |
| **Custom** | Any OpenAI-compatible endpoint | your model |

### Change hotkeys

```lua
config.hotkey_translate = {{"alt"}, "q"}  -- change to whatever you like
config.hotkey_paste     = {{"alt"}, "w"}
```

## First-time setup

1. Run `install.sh`
2. Fill in API key in `config.lua`
3. Open Hammerspoon → click **Reload Config**
4. macOS will ask for **Accessibility permission** — allow it (required for hotkeys to work in all apps)

## License

MIT
