Spawn = createMarker(1595.5548095703,-1608.8775634766,13.473437309265 -1,"cylinder", 1.9, 255, 140, 0, 99)
Destroy = createMarker(1573.4593505859,-1607.9934082031,13.473437309265 -2,"cylinder", 5.0, 128, 0, 0, 99)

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
     if isObjectInACLGroup ("user."..accName, aclGetGroup ( "Policial") ) then
 	veh[thePlayer] = createVehicle(596, 1569.041015625,-1626.3356933594,13.473437309265, -0, 0, 0.93193572759628)
 	warpPedIntoVehicle ( thePlayer, veh[thePlayer] )
 	exports._infobox:addNotification(thePlayer, "Vehiculo sacado Exictosamente", "success")
 else
 	exports._infobox:addNotification(thePlayer, "tu no eres de la base para sacar carro", "error")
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