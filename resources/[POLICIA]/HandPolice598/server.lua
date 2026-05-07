
local predefinedHandling = {
------------------------------------------------------------------------------------------------
--se deve poner los valores marcados, si lo que quieres cambiar no esta aca, copia la linea 8 --
--y reemplaza maxVelocity por la variable marcada en el pdf dentro de la carpeta del script y --
--ahi ya cambias la cantidad.                                                                 --
------------------------------------------------------------------------------------------------

------------------------------------------------------------------------------------------------
--Si no te funciona probablemente allas olvidado cambiar la ID por la del coche!              --
------------------------------------------------------------------------------------------------


------------------------------------------------------------------------------------------------
--Ejemplo: (para multiples vehiculos copiar desde linea 17 a 22 y no pegar despues del "}"    --
--Actual en la linea 23 [despues se va a mover])                                 									  --
                                                                                              --
	--ID del coche                                                                            --
	[598] = {                                                                                 --
		["maxVelocity"] = 350, --Maxima Velocidad                                             --
		["engineAcceleration"] = 40, --Aceleracion	                                          --
		["tractionMultiplier"] = 1.5, --Traccion                                             --
		["suspensionFrontRearBias"] = -0.10, --Altura de suspencion                           --
	},                                                                                        --
------------------------------------------------------------------------------------------------	
	
	
	
}

for i,v in pairs (predefinedHandling) do
	if i then
		for handling, value in pairs (v) do
			if not setModelHandling (i, handling, value) then
				outputDebugString ("* Predefined handling '"..tostring(handling).."' for vehicle model '"..tostring(i).."' could not be set to '"..tostring(value).."'")
			end
		end
	end
end

for _,v in ipairs (getElementsByType("vehicle")) do
	if v and predefinedHandling[getElementModel(v)] then
		for k,vl in pairs (predefinedHandling[getElementModel(v)]) do
			setVehicleHandling (v, k, vl)
		end
	end
end

function resetHandling()
	for model in pairs (predefinedHandling) do
		if model then
			for k in pairs(getOriginalHandling(model)) do
				setModelHandling(model, k, nil)
			end
		end
	end

	for _,v in ipairs (getElementsByType("vehicle")) do
		if v then
			local model = getElementModel(v)
			if predefinedHandling[model] then
				for k,h in pairs(getOriginalHandling(model)) do
					setVehicleHandling(v, k, h)
				end
			end
		end
	end
end
addEventHandler("onResourceStop", resourceRoot, resetHandling)

-------------------------------------------------------------------------------------
local msg_red,msg_green,msg_blue = 255,255,0

function servertalkprivate(message, sendto)

	outputChatBox(tostring(message), sendto, msg_red, msg_green, msg_blue, true)
end
