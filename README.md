# KrononLib

Biblioteca compartilhada do ecossistema de addons **Kronon** (World of Warcraft retail). Embutida via [LibStub](https://www.curseforge.com/wow/addons/libstub) — **não é um addon standalone**; é incluída dentro de KrononBags, KrononMarket e afins.

## Módulos

### i18n — `K:NewLocale(base, overlays)`
Idioma automático por `GetLocale()`. As tabelas de strings ficam em cada addon; a lib só faz o merge.

```lua
local K = LibStub("KrononLib-1.0")
local L = K:NewLocale(EN, { ptBR = PT, esES = ES })
-- L["chave"] -> tradução do locale atual; chave inexistente -> a própria chave (fallback).
-- esMX cai em esES.
```

### EventBus — `K.NewEventBus()`
Barramento pub/sub simples para comunicação entre addons.

```lua
local K = LibStub("KrononLib-1.0")
local bus = K.NewEventBus()
bus:Register(function() print("algo aconteceu") end)
bus:Fire()  -- chama todos os assinantes (cada um em pcall)
```

## Como embutir (externals via BigWigs packager)

No `.pkgmeta` do addon consumidor:

```yaml
externals:
  Libs/LibStub: https://github.com/lua-wow/LibStub
  Libs/KrononLib-1.0:
    url: https://github.com/lpjhelder/KrononLib
    tag: v0.1.0
```

E na ordem da `.toc`:

```
Libs\LibStub\LibStub.lua
Libs\KrononLib-1.0\KrononLib-1.0.lua
SeuAddon.lua
```

Parte do ecossistema Kronon.
