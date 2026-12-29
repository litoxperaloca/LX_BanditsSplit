-- LX_BanditsSplit: lee el ORIGINAL de Bandits instalado
-- (media/lua/client/BanditEventMarkerHandler.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_bandits_split.py: no editar a mano.
require "LXBS_Core"
require "LXBS_Markers"

LXBS.LoadPatched("media/lua/client/BanditEventMarkerHandler.lua", {
    {
        id = "marcador_de_cada_jugador",
        group = "marcadores",
        count = 1,
        find = [=[
    local player = getSpecificPlayer(0)
    local marker = BanditEventMarkerHandler.markers[eventID]
]=],
        repl = [=[
    local player = LXBS.markerPlayer or LXBS.SenderPlayer()
    local marker = BanditEventMarkerHandler.markers[eventID]
]=],
    },
    {
        id = "marcador_en_su_mitad",
        group = "marcadores",
        count = 1,
        find = [=[
            local screenX = oldX or (getCore():getScreenWidth()/2) - (BanditEventMarker.iconSize/2)
            local screenY = oldY or (BanditEventMarker.iconSize/2)
]=],
        repl = [=[
            local screenX, screenY = LXBS.MarkerPlace(player, oldX, oldY, BanditEventMarker.iconSize)
]=],
    },
    {
        id = "un_marcador_por_jugador",
        group = "marcadores",
        count = 1,
        find = [=[
function BanditEventMarkerHandler.RemoveOldMarkers ()
]=],
        repl = [=[
BanditEventMarkerHandler.set = LXBS.MarkForEach(BanditEventMarkerHandler.set)

function BanditEventMarkerHandler.RemoveOldMarkers ()
]=],
    },
})
