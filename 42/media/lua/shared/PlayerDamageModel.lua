-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/shared/PlayerDamageModel.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"

LXBS.LoadPatched("media/lua/shared/PlayerDamageModel.lua", {
    {
        id = "rasguno_melee",
        count = 1,
        find = [=[
        scratched = scratched,
        cut = cut,
        deepWound = deepWound,
        healthDrop = hitDmg,
    }
    sendClientCommand(player, "Commands", "PlayerDamage", args)

end]=],
        repl = [=[
        scratched = scratch,
        cut = cut,
        deepWound = deepWound,
        healthDrop = hitDmg,
    }
    sendClientCommand(player, "Commands", "PlayerDamage", args)

end]=],
    },
})
