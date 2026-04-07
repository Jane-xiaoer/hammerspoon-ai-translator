-- ════════════════════════════════════════
-- AI Translator Config
-- Fill in your own API key and model here
-- ════════════════════════════════════════

local config = {}

-- ─────────────────────────────────────
-- Choose your AI provider
-- Options: "gemini" | "openai" | "custom"
-- ─────────────────────────────────────
config.provider = "gemini"

-- ─────────────────────────────────────
-- Gemini (Google AI Studio)
-- Get your key at: https://aistudio.google.com/app/apikey
-- Available models: gemini-2.5-flash, gemini-2.0-flash, gemini-1.5-pro
-- ─────────────────────────────────────
config.gemini = {
  api_key = "YOUR_GEMINI_API_KEY",
  model   = "gemini-2.5-flash",
}

-- ─────────────────────────────────────
-- OpenAI (ChatGPT)
-- Get your key at: https://platform.openai.com/api-keys
-- Available models: gpt-4o, gpt-4o-mini, gpt-3.5-turbo
-- ─────────────────────────────────────
config.openai = {
  api_key = "YOUR_OPENAI_API_KEY",
  model   = "gpt-4o-mini",
}

-- ─────────────────────────────────────
-- Custom (any OpenAI-compatible endpoint)
-- e.g. local Ollama, DeepSeek, Groq, etc.
-- ─────────────────────────────────────
config.custom = {
  api_key  = "YOUR_API_KEY",
  model    = "your-model-name",
  base_url = "https://your-endpoint/v1/chat/completions",
}

-- ─────────────────────────────────────
-- Hotkeys
-- ─────────────────────────────────────
config.hotkey_translate = {{"alt"}, "q"}  -- Translate selected text
config.hotkey_paste     = {{"alt"}, "w"}  -- Paste result

return config
