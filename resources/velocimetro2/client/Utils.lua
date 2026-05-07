Utils = {}
local screenWidth, screenHeight = guiGetScreenSize()

function Utils.screenScale(val)
	if screenWidth < 1280 then
		return val * screenWidth / 1280
	end
	return val
end

function Utils.wrapAngle(value)
	if not value then
		return 0
	end
	value = math.mod(value, 360)
	if value < 0 then
		value = value + 360
	end
	return value
end

function Utils.calculateRPM(vehicle)
	local vx, vy, vz = getElementVelocity(vehicle)
	local speed = (vx^2 + vy^2 + vz^2)^0.5 * 161

	if speed < 40 then
		return speed * 16
	elseif speed < 80 then
		return speed * 16.7
	elseif speed < 120 then
		return speed * 17.4
	elseif speed < 160 then
		return speed * 18.1
	elseif speed < 200 then
		return speed * 18.8
	elseif speed < 240 then
		return speed * 19
	elseif speed < 280 then
		return speed * 19.2
	elseif speed < 320 then
		return speed * 19.4
	elseif speed < 500 then
		return 6000
	end
end