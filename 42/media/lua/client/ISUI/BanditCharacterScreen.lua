-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/client/ISUI/BanditCharacterScreen.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/client/ISUI/BanditCharacterScreen.lua", {
    {
        id = "require_ruta_correcta",
        count = 1,
        find = [=[
require "ISUI/ISCharacterScreen"]=],
        repl = [=[
require "XpSystem/ISUI/ISCharacterScreen"]=],
    },
    {
        id = "kills_por_jugador",
        count = 1,
        find = [=[
local function getBanditKillCount()
    local gmd = GetBanditModData()
    local id = BanditUtils.GetCharacterID(getSpecificPlayer(0))]=],
        repl = [=[
local function getBanditKillCount(lxPlayer)
    local gmd = GetBanditModData()
    local id = BanditUtils.GetCharacterID(lxPlayer or getSpecificPlayer(0))]=],
    },
    {
        id = "kills_del_jugador_de_esta_pantalla",
        count = 1,
        find = [=[
        local banditKills = getBanditKillCount()]=],
        repl = [=[
        local banditKills = getBanditKillCount(self.char or (self.playerNum and getSpecificPlayer(self.playerNum)))]=],
    },
})
