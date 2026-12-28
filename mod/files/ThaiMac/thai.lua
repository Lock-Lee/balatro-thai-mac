-- Balatro Thai for Mac: registers Thai as an extra language.
do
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
    local ret = base(self, ...)

    if self.LANGUAGES and not self.LANGUAGES['th_TH'] then
      local font = {
        file = 'resources/fonts/ThaiUI.ttf',
        render_scale = self.TILESIZE * 10,
        TEXT_HEIGHT_SCALE = 0.9, TEXT_OFFSET = {x = 0, y = -28},
        FONTSCALE = 0.078, squish = 1, DESCSCALE = 1,
      }
      if love.filesystem.getInfo(font.file) and love.filesystem.getInfo('localization/th_TH.lua') then
        font.FONT = love.graphics.newFont(font.file, font.render_scale)
        self.LANGUAGES['th_TH'] = {
          font = font, label = 'ไทย', key = 'th_TH', beta = true, button = 'ข้อเสนอแนะ',
          warning = {'ภาษานียังอยู่ในช่วงทดสอบ', 'เปนมอดทีแฟนเกมทำ', 'คลิกอีกครังเพือยืนยัน'},
        }
      end
    end

    if G.SETTINGS.language == 'th_TH' and self.LANGUAGES and self.LANGUAGES['th_TH'] then
      G.LANG = self.LANGUAGES['th_TH']
      -- Anything the Thai file lacks falls back to the game's own English text.
      local en = love.filesystem.load('localization/en-us.lua')
      if en and self.localization then
        local src = en()
        fill(self.localization, src)
        -- Card names stay in English so they match guides and other players.
        for _, set in ipairs({'Joker', 'Tarot', 'Spectral', 'Voucher', 'Blind'}) do
          for key, card in pairs(self.localization.descriptions[set] or {}) do
            local original = (src.descriptions[set] or {})[key]
            if original and original.name and key ~= 'bl_small' and key ~= 'bl_big' then
              card.name = original.name
            end
          end
        end
        init_localization()
      end
    end
    return ret
  end
end
