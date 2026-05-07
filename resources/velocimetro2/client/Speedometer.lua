Speedometer = {}
Speedometer.visible = false
local DRAW_POST_GUI = false
local SPEED_SECTORS_COUNT = 134

local screenWidth, screenHeight = guiGetScreenSize()
local originalSize = 400
local width, height = Utils.screenScale(300), Utils.screenScale(300)
local screenOffset = Utils.screenScale(20)
local screenOffsetY = Utils.screenScale(20)

local fallbackTo2d = false

local textureShader
local renderTarget
local maskShader

local circleTextures = {}
local imageIndexPrev = 0

local font
local speedFont
local circleTargetColor = {255, 80, 0}

local assetsTextures = {}
local targetRPM = 0
local rpm = 0

local function getVehicleSpeed()
	if not localPlayer.vehicle then
		return 0
	end
	return localPlayer.vehicle.velocity:getLength() * 180
end

local function getVehicleSpeedString()
	local speed = getVehicleSpeed()
	return string.format("%d", speed)
end

local function getVehicleMileageString()
	local speed = getVehicleSpeed()
	local mileage = localPlayer.vehicle:getData("mileage")
	if not speed then
		return ""
	end
	return tostring(speed) .. " km"
end

local function drawSpeedometer(x, y, width, height)
	if localPlayer:getData("activeUI") == "tuningUI" then
		return
	end
	-- Круг скорости
	dxDrawImage(x, y, width, height, assetsTextures.circle, 0, 0, 0, tocolor(255, 255, 255, 255))

	local speed = getVehicleSpeed()
	-- "Тряска" оборотов	
	local randomRPM = math.min(500, speed * 2)
	-- Подсчёт оборотов двигателя
	if Utils.calculateRPM(localPlayer.vehicle) == 6000 then 
		targetRPM = math.max(6000 + math.random() * randomRPM - randomRPM / 2, 0)
	else
		targetRPM = Utils.calculateRPM(localPlayer.vehicle) + math.random() * randomRPM - randomRPM / 2
		targetRPM = math.max(targetRPM, 0)
	end
	-- Плавное изменение оборотов
	rpm = rpm + (targetRPM - rpm) * 0.1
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
	dxDrawImage(x, y, width, height, assetsTextures.numbers)

	local mileageOffset = 35
	local speedOffset = 225
	dxDrawText("КМ/Ч", x, y + mileageOffset, x + width, y + height + mileageOffset, tocolor(255, 255, 255, 255), 0.6, font, "center", "center")
	dxDrawText(getVehicleSpeedString(), x, y + speedOffset, x + width, y + speedOffset, tocolor(255, 255, 255, 255), 1.2, speedFont, "center", "bottom")

	if localPlayer.vehicle:getEngineState() then
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/engine_true.png")
	else
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/engine_false.png")
	end

	if getElementData (localPlayer, "player:vehicle:belt") ~= false then
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/seatbelt_true.png")
	else
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/seatbelt_false.png")
	end

	if isElementFrozen(getPedOccupiedVehicle(localPlayer)) then
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/handheld_true.png")
	else
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/handheld_false.png")
	end

	if getElementData (getPedOccupiedVehicle(localPlayer), "flashing:rightflash") ~= false then
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/turnright_true.png")
	else
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/turnright_false.png")
	end

	if getElementData (getPedOccupiedVehicle(localPlayer), "flashing:leftflash") ~= false then
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/turnleft_true.png")
	else
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/turnleft_false.png")
	end

	if getElementData (getPedOccupiedVehicle(localPlayer), "flashing:allflash") ~= false then
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/turnright_true.png")
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/turnleft_true.png")
	end

	if getVehicleOverrideLights(getPedOccupiedVehicle(localPlayer)) == 2 then
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/light_true.png")
	else
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/light_false.png")
	end

	if isVehicleLocked(getPedOccupiedVehicle(localPlayer)) then
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/lock_true.png")
	else
		dxDrawImage(x, y, width, height, "assets/textures/speedometer/lock_false.png")
	end
end

addEventHandler("onClientRender", root, function ()
	if not Speedometer.visible then
		return
	end
	if not localPlayer.vehicle then
		return
	end
	if fallbackTo2d then
		drawSpeedometer(screenWidth - width - screenOffset, screenHeight - height - screenOffsetY, width, height)
	else
		-- Отрисовка спидометра в renderTarget
		dxSetRenderTarget(renderTarget, true)
		drawSpeedometer(0, 0, originalSize, originalSize)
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

function Speedometer.start()
	if renderTarget then
		return false
	end
	speedFont = dxCreateFont("assets/fonts/speed.ttf", 45, false)
	font = dxCreateFont("assets/fonts/speed.ttf", 35, false)
	renderTarget = dxCreateRenderTarget(originalSize, originalSize, true)
	textureShader = dxCreateShader("assets/texture3d.fx")
	maskShader = dxCreateShader("assets/mask3d.fx")
	local maskTexture = dxCreateTexture("assets/textures/speedometer/mask.png")
	for i = 1, 3 do
		circleTextures[i] = dxCreateTexture("assets/textures/speedometer/circle"..tostring(i)..".png")
	end
	maskShader:setValue("sMaskTexture", maskTexture)
	maskShader:setValue("gUVRotCenter", 0.5, 0.5)
	if not (renderTarget and textureShader) then
		fallbackTo2d = true
		outputDebugString("Speedometer: Fallback to 2d")
		return
	end

	assetsTextures = {}
	assetsTextures.circle = dxCreateTexture("assets/textures/speedometer/circle.png")
	assetsTextures.numbers = dxCreateTexture("assets/textures/speedometer/numbers.png")
end

function Speedometer.setRotation(x, y, z)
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

function Speedometer.setVisible(visible)
	Speedometer.visible = not not visible
	if visible then
		circleTargetColor = {255, 120, 0}
	end
end