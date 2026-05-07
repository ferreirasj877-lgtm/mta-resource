local defaultRotationX = 5
local rotationX = 15


local function updateRotations()
	rotationX = 15
	if localPlayer.vehicle then
		local speed = math.min(1, localPlayer.vehicle.velocity:getLength() * 1.5)
		rotationX = defaultRotationX + speed * 20
	end
end

addEventHandler("onClientResourceStart", resourceRoot, function ()
	setPlayerHudComponentVisible("all", false)

	Speedometer.start()
	setVisible(true)
	addEventHandler("onClientPreRender", root, updateRotations)
end)