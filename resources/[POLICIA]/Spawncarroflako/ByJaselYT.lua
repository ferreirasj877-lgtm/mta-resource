Spawn = createMarker(1270.7291259766,-2011.1342773438,59.113304138184 -1,"cylinder", 1.9, 255, 140, 0, 99)
Destroy = createMarker(1261.8857421875,-2010.400390625,59.366035461426 -2,"cylinder", 5.0, 128, 0, 0, 99)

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
     if isObjectInACLGroup ("user."..accName, aclGetGroup ( "F") ) then
 	veh[thePlayer] = createVehicle(479, 1266.8010253906,-2021.5,59.225563049316, -0, 0, 0.93193572759628)
 	warpPedIntoVehicle ( thePlayer, veh[thePlayer] )
 	exports._infobox:addNotification(thePlayer, "Vehiculo sacado Exictosamente", "success")
 else
 	exports._infobox:addNotification(thePlayer, "tu no Cadete para sacar carro", "error")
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