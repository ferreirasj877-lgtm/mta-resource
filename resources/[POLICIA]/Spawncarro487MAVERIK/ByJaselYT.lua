Spawn = createMarker(1586.6444091797,-1609.0711669922,13.573437690735 -1,"cylinder", 1.9, 255, 140, 0, 99)
Destroy = createMarker(1572.0589599609,-1670.3708496094,24.729686737061 -2,"cylinder", 5.0, 128, 0, 0, 99)

function getPlayerFromPartialName(name)
    local name = name and name:gsub("#%x%x%x%x%x%x", ""):lower() or nil
    if name then
        for _, player in ipairs(getElementsByType("player")) do
            local name_ = getPlayerName(player):gsub("#%x%x%x%x%x%x", ""):lower()
            if name_:find(name, 1, true) then
                return player
            end
        end
    end
end	


veh = {}
function spawnvtr ( thePlayer, comando, nick )
	if veh[thePlayer] and isElement( veh[thePlayer] ) then destroyElement ( veh[thePlayer] )
veh[thePlayer] = nil
end
    local accName = getAccountName ( getPlayerAccount ( thePlayer ) )
     if isObjectInACLGroup ("user."..accName, aclGetGroup ( "Dicrim") ) then
 	veh[thePlayer] = createVehicle(487, 1549.3272705078,-1613.5225830078,15.073437690735, -0, 0, 0.93193572759628)
 	warpPedIntoVehicle ( thePlayer, veh[thePlayer] )
 	exports._infobox:addNotification(thePlayer, "Vehiculo sacado Exictosamente", "success")
 else
 	exports._infobox:addNotification(thePlayer, "tu no dicrim para sacar carro", "error")
	end
end
addEventHandler("onMarkerHit", Spawn, spawnvtr)


function destroyvtr ( thePlayer )
if veh[thePlayer] and isElement(veh[thePlayer]) then
destroyElement (veh[thePlayer])
exports._infobox:addNotification(thePlayer, "VEICULO DESTRUIDO CON SUCESO!", "success")
else
end
end
addEventHandler("onMarkerHit", Destroy, destroyvtr)