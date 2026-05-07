Utils = {}
local screenWidth, screenHeight = guiGetScreenSize()

function Utils.screenScale(val)
	if screenWidth < 1280 then
		return val * screenWidth / 1280
	end
	return val
end

function Utils.calculateFuel(vehicle)
	return 4800/100*math.floor (getElementData (getPedOccupiedVehicle(localPlayer), "vehicle:fuel") or 100)
end