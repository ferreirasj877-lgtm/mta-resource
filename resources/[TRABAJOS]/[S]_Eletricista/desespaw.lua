local marker = createMarker(2681.17285, -1957.08862, 12.7, "cylinder", 1.0, 0, 0, 255, 255)
local Dmarker = createMarker(2679.63989, -1968.49829, 12.5, "cylinder", 3.0, 255, 0, 0, 100)
 
function vehicle(thePlayer)
local Deadusergroup = getAccountName(getPlayerAccount(thePlayer))
if isObjectInACLGroup("user."..Deadusergroup, aclGetGroup("Everyone")) then
     local x,y,z = getElementPosition(thePlayer)
         veh = createVehicle(552, 2689.5390625, -1970.462890625, 13.546875, 0, 0, 270 )
         warpPedIntoVehicle(thePlayer, veh)
end
end
addEventHandler("onMarkerHit", marker, vehicle)

function destroy (hitElement)
	if getElementType(hitElement) == "vehicle" then 
		destroyElement(hitElement)
	end
end
addEventHandler("onMarkerHit", Dmarker, destroy)

