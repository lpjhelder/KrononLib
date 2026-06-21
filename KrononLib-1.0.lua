-- KrononLib-1.0 — biblioteca compartilhada do ecossistema Kronon.
-- Módulos: i18n (NewLocale) + EventBus (NewEventBus).
-- Embedded via LibStub. NÃO é um addon standalone — é embutida por KrononBags, KrononMarket e afins.

local MAJOR, MINOR = "KrononLib-1.0", 1
assert(LibStub, MAJOR .. " requires LibStub")

local K = LibStub:NewLibrary(MAJOR, MINOR)
if not K then return end -- já há uma cópia igual ou mais nova carregada por outro addon

-- ============================================================
-- i18n / Locale
-- ------------------------------------------------------------
-- NewLocale(base, overlays):
--   base     = tabela de strings em inglês (padrão).
--   overlays = { ptBR = <tabela PT>, esES = <tabela ES>, ... } (opcional).
-- Aplica a base e, por cima, o overlay do locale atual do cliente.
-- esMX cai em esES. Chave inexistente resolve pra ela mesma (fallback seguro).
function K:NewLocale(base, overlays)
  local L = {}
  if base then
    for key, val in pairs(base) do L[key] = val end
  end
  local loc = GetLocale()
  if loc == "esMX" then loc = "esES" end
  local ov = overlays and overlays[loc]
  if ov then
    for key, val in pairs(ov) do L[key] = val end
  end
  return setmetatable(L, { __index = function(_, key) return key end })
end

-- ============================================================
-- EventBus (pub/sub)
-- ------------------------------------------------------------
-- NewEventBus(): barramento simples com :Register(fn) e :Fire(...).
-- Cada callback roda em pcall (um erro num assinante não derruba os outros).
function K.NewEventBus()
  local bus = { _callbacks = {} }
  function bus:Register(fn)
    if type(fn) == "function" then
      self._callbacks[#self._callbacks + 1] = fn
      return true
    end
    return false
  end
  function bus:Fire(...)
    local cbs = self._callbacks
    for i = 1, #cbs do
      pcall(cbs[i], ...)
    end
  end
  return bus
end

-- Versão legível (pra debug/about dos addons consumidores).
K.version = MINOR
