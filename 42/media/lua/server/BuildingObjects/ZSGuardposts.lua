-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/server/BuildingObjects/ZSGuardposts.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/server/BuildingObjects/ZSGuardposts.lua", {
    {
        id = "puesto_de_su_dueno",
        count = 1,
        find = [=[
BanditPost.GuardToggle(getPlayer(), ]=],
        repl = [=[
BanditPost.GuardToggle(getSpecificPlayer(self.player), ]=],
    },
    {
        id = "puestos_cerca_de_su_dueno",
        count = 1,
        find = [=[
    local player = getSpecificPlayer(0)
]=],
        repl = [=[
    local player = getSpecificPlayer(self.player)
]=],
    },
})
