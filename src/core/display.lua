-- =============================================================================
--  Resolucao da tela
--  A interface e sempre desenhada em 640x480 (canvas logico) e ampliada para a
--  tela. Aqui fica a resolucao de saida: reconhecida sozinha no primeiro acesso
--  ou escolhida pelo usuario (Configuracoes > Aparencia > Resolucao da tela).
--  Preferencias:
--    resolution      = "auto" ou "LxA" (so e gravada depois que o usuario
--                      confirma que a imagem ficou certa)
--    resolution_try  = resolucao em teste; se o app fechar no meio do teste,
--                      na proxima abertura ela e descartada
-- =============================================================================
local Prefs = require("core.prefs")
local U = require("lib.util")
local T = require("ui.theme")

local D = { detected = nil }

-- resolucoes comuns de portateis (ordem crescente)
D.LIST = {
  { 480, 320 }, { 640, 480 }, { 720, 480 }, { 720, 720 }, { 854, 480 },
  { 960, 544 }, { 960, 640 }, { 1024, 600 }, { 1024, 768 }, { 1280, 720 },
  { 1280, 800 }, { 1920, 1080 },
}

local function valid(w, h)
  return type(w) == "number" and type(h) == "number" and w >= 240 and h >= 160 and w <= 7680 and h <= 4320
end

function D.key(w, h) return w and (w .. "x" .. h) or "auto" end

function D.parse(s)
  local w, h = tostring(s or ""):match("^(%d+)x(%d+)$")
  w, h = tonumber(w), tonumber(h)
  if valid(w, h) then return w, h end
end

--- reconhece as dimensoes da tela (sistema de video e, se falhar, o framebuffer)
function D.detect()
  D.detected = nil
  if os.getenv("PORTHUB_RES_UNKNOWN") then return nil end   -- testes
  local ok, w, h = pcall(love.window.getDesktopDimensions)
  if ok and valid(w, h) then
    D.detected = { w = w, h = h, src = "SDL" }
    return D.detected
  end
  local s = U.read_file("/sys/class/graphics/fb0/virtual_size")
  w, h = tostring(s or ""):match("(%d+)%s*,%s*(%d+)")
  w, h = tonumber(w), tonumber(h)
  if valid(w, h) then
    -- o framebuffer as vezes guarda o dobro da altura (buffer duplo)
    if h >= w * 2 and valid(w, h / 2) then h = math.floor(h / 2) end
    D.detected = { w = w, h = h, src = "fb0" }
  end
  return D.detected
end

function D.current()
  local w, h = love.graphics.getDimensions()
  return w, h
end

--- refaz o canvas logico 640x480 conforme o tamanho atual da tela
function D.refresh_canvas()
  local w, h = love.graphics.getDimensions()
  if w ~= T.W or h ~= T.H then
    if not App.canvas then
      App.canvas = love.graphics.newCanvas(T.W, T.H)
      App.canvas:setFilter("linear", "linear")
    end
  else
    App.canvas = nil
  end
end

--- aplica uma resolucao (w = nil: automatica). Devolve true se a tela ficou
--- exatamente no tamanho pedido.
function D.apply(w, h)
  local windowed = os.getenv("PORTHUB_WINDOWED") ~= nil
  local ok, res
  if not w then
    if windowed then
      ok, res = pcall(love.window.setMode, 640, 480, { fullscreen = false, vsync = 1 })
    else
      ok, res = pcall(love.window.setMode, 0, 0, { fullscreen = true, fullscreentype = "desktop", vsync = 1 })
    end
  else
    ok, res = pcall(love.window.setMode, w, h,
      { fullscreen = not windowed, fullscreentype = "exclusive", vsync = 1 })
  end
  pcall(love.mouse.setVisible, false)
  D.refresh_canvas()
  if not ok or res == false then
    U.log("Resolução: falha ao aplicar", D.key(w, h), tostring(res))
    return false
  end
  if w then
    local cw, ch = love.graphics.getDimensions()
    if cw ~= w or ch ~= h then
      U.log("Resolução: pedida", D.key(w, h), "obtida", D.key(cw, ch))
      return false
    end
  end
  U.log("Resolução aplicada:", D.key(w, h), D.key(love.graphics.getDimensions()))
  return true
end

--- aplica uma preferencia ("auto" ou "LxA")
function D.apply_key(k)
  local w, h = D.parse(k)
  return D.apply(w, h)
end

function D.saved() return Prefs.get("resolution") end

--- na abertura do app: reconhece a tela e aplica a resolucao salva
function D.boot()
  D.detect()
  if Prefs.get("resolution_try") then
    -- o app fechou no meio de um teste: a resolucao testada nao vale
    U.log("Resolução: teste interrompido descartado", Prefs.get("resolution_try"))
    Prefs.set("resolution_try", nil)
  end
  local saved = D.saved()
  local w, h = D.parse(saved)
  if w then
    local cw, ch = love.graphics.getDimensions()
    if cw ~= w or ch ~= h then
      if not D.apply(w, h) then
        U.log("Resolução salva incompatível, voltando para a automática:", saved)
        Prefs.set("resolution", "auto")
        D.apply(nil)
      end
    end
  end
  D.refresh_canvas()
end

--- a tela nao foi reconhecida e o usuario ainda nao escolheu uma resolucao
function D.needs_choice()
  return D.detected == nil and D.saved() == nil
end

return D
