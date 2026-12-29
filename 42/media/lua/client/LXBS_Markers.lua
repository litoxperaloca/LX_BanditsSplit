--[[
    LX_BanditsSplit - marcadores de incursion por jugador.

    Bandits crea uno solo, para el jugador 1, en el centro de la ventana: con la pantalla dividida quedaba
    sobre la linea del medio, y el jugador 2 no se enteraba. Aca cada uno tiene el suyo, en su mitad, con su
    distancia y su direccion. El dibujo y las reglas son los de Bandits.
]]

require "LXBS_Core"

local function split() return (getNumActivePlayers and getNumActivePlayers() or 1) > 1 end

-- Donde va: donde lo dejo ese jugador si lo movio y sigue en su mitad; si no, arriba y centrado.
function LXBS.MarkerPlace(player, x, y, size)
    local n = player:getPlayerNum()
    local left, top, w, h = getPlayerScreenLeft(n), getPlayerScreenTop(n), getPlayerScreenWidth(n), getPlayerScreenHeight(n)
    local inside = x ~= nil and y ~= nil and x >= left and x + size <= left + w and y >= top and y + size <= top + h
    if inside then return x, y end
    return left + w / 2 - size / 2, top + size / 2
end

-- Envuelve BanditEventMarkerHandler.set: una vez por jugador vivo. El del jugador 1 conserva el nombre
-- original, por si otro mod lo busca para sacarlo.
function LXBS.MarkForEach(set)
    return function(eventID, ...)
        if not split() then return set(eventID, ...) end
        for n = 0, 3 do
            local player = getSpecificPlayer(n)
            if player and player:isAlive() then
                LXBS.markerPlayer = player
                local ok, err = pcall(set, n == 0 and eventID or tostring(eventID) .. "#" .. n, ...)
                LXBS.markerPlayer = nil
                if not ok then LXBS.log("marcador del jugador " .. (n + 1) .. ": " .. tostring(err)) end
            end
        end
    end
end

local function each(fn)
    for id, marker in pairs(BanditEventMarkerHandler and BanditEventMarkerHandler.markers or {}) do fn(id, marker) end
end

-- Al entrar otro jugador cambia el tamano de las mitades: los que estaban se acomodan a la suya.
local function rearrange()
    each(function(_, marker)
        if not marker.player then return end
        local x, y = LXBS.MarkerPlace(marker.player, marker.x, marker.y, BanditEventMarker.iconSize)
        marker:setX(x)
        marker:setY(y)
    end)
end

Events.OnCreatePlayer.Add(function() if split() then rearrange() end end)
Events.OnResolutionChange.Add(rearrange)

-- Los de un personaje muerto no le sirven a nadie.
Events.OnPlayerDeath.Add(function(dead)
    each(function(id, marker)
        if marker.player == dead then
            marker:setDuration(0)
            BanditEventMarkerHandler.markers[id] = nil
        end
    end)
end)
