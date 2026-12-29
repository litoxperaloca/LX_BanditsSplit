-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/server/BanditServerWanderers.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/server/BanditServerWanderers.lua", {
    {
        id = "errantes_sin_jugador1",
        count = 1,
        find = [=[
        player = getSpecificPlayer(0)
]=],
        repl = [=[
        player = LXBS.RandomLocalPlayer()
]=],
    },
    {
        id = "errantes_mas_cercano_1",
        group = "errantes",
        count = 1,
        find = [=[
            local playerSelected
]=],
        repl = [=[
            local playerSelected, lxDist
]=],
    },
    {
        id = "errantes_mas_cercano_2",
        group = "errantes",
        count = 1,
        find = [=[
                    if dist < 70 then
                        playerSelected = player
]=],
        repl = [=[
                    if dist < (lxDist or 70) then
                        lxDist = dist
                        playerSelected = player
]=],
    },
})
