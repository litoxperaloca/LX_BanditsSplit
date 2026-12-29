-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/shared/ZombieActions/ZAUnbarricadeMetal.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/shared/ZombieActions/ZAUnbarricadeMetal.lua", {
    {
        id = "comandos_remitente",
        count = "*",
        find = [=[
getSpecificPlayer(0)]=],
        repl = [=[
LXBS.SenderPlayer()]=],
    },
})
