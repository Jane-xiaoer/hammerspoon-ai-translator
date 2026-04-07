-- ════════════════════════════════════════
-- AI Translator for Hammerspoon
-- Auto-detects Chinese ↔ English and translates
-- ════════════════════════════════════════

local config = require("config")

-- ─────────────────────────────────────
-- Language detection
-- ─────────────────────────────────────
local function isChinese(text)
  return text:match("[\228-\233][\128-\191][\128-\191]") ~= nil
end

-- ─────────────────────────────────────
-- Build prompt based on direction
-- ─────────────────────────────────────
local function buildPrompt(text)
  if isChinese(text) then
    return "Translate the following Chinese text to natural, fluent English. Preserve the full meaning and length. Output ONLY the English translation, nothing else:\n\n" .. text
  else
    return "将以下英文翻译为自然流畅的中文。保留完整含义。只输出中文翻译，不要其他内容：\n\n" .. text
  end
end

-- ─────────────────────────────────────
-- API call: Gemini
-- ─────────────────────────────────────
local function callGemini(text, callback)
  local cfg = config.gemini
  local url = "https://generativelanguage.googleapis.com/v1beta/models/"
              .. cfg.model .. ":generateContent?key=" .. cfg.api_key

  local body = hs.json.encode({
    contents = {{ parts = {{ text = buildPrompt(text) }} }},
    generationConfig = { temperature = 0.3, maxOutputTokens = 4000 }
  })

  hs.http.asyncPost(url, body, {["Content-Type"] = "application/json"},
    function(status, responseBody)
      if status == 200 then
        local ok, data = pcall(hs.json.decode, responseBody)
        if ok and data and data.candidates and data.candidates[1] then
          local result = data.candidates[1].content.parts[1].text
          callback(true, result:match("^%s*(.-)%s*$"))
        else
          callback(false, "Parse error")
        end
      else
        callback(false, "API error " .. tostring(status))
      end
    end)
end

-- ─────────────────────────────────────
-- API call: OpenAI / Custom (compatible)
-- ─────────────────────────────────────
local function callOpenAI(text, callback)
  local cfg = config.provider == "openai" and config.openai or config.custom
  local url = config.provider == "openai"
    and "https://api.openai.com/v1/chat/completions"
    or  cfg.base_url

  local body = hs.json.encode({
    model = cfg.model,
    max_tokens = 4000,
    temperature = 0.3,
    messages = {{ role = "user", content = buildPrompt(text) }}
  })

  hs.http.asyncPost(url, body, {
    ["Content-Type"]  = "application/json",
    ["Authorization"] = "Bearer " .. cfg.api_key
  }, function(status, responseBody)
    if status == 200 then
      local ok, data = pcall(hs.json.decode, responseBody)
      if ok and data and data.choices and data.choices[1] then
        local result = data.choices[1].message.content
        callback(true, result:match("^%s*(.-)%s*$"))
      else
        callback(false, "Parse error")
      end
    else
      callback(false, "API error " .. tostring(status))
    end
  end)
end

-- ─────────────────────────────────────
-- Route to correct provider
-- ─────────────────────────────────────
local function translate(text, callback)
  if config.provider == "gemini" then
    callGemini(text, callback)
  else
    callOpenAI(text, callback)
  end
end

-- ─────────────────────────────────────
-- Hotkey: Translate (Option+Q by default)
-- ─────────────────────────────────────
local sourceApp = nil

hs.hotkey.bind(config.hotkey_translate[1], config.hotkey_translate[2], function()
  sourceApp = hs.application.frontmostApplication()

  hs.timer.doAfter(0.1, function()
    hs.eventtap.keyStroke({"cmd"}, "c")

    hs.timer.doAfter(0.2, function()
      local selectedText = hs.pasteboard.getContents()

      if not selectedText or #selectedText == 0 then
        hs.alert.show("⚠️ Select text first", 1.5)
        return
      end

      hs.alert.show("Translating...", 10)

      translate(selectedText, function(success, result)
        hs.alert.closeAll()

        if not success then
          hs.alert.show("Error: " .. result, 2)
          return
        end

        hs.pasteboard.setContents(result)
        local direction = isChinese(selectedText) and "EN" or "中文"
        hs.alert.show("✓ " .. direction .. " ready → paste", 2)

        if sourceApp then sourceApp:activate(true) end
      end)
    end)
  end)
end)

-- ─────────────────────────────────────
-- Hotkey: Paste (Option+W by default)
-- ─────────────────────────────────────
hs.hotkey.bind(config.hotkey_paste[1], config.hotkey_paste[2], function()
  hs.eventtap.keyStroke({"cmd"}, "v")
end)

hs.alert.show("AI Translator ready  " ..
  config.hotkey_translate[2]:upper() .. "=translate  " ..
  config.hotkey_paste[2]:upper() .. "=paste", 2.5)
print("AI Translator loaded. Provider: " .. config.provider)
