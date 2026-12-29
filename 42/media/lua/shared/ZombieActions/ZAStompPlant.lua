-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/shared/ZombieActions/ZAStompPlant.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/shared/ZombieActions/ZAStompPlant.lua", {
    {
        id = "sin_require_cliente_en_shared",
        count = 1,
        find = [=[
require "Farming/CFarmingSystem"
]=],
        repl = [=[
-- (LX) require "Farming/CFarmingSystem": archivo de cliente aun no cargado; se usa solo en runtime
]=],
    },
    {
        id = "remitente_comando_granja",
        count = 1,
        find = [=[
CFarmingSystem.instance:sendCommand(getSpecificPlayer(0), ]=],
        repl = [=[
CFarmingSystem.instance:sendCommand(LXBS.SenderPlayer(), ]=],
    },
})
