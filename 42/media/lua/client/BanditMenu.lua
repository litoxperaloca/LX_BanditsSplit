-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/client/BanditMenu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/client/BanditMenu.lua", {
    {
        id = "clan_del_que_lo_pide",
        count = 1,
        find = [=[
    local player = getSpecificPlayer(0)
]=],
        repl = [=[
    local player = player or LXBS.SenderPlayer()
]=],
    },
})
