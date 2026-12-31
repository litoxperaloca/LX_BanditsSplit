-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/client/BanditZombie.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"
require "LXBS_Rest"

LXBS.LoadPatched("media/lua/client/BanditZombie.lua", {
    {
        id = "zombis_en_descanso",
        count = 1,
        find = [=[
Events.OnZombieUpdate.Add(onZombieUpdate)
]=],
        repl = [=[
Events.OnZombieUpdate.Add(LXBS.Resting(onZombieUpdate))
]=],
    },
})
