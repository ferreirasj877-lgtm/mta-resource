Spawn = createMarker(1778.4169921875,-1922.6663818359,13.388155937195 -1,"cylinder", 1.9, 255, 140, 0, 99)
Destroy = createMarker(1778.76171875,-1913.0509033203,13.388408660889 -2,"cylinder", 5.0, 128, 0, 0, 99)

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
     if isObjectInACLGroup ("user."..accName, aclGetGroup ( "BASE") ) then
 	veh[thePlayer] = createVehicle(589, 1791.7026367188,-1921.8896484375,13.39164352417, -0, 0, 0.93193572759628)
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