local MarkTrab = createMarker( 961.408203125, 2098.9658203125, 1011, "cylinder", 0.5, 30,144,255, 0)
setElementInterior(MarkTrab,1)
setElementDimension(MarkTrab,48)

function Equipar(source)
local nick_do_jogador = getPlayerName (source)
local Deadusergroup = getAccountName(getPlayerAccount(source))
getElementData ( source, "Açougueiro")
giveWeapon(source, 2, 1 )
setElementHealth(source, 100)
setPedArmor(source, 100)
end
addEventHandler ("onMarkerHit", MarkTrab, Equipar) 
