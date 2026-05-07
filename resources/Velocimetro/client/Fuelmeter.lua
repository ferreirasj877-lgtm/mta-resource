Fuelmeter = {}
Fuelmeter.visible = false
local DRAW_POST_GUI = false
local Fuel_SECTORS_COUNT = 134

local screenWidth, screenHeight = guiGetScreenSize()
local originalSize = 400
local width, height = Utils.screenScale(120), Utils.screenScale(120)
local screenOffset = Utils.screenScale(20)
local screenOffsetY = Utils.screenScale(20)

local fallbackTo2d = false

local textureShader
local renderTarget
local maskShader

local circleTextures = {}
local imageIndexPrev = 0

local circleTargetColor = {255, 140, 0}

local assetsTextures = {}
local targetRPM = 0
local rpm = 0

local function getVehicleFuel()
	if not localPlayer.vehicle then
		return 0
	end
	return localPlayer.vehicle.velocity:getLength() * 180
end

local function getVehicleFuelString()
	local fuel = math.floor (getElementData (getPedOccupiedVehicle(localPlayer), "vehicle:fuel") or 100)
	return string.format("%d", fuel)
end

local function drawFuelmeter(x, y, width, height)

	if localPlayer:getData("activeUI") == "tuningUI" then
		return
	end
	dxDrawImage(x, y, width, height, assetsTextures.circle, 0, 0, 0, tocolor(255, 255, 255, 255))
	local Fuel = getVehicleFuel()
	local randomRPM = math.min(500, Fuel * 2)
	if Utils.calculateFuel(localPlayer.vehicle) == 6000 then 
		targetRPM = math.max(6000 + math.random() * randomRPM - randomRPM / 2, 0)
	else
		targetRPM = Utils.calculateFuel(localPlayer.vehicle) + math.random() * randomRPM - randomRPM / 2
		targetRPM = math.max(targetRPM, 0)
	end
	rpm = rpm + (targetRPM - rpm) * 0.008
	local angle = math.max(-270, -rpm / 6000 * 270)
	local imageIndex = math.min(math.floor(-angle / 90) + 1, 3)
	angle = angle + 90 * (imageIndex - 1)
	if imageIndexPrev ~= imageIndex then
		maskShader:setValue("sPicTexture", circleTextures[imageIndex])
		imageIndexPrev = imageIndex
	end
	maskShader:setValue("gUVRotAngle", math.rad(angle))

	local circleColor = tocolor(circleTargetColor[1], circleTargetColor[2], circleTargetColor[3])
	dxDrawImage(x, y, width, height, maskShader, 0, 0, 0, circleColor)

	local mileageOffset = 35
	local fuelOffset = 225
	dxDrawText(getVehicleFuelString().."/"..100, x, y + fuelOffset, x + width, y + fuelOffset, tocolor(255, 255, 255, 255), 0.8, speedFont, "center", "bottom")
end

addEventHandler("onClientRender", root, function ()
	if not Fuelmeter.visible then
		return
	end
	if not localPlayer.vehicle then
		return
	end
	if localPlayer.vehicle.controller ~= localPlayer then
		return
	end
	if fallbackTo2d then
		drawFuelmeter(screenWidth - width - screenOffset, screenHeight - height - screenOffsetY, width, height)
	else
		-- Отрисовка спидометра в renderTarget
		dxSetRenderTarget(renderTarget, true)
		drawFuelmeter(0, 0, originalSize, originalSize)
		dxSetRenderTarget()

		textureShader:setValue("sPicTexture", renderTarget)

		dxDrawImage(
			screenWidth - width - screenOffset,
			screenHeight - height - screenOffsetY,
			width,
			height,
			textureShader,
			0, 0, 0,
			tocolor(255, 255, 255, 200),
			DRAW_POST_GUI
		)
	end
end)

function Fuelmeter.start()
	if renderTarget then
		return false
	end
	speedFont = dxCreateFont("assets/fonts/speed.ttf", 38, false)
	renderTarget = dxCreateRenderTarget(originalSize, originalSize, true)
	textureShader = dxCreateShader("assets/texture3d.fx")
	maskShader = dxCreateShader("assets/mask3d.fx")
	local maskTexture = dxCreateTexture("assets/textures/fuelmeter/mask.png")
	for i = 1, 3 do
		circleTextures[i] = dxCreateTexture("assets/textures/fuelmeter/circle"..tostring(i)..".png")
	end
	maskShader:setValue("sMaskTexture", maskTexture)
	maskShader:setValue("gUVRotCenter", 0.5, 0.5)
	if not (renderTarget and textureShader) then
		fallbackTo2d = true
		outputDebugString("Fuelmeter: Fallback to 2d")
		return
	end

	assetsTextures = {}
	assetsTextures.circle = dxCreateTexture("assets/textures/fuelmeter/circle.png")
end

function Fuelmeter.setRotation(x, y, z)
	if not x or not y then
		return false
	end
	if not z then
		z = 0
	end
	if not textureShader then
		return false
	end
	dxSetShaderTransform(textureShader, x, y, z)
end

function Fuelmeter.setVisible(visible)
	Fuelmeter.visible = not not visible
	if visible then
		circleTargetColor = {255, 140, 0}
	end
end