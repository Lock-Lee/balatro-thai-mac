-- Balatro Thai for Mac: registers Thai as an extra language and starts in it.
-- Everything is read from this folder, so the game opened without the mod is
-- untouched: it does not find a Thai file and goes back to English by itself.
do
  local DIR = 'Mods/ThaiMac/'
  local base = Game.set_language

  local function fill(dst, src)
    for k, v in pairs(src) do
      if dst[k] == nil then
        dst[k] = v
      elseif type(v) == 'table' and type(dst[k]) == 'table' and #v == 0 then
        fill(dst[k], v)
      end
    end
  end

  function Game:set_language(...)
    local want = G.SETTINGS.language
    -- On start-up use the language last chosen with the mod, Thai by default.
    if not self.LANGUAGES then
      local last = love.filesystem.getInfo(DIR .. 'lang.txt') and love.filesystem.read(DIR .. 'lang.txt')
      if not last or last == 'th_TH' then want = 'th_TH' end
    end
    local load_thai = love.filesystem.getInfo(DIR .. 'ThaiUI.ttf') and love.filesystem.load(DIR .. 'th_TH.lua')
    local thai = want == 'th_TH' and load_thai

    if want == 'th_TH' then G.SETTINGS.language = 'en-us' end
    base(self, ...)

    if load_thai and not self.LANGUAGES['th_TH'] then
      local font = {
        file = DIR .. 'ThaiUI.ttf',
        render_scale = self.TILESIZE * 10,
        TEXT_HEIGHT_SCALE = 0.9, TEXT_OFFSET = {x = 0, y = -28},
        FONTSCALE = 0.078, squish = 1, DESCSCALE = 1,
      }
      font.FONT = love.graphics.newFont(font.file, font.render_scale)
      self.LANGUAGES['th_TH'] = {
        font = font, label = 'ไทย', key = 'th_TH', beta = true, button = 'ข้อเสนอแนะ',
        warning = {'ภาษานียังอยู่ในช่วงทดสอบ', 'เปนมอดทีแฟนเกมทำ', 'คลิกอีกครังเพือยืนยัน'},
      }
    end

    if thai then
      local english, text = self.localization, load_thai()
      fill(text, english)   -- anything not translated stays in English
      -- Card names stay in English so they match guides and other players.
      for _, set in ipairs({'Joker', 'Tarot', 'Spectral', 'Voucher', 'Blind'}) do
        for key, card in pairs(text.descriptions[set] or {}) do
          local original = (english.descriptions[set] or {})[key]
          if original and original.name and key ~= 'bl_small' and key ~= 'bl_big' then
            card.name = original.name
          end
        end
      end
      G.SETTINGS.language = 'th_TH'
      self.LANG = self.LANGUAGES['th_TH']
      self.localization = text
      init_localization()
    end
    love.filesystem.write(DIR .. 'lang.txt', G.SETTINGS.language)
  end
end
