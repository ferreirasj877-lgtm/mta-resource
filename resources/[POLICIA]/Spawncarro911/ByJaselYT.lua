Spawn = createMarker(1180.2255859375,-1366.7294921875,13.575541496277 -1,"cylinder", 1.9, 255, 140, 0, 99)
Destroy = createMarker(1180.8497314453,-1376.5679931641,13.575541496277 -2,"cylinder", 5.0, 128, 0, 0, 99)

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
     if isObjectInACLGroup ("user."..accName, aclGetGroup ( "Samu") ) then
 	veh[thePlayer] = createVehicle(416, 1178.822265625,-1347.6599121094,13.575541496277, -0, 0, 0.93193572759628)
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