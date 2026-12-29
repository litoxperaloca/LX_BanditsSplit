-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/client/BanditPlayer.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/client/BanditPlayer.lua", {
    {
        id = "buscar_jugador_por_id_sp",
        count = 1,
        find = [=[
BanditPlayer.GetPlayerById = function(id)
    local playerList = BanditPlayer.GetPlayers()]=],
        repl = [=[
BanditPlayer.GetPlayerById = function(id)
    if LXBS.IsSP() and type(id) == "number" and id >= 1 and id <= 4 then
        local lxp = getSpecificPlayer(id - 1)
        if lxp then return lxp end
    end
    local playerList = BanditPlayer.GetPlayers()]=],
    },
    {
        id = "companero_sigue_a_su_jugador",
        count = 1,
        find = [=[
        master = getSpecificPlayer(0)]=],
        repl = [=[
        master = LXBS.MasterPlayer(bandit)]=],
    },
    {
        id = "edificios_visitados_por_todos",
        group = "edificios",
        count = 1,
        find = [=[
local UpdateVisitedBuildings = function()
    if isServer() then return end
    local player = getSpecificPlayer(0)
    if not player then return end
]=],
        repl = [=[
local lxVisited = function(player)
]=],
    },
    {
        id = "edificios_visitados_por_todos_2",
        group = "edificios",
        count = 1,
        find = [=[
Events.EveryTenMinutes.Add(UpdateVisitedBuildings)
]=],
        repl = [=[
Events.EveryTenMinutes.Add(function() if not isServer() then LXBS.ForEachLocalPlayer(lxVisited) end end)
]=],
    },
    {
        id = "estado_online_todos_los_jugadores",
        count = 1,
        find = [=[
    local player = getSpecificPlayer(0)
    if player then
        local playerData = {}
        playerData.id = BanditUtils.GetCharacterID(player)
        playerData.name = player:getDisplayName()
        playerData.isGhost = player:isGhostMode()
        sendClientCommand(player, 'Players', 'PlayerUpdate', playerData)
    end]=],
        repl = [=[
    LXBS.ForEachLocalPlayer(function(player)
        local playerData = {}
        playerData.id = BanditUtils.GetCharacterID(player)
        playerData.name = player:getDisplayName()
        playerData.isGhost = player:isGhostMode()
        sendClientCommand(player, 'Players', 'PlayerUpdate', playerData)
    end)]=],
    },
})
