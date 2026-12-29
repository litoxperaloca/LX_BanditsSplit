-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/server/BanditServerSpawner.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/server/BanditServerSpawner.lua", {
    {
        id = "incursiones_alrededor_de_cualquier_jugador",
        count = 1,
        find = [=[
        day = getWorldAge()
        player = getSpecificPlayer(0)]=],
        repl = [=[
        day = getWorldAge()
        player = LXBS.RandomLocalPlayer()]=],
    },
})
