--[[
    LX_BanditsSplit - zombis en descanso.

    Bandits revisa cada zombi en cada cuadro (unas 31 llamadas al juego por zombi), aunque no haya un solo bandido.
    Un zombi comun sin bandidos cerca se revisa uno de cada REST cuadros. Apenas hay un bandido a menos de unas 40
    casillas vuelve a revisarse siempre, igual que:
    - los bandidos, y un zombi que esta por convertirse en uno;
    - los zombis nuevos, los que se arrastran y los que se estan muriendo.
    En una partida online no hace nada.
]]

require "LXBS_Core"

local REST = 5          -- cuadros. Impar: el juego puede actualizar a los zombis lejanos uno de cada 2, 4 u 8
local CELL, AROUND = 20, 2 -- casillas por lado de cada celda, y cuantas celdas alrededor de un bandido cuentan como cerca
local ROW = 100000

LXBS.opt = LXBS.opt or { investigate = true, minRadius = 12 }
if LXBS.opt.rest == nil then LXBS.opt.rest = true end

local floor = math.floor
local clusterOf = GetBanditClusterData -- los que esperan convertirse en bandido
local alone = false     -- partida sin red: se sabe al empezar
local frame = 0
local near, nearAt = nil, -REST -- celdas con un bandido cerca; nil: no hay ninguno
local asked, askedAt, answer    -- los dos archivos de Bandits preguntan por el mismo zombi, uno detras del otro

local function cellOf(v) return floor(v / CELL) end

local function lookForBandits()
    near, nearAt = nil, frame
    local seen = {}
    for _, light in pairs(BanditZombie.CacheLightB) do
        local cx, cy = cellOf(light.x), cellOf(light.y)
        local key = cx * ROW + cy
        if not seen[key] then
            seen[key] = true
            near = near or {}
            for x = cx - AROUND, cx + AROUND do
                for y = cy - AROUND, cy + AROUND do near[x * ROW + y] = true end
            end
        end
    end
end

local function rests(zombie)
    local id = BanditUtils.GetZombieID(zombie)
    local light = BanditZombie.CacheLightZ[id] -- solo zombis que Bandits ya reviso y dio por comunes
    if not light then return false end
    if frame - nearAt >= REST then lookForBandits() end
    if near and near[cellOf(light.x) * ROW + cellOf(light.y)] then return false end
    local last = light.lxSeen
    if not last or last == frame or frame - last >= REST then -- == frame: dos zombis con el mismo ID
        light.lxSeen = frame
        return false
    end
    local waiting = clusterOf(id)
    if waiting and waiting[id] then return false end
    return not zombie:isCrawling() and zombie:getHealth() > 0
end

-- true si este cuadro el zombi puede saltearse.
function LXBS.Rests(zombie)
    if not alone or not LXBS.opt.rest then return false end
    if asked ~= zombie or askedAt ~= frame then
        asked, askedAt, answer = zombie, frame, rests(zombie)
    end
    return answer
end

-- Envuelve lo que Bandits engancha a OnZombieUpdate. Quien llame a la funcion directamente no pasa por aca.
function LXBS.Resting(fn)
    return function(zombie)
        if not LXBS.Rests(zombie) then return fn(zombie) end
    end
end

Events.OnTick.Add(function() frame = frame + 1 end)
Events.OnGameStart.Add(function() alone = LXBS.IsSP() and not isClient() end)
