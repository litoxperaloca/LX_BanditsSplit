-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/shared/BanditUtils.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/shared/BanditUtils.lua", {
    {
        id = "id_por_jugador_local",
        count = 1,
        find = [=[
            id = 1 -- fixme! getPlayerNum(player)
]=],
        repl = [=[
            id = LXBS.LocalPlayerId(character)
]=],
    },
    {
        id = "objetivo_solo_vivos",
        count = 1,
        find = [=[
        if player and not BanditPlayer.IsGhost(player) then
            local px, py, pz = player:getX(), player:getY(), player:getZ()
            local dx = cx - px]=],
        repl = [=[
        if player and player:isAlive() and not BanditPlayer.IsGhost(player) then
            local px, py, pz = player:getX(), player:getY(), player:getZ()
            local dx = cx - px]=],
    },
    {
        id = "sync_salud_id_victima",
        count = 1,
        find = [=[
                local id = BanditUtils.GetCharacterID(bandit)
                local args = {id=id, h=h}]=],
        repl = [=[
                local id = BanditUtils.GetCharacterID(victim)
                local args = {id=id, h=h}]=],
    },
    {
        id = "comandos_remitente",
        count = 1,
        find = [=[
sendClientCommand(getSpecificPlayer(0), ]=],
        repl = [=[
sendClientCommand(LXBS.SenderPlayer(), ]=],
    },
    {
        id = "volumen_de_la_camara_mas_cercana",
        count = 1,
        find = [=[
    local volumeZoom = 1

    local player = getSpecificPlayer(0)
]=],
        repl = [=[
    local volumeZoom = 1

    local player = LXBS.ClosestCamera()
]=],
    },
    {
        id = "linea_de_fuego_remitente",
        count = 1,
        find = [=[
    local player = getSpecificPlayer(0)
    local piercing = weaponItem:isPiercingBullets()]=],
        repl = [=[
    local player = LXBS.SenderPlayer()
    local piercing = weaponItem:isPiercingBullets()]=],
    },
})
