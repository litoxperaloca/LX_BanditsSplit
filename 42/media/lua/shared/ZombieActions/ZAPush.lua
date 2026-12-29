-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/shared/ZombieActions/ZAPush.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/shared/ZombieActions/ZAPush.lua", {
    {
        id = "empujon_solo_al_cercano",
        count = 1,
        find = [=[
                    if player:isAlive() and eid == task.eid then
                        ShovePlayer (bandit, player)]=],
        repl = [=[
                    if player:isAlive() and eid == task.eid and LXBS.InShoveRange(bandit, player) then
                        ShovePlayer (bandit, player)]=],
    },
})
