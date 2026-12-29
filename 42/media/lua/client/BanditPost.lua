-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/client/BanditPost.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/client/BanditPost.lua", {
    {
        id = "puestos_del_que_usa_teclado",
        count = 1,
        find = [=[
    local playerObj = getSpecificPlayer(0)
]=],
        repl = [=[
    local playerObj = LXBS.KeyboardPlayer()
]=],
    },
})
