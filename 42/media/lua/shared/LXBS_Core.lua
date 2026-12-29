--[[
    LX_BanditsSplit - nucleo (global LXBS).

    Los archivos de este mod que viven en la MISMA ruta que uno de Bandits leen el ORIGINAL instalado,
    le aplican reemplazos literales verificados y lo ejecutan en memoria (LXBS_Patch). Nada del autor se
    redistribuye ni se pisa en disco. Aca estan las ayudas de pantalla dividida que usan esos parches.
]]

LXBS = LXBS or {}

require("LXBS_Patch").install(LXBS, require("LXBS_Target"), "LoadPatched")

-- =====================================================================
-- Helpers de jugadores locales
-- =====================================================================

function LXBS.IsSP()
    local w = getWorld and getWorld()
    if not w then return true end
    return w:getGameMode() ~= "Multiplayer"
end

-- Jugadores y posiciones, una vez por cuadro. Bandits pregunta por el jugador mas cercano por cada bandido
-- y cada zombi en cada cuadro: con esto son cuentas de Lua y no llamadas al juego.
local MAX = 3
local here = { n = 0, player = {}, x = {}, y = {}, z = {}, alive = {} }
local fresh = false

function LXBS.newFrame() fresh = false end
Events.OnTick.Add(LXBS.newFrame)

local function look()
    if fresh then return here end
    local n = 0
    for i = 0, MAX do
        local p = getSpecificPlayer(i)
        if p then
            n = n + 1
            here.player[n], here.alive[n] = p, p:isAlive() == true
            here.x[n], here.y[n], here.z[n] = p:getX(), p:getY(), p:getZ()
        end
    end
    for i = n + 1, here.n do here.player[i] = nil end
    here.n = n
    fresh = true
    return here
end

-- Itera los jugadores locales existentes (slots 0..3 pueden tener huecos).
function LXBS.ForEachLocalPlayer(fn)
    for i = 0, 3 do
        local p = getSpecificPlayer(i)
        if p then
            if fn(p, i) == false then return end
        end
    end
end

function LXBS.FirstLocalPlayer()
    local alive, any = nil, nil
    LXBS.ForEachLocalPlayer(function(p)
        if not any then any = p end
        if not alive and p:isAlive() then alive = p end
    end)
    return alive or any
end

-- Jugador para enviar comandos cliente->servidor. En SP el servidor ignora a quien se
-- usa como "remitente" en estos comandos, pero si es nil el comando se pierde: por eso,
-- si el slot 0 esta vacio (jugador 1 muerto/fuera), usamos otro jugador local.
function LXBS.SenderPlayer()
    return getSpecificPlayer(0) or LXBS.FirstLocalPlayer()
end

function LXBS.NearestLocalPlayer(obj)
    if not obj then return getSpecificPlayer(0) end
    local h = look()
    if h.n == 1 then return h.player[1] end
    local ox, oy = obj:getX(), obj:getY()
    local best, bestD = nil, math.huge
    for i = 1, h.n do
        if h.alive[i] then
            local dx, dy = h.x[i] - ox, h.y[i] - oy
            local d = dx * dx + dy * dy
            if d < bestD then best, bestD = h.player[i], d end
        end
    end
    return best or getSpecificPlayer(0)
end

function LXBS.RandomLocalPlayer()
    local list = {}
    LXBS.ForEachLocalPlayer(function(p) if p:isAlive() then list[#list + 1] = p end end)
    if #list == 0 then return getSpecificPlayer(0) end
    return list[ZombRand(#list) + 1]
end

-- ID estable de un jugador LOCAL en SP: 1..4 (jugador 1 conserva el 1 -> partidas viejas OK).
-- El original devolvia 1 para todos: el jugador 2 era indistinguible del 1.
function LXBS.LocalPlayerId(character)
    local ok, n = pcall(character.getPlayerNum, character)
    if ok and type(n) == "number" and n >= 0 and n <= 3 then return n + 1 end
    return 1
end

-- Indice de luz a usar para "que tan visible es" un personaje: la luz se calcula POR
-- jugador (incluye su cono de vision). El original usaba siempre la del jugador 1.
function LXBS.LightIndexFor(character)
    if character and instanceof(character, "IsoPlayer") then
        local ok, isLocal = pcall(character.isLocalPlayer, character)
        if ok and isLocal then
            local n = character:getPlayerNum()
            if n and n >= 0 and n <= 3 then return n end
        end
    end
    local p = LXBS.NearestLocalPlayer(character)
    if p then
        local n = p:getPlayerNum()
        if n and n >= 0 and n <= 3 then return n end
    end
    return 0
end

function LXBS.AnyLocalPlayerNear(x, y, z, distSq, maxDz)
    local h = look()
    for i = 1, h.n do
        local dx, dy = h.x[i] - x, h.y[i] - y
        if dx * dx + dy * dy < distSq and math.abs(h.z[i] - z) < maxDz and h.alive[i] then return true end
    end
    return false
end

-- El empujon solo afecta al jugador que realmente esta al lado del bandido.
function LXBS.InShoveRange(bandit, player)
    if not bandit or not player then return false end
    if math.abs(player:getZ() - bandit:getZ()) >= 0.5 then return false end
    local dx, dy = player:getX() - bandit:getX(), player:getY() - bandit:getY()
    return (dx * dx + dy * dy) < 2.25 -- 1.5 tiles
end

-- Companero: sigue a quien lo recluto (si vive); si no, al jugador local mas cercano.
function LXBS.MasterPlayer(bandit)
    local id = Bandit and Bandit.GetMaster and Bandit.GetMaster(bandit)
    if type(id) == "number" and BanditPlayer and BanditPlayer.GetPlayerById then
        local p = BanditPlayer.GetPlayerById(id)
        if p and p:isAlive() then return p end
    end
    return LXBS.NearestLocalPlayer(bandit)
end

-- El teclado es de quien no tiene mando. Si todos juegan con mando, sigue siendo del jugador 1.
function LXBS.KeyboardPlayer()
    for i = 0, MAX do
        local p = getSpecificPlayer(i)
        if p and p:getJoypadBind() == -1 then return p end
    end
    return LXBS.SenderPlayer()
end

-- El volumen de las voces baja al alejar la camara. Hay una sola salida de audio: manda quien la tiene mas cerca.
function LXBS.ClosestCamera()
    local best, bestZoom = nil, math.huge
    LXBS.ForEachLocalPlayer(function(p, i)
        local zoom = getCore():getZoom(i)
        if p:isAlive() and zoom < bestZoom then best, bestZoom = p, zoom end
    end)
    return best or getSpecificPlayer(0)
end
