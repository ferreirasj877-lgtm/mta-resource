function unattach (thePlayer)
	if isPedInVehicle (thePlayer) then
		local theVehicle = getPedOccupiedVehicle (thePlayer)
		if isElement (getVehicleTowedByVehicle (theVehicle)) then
			local theTrailer = getVehicleTowedByVehicle (theVehicle)
			local x, y, z = getElementPosition (theTrailer)
			detachTrailerFromVehicle (theVehicle)
			setElementPosition (theTrailer, x, y, z+1.2)
			setElementFrozen (theTrailer, true)
			setTimer (setElementFrozen, 2000, 1, theTrailer, false)
		end
	end
end

players = getElementsByType ("player")

function bind5 ()
	for k,v in ipairs(players) do
		bindKey (v, "num_5", "down", unattach)
	end
end
addEventHandler ("onResourceStart", getResourceRootElement(getThisResource()), bind5)

addEventHandler ("onPlayerJoin", getRootElement(), function()
	bindKey (source, "num_5", "down", unattach)
end)

function StopAll ()
	for k,v in ipairs(players) do
		if getElementData (v, "Job") == "Transportador de Petróleo" then
			removeElementData (v, "Job")
			removeElementData (v, "Job.cargo")
			removeElementData (v, "Job.level")
			removeElementData (v, "Job.exp")
			removeElementData (v, "Job.nextExp")
			removeElementData (v, "Job.nextCargo")
			removeElementData (v, "working")
			loop[v] = true
		end
	end
end
addEventHandler ("onResourceStop", getResourceRootElement(), StopAll)

local pickups = {
[1]={285, 1343, 12},
[2]={280, 1343, 12},
[3]={275, 1343, 12},
[4]={270, 1343, 12},
[5]={265, 1343, 12},
[6]={260, 1343, 12}
}

local dropoffss = {
[1]={622.51586914063, 1680.232421875, 7},--[int]={x,y,z},
[2]={385.2507019043, 2603.5581054688, 16.484375},
[3]={-1328.9475097656, 2677.6044921875, 50.0625},
[4]={-1472.0219726563, 1863.4805908203, 32.6328125},
[5]={2115.0383300781, 931.07739257813, 10.8203125},
[6]={2626.677734375, 1112.5885009766, 10.8203125},
[7]={1596.9938964844, 2199.4328613281, 10.8203125},
[8]={2202.0932617188, 2479.0712890625, 10.8203125},
[9]={1392.2559814453, 456.00445556641, 20.055038452148},
[10]={651.26171875, -571.50250244141, 16.319282531738},
[11]={1928.0625, -1791.4871826172, 13.3828125},
[12]={-89.874992370605, -1185.2900390625, 1.8302464485168},
[13]={-1606.1280517578, -2714.0939941406, 48.533473968506},
[14]={-2239.8640136719, -2556.3864746094, 31.921875},
[15]={-1678.4826660156, 410.40646362305, 7.1796875},
[16]={-2405.892578125, 970.66766357422, 45.301616668701}
}

local reboques = {
[1]={584}
}

if not getTeamFromName ("Transportadores de Petróleo") then
	Teame = createTeam ("Transportadores de Petróleo", 90, 90, 90)
else
	Teame = getTeamFromName ("Transportadores de Petróleo")
end
TruckPVeh = {}
truckTeams = { [Teame] = true }
leavePT = createMarker(248.8310546875, 1438.6953125, 9.7, "cylinder", 0.9, 255, 0, 0)--

function teamSet ()
	if not getElementData (source, "Job") then
		setPlayerTeam (source, Teame)
		setPlayerNametagColor (source, 90, 90, 90)
		setElementModel(source, 202)
		setElementData (source, "Job", "Transportador de Petróleo")
		setElementData (source, "Job.cargo", "Limpador de paralelas")
		setElementData (source, "Job.nextCargo", "Escritor de frases paralelas")
		setElementData (source, "Job.level", 1)
		setElementData (source, "Job.exp", 0)
		setElementData (source, "Job.nextExp", 2000)
		accountname = getAccountName(getPlayerAccount(source))
		if isObjectInACLGroup("user." ..accountname, aclGetGroup("Everyone")) then
			TruckPVeh[source] = createVehicle (403, 259.30056762695, 1401.46875, 12)
		else
			TruckPVeh[source] = createVehicle (514, 259.30056762695, 1401.46875, 12)
		end
		outputChatBox("Usted ahora tiene un empleo de Transportador de Petróleo!", source)
	elseif getElementData (source, "Job") == "Transportador de Petróleo" then
		cancelEvent()
		outputChatBox("Usted ya es un Transportador de Petróleo!", source)
	else
		cancelEvent()
		outputChatBox ("Error: Usted necesita salir de su actual profesión primero. ("..getElementData (source, "Job")..")", source, 255, 100, 0)
	end
end
addEvent ("sTeamPetrol", true)
addEventHandler ("sTeamPetrol", root, teamSet)

function teamLeave (hitElement)
	if hitElement and getElementType (hitElement) == "player" then
		if getElementData (hitElement, "Job") == "Transportador de Petróleo" then
			destroyJob (hitElement)
			setPlayerTeam (hitElement, nil)
			setPlayerNametagColor ( hitElement, false )
			removeElementData (hitElement, "Job")
			removeElementData (hitElement, "Job.cargo")
			removeElementData (hitElement, "Job.level")
			removeElementData (hitElement, "Job.exp")
			removeElementData (hitElement, "Job.nextExp")
			removeElementData (hitElement, "Job.nextCargo")
			removeElementData (hitElement, "working")
			outputChatBox ("Usted ha salido del empleo de Transportador de Petróleo.", hitElement)
			if TruckPVeh[hitElement] and isElement (TruckPVeh[hitElement]) then
				destroyElement (TruckPVeh[hitElement])
				TruckPVeh[hitElement] = nil
			end
			if cargas[hitElement] and isElement (cargas[hitElement]) then
				destroyElement (cargas[hitElement])
				cargas[hitElement] = nil
			end
		else
			outputChatBox("Error: Usted necesita ser Transportador de Petróleo para renunciar aquí.", hitElement, 255, 100, 0)
		end
	end
end
addEventHandler ("onMarkerHit", leavePT, teamLeave)

function teamQuit ()
	if getElementData (source, "Job") == "Transportador de Petróleo" then
		destroyJob (source)
		setPlayerTeam (source, nil)
		setPlayerNametagColor (source, false )
		removeElementData (source, "Job")
		removeElementData (source, "Job.cargo")
		removeElementData (source, "Job.level")
		removeElementData (source, "Job.exp")
		removeElementData (source, "Job.nextExp")
		removeElementData (source, "Job.nextCargo")
		removeElementData (source, "working")
		outputChatBox ("#Usted ha finalizado el empleo de Transportador de Petróleo.", source)
		if TruckPVeh[hitElement] and isElement (TruckPVeh[hitElement]) then
			destroyElement (TruckPVeh[hitElement])
			TruckPVeh[hitElement] = nil
		end
		if cargas[hitElement] and isElement (cargas[hitElement]) then
			destroyElement (cargas[hitElement])
			cargas[hitElement] = nil
		end
	end
end
addEventHandler ("onPlayerLogout", getRootElement(), teamQuit)
addEventHandler ("onPlayerQuit", getRootElement(), teamQuit)

function TruckOn (thePlayer)
	if isPedInVehicle (thePlayer) then 
		local vehicle = getPedOccupiedVehicle (thePlayer)
		if getVehicleController (vehicle) == thePlayer then 
			local id = getElementModel (vehicle)
			if (id == 403) or (id == 514) then 
				if getElementData (thePlayer, "Job") == "Transportador de Petróleo" then
					if not (getElementData (thePlayer, "working")) then
						outputChatBox ("Usted inició el servicio de Transportador de Petróleo.", thePlayer)
						setElementData (thePlayer, "working", "transportador de petróleo")
					end
				else
					outputChatBox ("Error: Usted no puede trabajar con este vehículo sin ser un Transportador de Petróleo.", thePlayer, 255, 100, 0)
				end
			end
		end
	end	
end
addCommandHandler ( "cargaon", TruckOn)

markers = { }
blips = { }
cargas = { }
mposi = { }
mposii = { }

loop = {}
for k,v in ipairs(players) do
	loop[v] = true
end

addEventHandler ("onPlayerLogin", getRootElement(), function ()
	loop[source] = true
end)

function TruckOff (thePlayer, seat, jacked)
	if isPedInVehicle (thePlayer) then
		local vehicle = getPedOccupiedVehicle (thePlayer)
		if getVehicleController (vehicle) == thePlayer then
			local id = getElementModel (vehicle)
			if (id == 403) or (id == 514) then
				if (getElementData (thePlayer, "working") == "transportador de petróleo") then
					outputChatBox ("Usted finalizó el servicio de Transportador de Petróleo.", thePlayer)
					setElementData (thePlayer, "working", false)
					if cargas[thePlayer] and (isElement (cargas[thePlayer])) then
						destroyElement (cargas[thePlayer])
						cargas[thePlayer] = nil
						loop[thePlayer] = true
					end
				end
			end
		end
	end
end
addCommandHandler ("cargaoff", TruckOff)
addEventHandler ("onVehicleStartExit", getRootElement(), TruckOff)

timers = {}
timers2 = {}
timers3 = {}
function startJob (thePlayer)
	if loop[thePlayer] == true then
		if isPedInVehicle (thePlayer) then
			if getElementData (thePlayer, "Job") == "Transportador de Petróleo" then
				local vehicle = getPedOccupiedVehicle (thePlayer)
				local id = getElementModel (vehicle)
				if (id == 403) or (id == 514) then
					local x, y, z = unpack (pickups [math.random (#pickups)])
					markers[thePlayer] = createMarker (x, y, z, "cylinder", 5.0, 255, 0, 0, 0)
					mposi = { getElementPosition(markers[thePlayer]) }
					local skins = unpack (reboques [math.random (#reboques)])
					cargas[thePlayer] = createVehicle (skins, x, y, z)
					attachElements (markers[thePlayer], cargas[thePlayer])
					outputChatBox ("Hay una nueva carga para usted. Vaya hasta el patio de la Refinería de Petróleo y adjunte la carga de combustible marcada en el mapa al camión.", thePlayer)
					blips[thePlayer] = createBlipAttachedTo (markers [thePlayer], 41, 2, 255, 0, 0, 255, 50, 99999, thePlayer)--Cria um blip no gps com posição anexada ao cilindro.
					addEventHandler ("onTrailerAttach", cargas[thePlayer], warpit)
					addEventHandler ("onTrailerDetach", cargas[thePlayer], function ()
						outputChatBox ("Usted ha perdido su carga, tiene #FFFFFF20 segundos#FF9600 para recuperarla o su trabajo será finalizado.", thePlayer, 255, 150, 0, true)
						if not isTimer (timers[thePlayer]) then
							timers[thePlayer] = setTimer (destroyJob, 20000, 1, thePlayer)
							timers2[thePlayer] = setTimer (TruckOff, 20000, 1, thePlayer)
						end
						function cancelTimer ()
							if isTimer (timers[thePlayer]) then
								outputChatBox ("Recuperó la carga.", thePlayer, 0, 255, 0)
								killTimer (timers[thePlayer])
								killTimer (timers2[thePlayer])
							end
							if isTimer (timers3[thePlayer]) then
								killTimer (timers3[thePlayer])
							end
						end
						if isElement (cargas[thePlayer]) then
							addEventHandler ("onTrailerAttach", cargas[thePlayer], cancelTimer)
						end
					end)
					local vehicle = getPedOccupiedVehicle (thePlayer)
					loop[thePlayer] = false
					local level = getElementData (thePlayer, "Job.level")
					local accountname = getAccountName(getPlayerAccount(thePlayer))
					if getElementData (thePlayer, "Job.exp") >= getElementData (thePlayer, "Job.nextExp") then
						level = (getElementData (thePlayer, "Job.level")+1)
						setElementData (thePlayer, "Job.level", level)
						outputChatBox ("Su nivel de Transportador Petróleo ahora es: "..getElementData (thePlayer, "Job.level")..".", thePlayer, 0, 255, 0, true)
						if getElementData (thePlayer, "Job.level") == 1 then
							setElementData (thePlayer, "Job.nextExp", 2000)--2000
							setElementData (thePlayer, "Job.cargo", "Limpador de paralelas")
							setElementData (thePlayer, "Job.nextCargo", "Escritor de frases paralelas")
							playSoundFrontEnd (thePlayer, 43)
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						elseif getElementData (thePlayer, "Job.level") == 2 then
							setElementData (thePlayer, "Job.nextExp", 5000)--5000
							setElementData (thePlayer, "Job.cargo", "Escritor de frases paralelas")
							setElementData (thePlayer, "Job.nextCargo", "Cargador de combustible")
							playSoundFrontEnd (thePlayer, 43)
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						elseif getElementData (thePlayer, "Job.level") == 3 then
							setElementData (thePlayer, "Job.nextExp", 10000)--10000
							setElementData (thePlayer, "Job.cargo", "Cargador de combustible")
							setElementData (thePlayer, "Job.nextCargo", "Analista de petróleo")
							playSoundFrontEnd (thePlayer, 43)
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						elseif getElementData (thePlayer, "Job.level") == 4 then
							setElementData (thePlayer, "Job.nextExp", 15000)--20000
							setElementData (thePlayer, "Job.cargo", "Analista de petróleo")
							setElementData (thePlayer, "Job.nextCargo", "Maniobrista de cargas")
							playSoundFrontEnd (thePlayer, 43)
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						elseif getElementData (thePlayer, "Job.level") == 5 then
							setElementData (thePlayer, "Job.nextExp", 20000)--30000
							setElementData (thePlayer, "Job.cargo", "Maniobrista de cargas")
							setElementData (thePlayer, "Job.nextCargo", "Camionero común")
							addVehicleUpgrade (vehicle, 1010)
							playSoundFrontEnd (thePlayer, 46)
							setVehicleColor (vehicle, 255, 255, 255)
							outputChatBox ("Su camión ahora posee #00AAFFnitro.", thePlayer, 255, 255, 0, true)
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						elseif getElementData (thePlayer, "Job.level") == 6 then
							setElementData (thePlayer, "Job.nextExp", 30000)--40000
							setElementData (thePlayer, "Job.cargo", "Camionero común")
							setElementData (thePlayer, "Job.nextCargo", "Camionero de carga valiosa")
							playSoundFrontEnd (thePlayer, 43)
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						elseif getElementData (thePlayer, "Job.level") == 7 then
							setElementData (thePlayer, "Job.nextExp", 40000)--70000
							setElementData (thePlayer, "Job.cargo", "Camionero de carga valiosa")
							setElementData (thePlayer, "Job.nextCargo", "Camionero de carga inflamable")
							playSoundFrontEnd (thePlayer, 46)
							setVehicleColor (vehicle, 0, 0, 0)
							outputChatBox ("Su camión ahora es rastreado por la empresa.", thePlayer, 255, 255, 0, true)
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						elseif getElementData (thePlayer, "Job.level") == 8 then
							setElementData (thePlayer, "Job.nextExp", 50000)--100000
							setElementData (thePlayer, "Job.cargo", "Camionero de carga inflamable")
							setElementData (thePlayer, "Job.nextCargo", "Director de la flota petrolera")
							playSoundFrontEnd (thePlayer, 43)
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						elseif getElementData (thePlayer, "Job.level") == 9 then
							setElementData (thePlayer, "Job.nextExp", 65000)--150000
							setElementData (thePlayer, "Job.cargo", "Director de la flota petrolera")
							setElementData (thePlayer, "Job.nextCargo", "Presidente de la Refinería de Petróleo")
							playSoundFrontEnd (thePlayer, 43)
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						elseif getElementData (thePlayer, "Job.level") == 10 then
							setElementData (thePlayer, "Job.nextExp", 999999999)--999999999
							setElementData (thePlayer, "Job.cargo", "Presidente de la Refinería de Petróleo")
							setElementData (thePlayer, "Job.nextCargo", "Ninguno")
							outputChatBox ("Nivel máximo de Transportador de Petróleo alcanzado!", thePlayer, 0, 255, 0)
							triggerClientEvent (thePlayer, "winPetroil", getRootElement())
							if get ("repairTruck") == true then
								fixVehicle (vehicle)
							end
						end
					end
				end
			end
		end
	else
		outputChatBox ("Usted ya está trabajando en una entrega.", thePlayer, 255, 100, 0)
	end
end
addCommandHandler ("cargaon", startJob)

function warpit (theTruck)
	local thePlayer = getVehicleController (theTruck)
	if getElementType (thePlayer) == "player" and isPedInVehicle (thePlayer) then
		if getElementModel (theTruck) == 403 or getElementModel (theTruck) == 514 then
			destroyJob (thePlayer)
			local x, y, z = unpack (dropoffss [ math.random (#dropoffss) ])
			markers[thePlayer] = createMarker (x, y, z - 1, "cylinder", 5.0, 255, 0, 0, 50)
			mposii = { getElementPosition (markers[thePlayer]) }
			blips[thePlayer] = createBlipAttachedTo (markers [thePlayer], 41, 2, 255, 0, 0, 255, 50, 99999, thePlayer)
			addEventHandler ("onMarkerHit", markers[thePlayer], pickmeup)
			if (x == 622.51586914063) and (y == 1680.232421875) and (z == 7) then
				outputChatBox ( "Jefe: Lleve esta carga a nuestro puesto ubicado en #00FF00Bony County#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == 385.2507019043) and (y == 2603.5581054688) and (z == 16.484375) then--Se a coordenada de destino for a especificada, faz o seguinte:
				outputChatBox ( "Jefe: Lleve esta carga al puesto de trabajo en #00FF00Base Aérea Norte#BEBEBE.", thePlayer, 150, 150, 150, true)--Mensagem em cinza do seu chefe dizendo onde o combustível deve ser descarregado, informando o nome do lugar em verde.
			elseif (x == -1328.9475097656) and (y == 2677.6044921875) and (z == 50.0625) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto próximo a #00FF00El Quebrados#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == -1472.0219726563) and (y == 1863.4805908203) and (z == 32.6328125) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto de trabajo en #00FF00Tierra Robada#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == 2115.0383300781) and (y == 931.07739257813) and (z == 10.8203125) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto en Las Venturas, por #00FF00Sul de Come A Lot#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == 2626.677734375) and (y == 1112.5885009766) and (z == 10.8203125) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto al #00FF00Sudeste de Las Venturas#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == 1596.9938964844) and (y == 2199.4328613281) and (z == 10.8203125) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto en #00FF00Las Venturas#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == 2149.7963867188) and (y == 2747.6760253906) and (z == 10.8203125) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto al #00FF00Norte de Las Venturas#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == 2202.0932617188) and (y == 2479.0712890625) and (z == 10.8203125) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto cercano a la #00FF00DP de Las Venturas#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == 1392.2559814453) and (y == 456.00445556641) and (z == 20.055038452148) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto en #00FF00Red County#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == 651.26171875) and (y == -571.50250244141) and (z == 16.319282531738) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto en Red County, por #00FF00Vila Dilimore#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == 1928.0625) and (y == -1791.4871826172) and (z == 13.3828125) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto del #00FF00Centro de Los Santos#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == -89.874992370605) and (y == -1185.2900390625) and (z == 1.8302464485168) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto en #00FF00Flint County#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == -1606.1280517578) and (y == -2714.0939941406) and (z == 48.533473968506) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto en #00FF00Whetstone#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == -2239.8640136719) and (y == -2556.3864746094) and (z == 31.921875) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto en la oficina de #00FF00Vila Angel Pine#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == -1678.4826660156) and (y == 410.40646362305) and (z == 7.1796875) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto cerca de la #00FF00Base Naval#BEBEBE.", thePlayer, 150, 150, 150, true)
			elseif (x == -2405.892578125) and (y == 970.66766357422) and (z == 45.301616668701) then
				outputChatBox ( "Jefe: Lleve esta carga al puesto en #00FF00San Fierro#BEBEBE.", thePlayer, 150, 150, 150, true)
			else
				outputChatBox ( "Jefe: Hay un error grave.", thePlayer, 150, 150, 150, true) --Se isso acontecer, então há algo de errado com o script.
			end
			removeEventHandler ("onTrailerAttach", cargas[thePlayer], warpit)
		end
	end
end

function pickmeup (thePlayer)
    if getElementType (thePlayer) == "player" and isPedInVehicle (thePlayer) then
		local vehicle = getPedOccupiedVehicle (thePlayer)
        if isElement (getVehicleTowedByVehicle (vehicle)) and getVehicleTowedByVehicle (vehicle) == cargas[thePlayer] then
			destroyJob (thePlayer)
			local mx, my, mz = unpack (mposi)
			local mmx, mmy, mmz = unpack (mposii)
			local money = getDistanceBetweenPoints2D (mx, my, mmx, mmy)
			local experience = (getElementData (thePlayer, "Job.exp")+math.floor(money))
			setElementData (thePlayer, "Job.exp", experience)
			
			finalmoney = math.floor (getElementData (thePlayer, "Job.level")*money)
			outputChatBox ("Gerente del puesto: Gracias, aquí está el dinero.", thePlayer, 200, 200, 200, true)
			if finalmoney then
				setTimer (givePlayerMoney, 2000, 1, thePlayer, finalmoney)
				setTimer (outputChatBox, 2000, 1 , "Distancia: "..math.floor(money).." metros.", thePlayer)
				setTimer(outputChatBox, 2000, 1, "Usted recibió $"..finalmoney.."!", thePlayer, 231, 217, 176, true)
				setTimer (function ()
					if isElement (cargas [thePlayer]) then
						destroyElement (cargas [thePlayer])
					end
					loop[thePlayer] = true
					startJob (thePlayer)
				end, 2000, 1)
			end
		else
			outputChatBox ("Gerente del puesto: ¿Dónde está el combustible? Si no hay carga, no hay pago.", thePlayer, 200, 200, 200, true)
		end
	end
end

function destroyJob (thePlayer, seat, jacked)
	if isElement (markers [thePlayer]) then
		destroyElement (markers [thePlayer])
	end
	if isElement (blips [thePlayer]) then
		destroyElement (blips [thePlayer])
	end
end
addCommandHandler ("cargaoff", destroyJob)
addEventHandler ("onVehicleStartExit", getRootElement(), destroyJob)

function killJob (ammo, attacker, weapon, bodypart)
	setTimer (destroyJob, 2000, 1, source)
	if TruckPVeh[source] then
		destroyElement (TruckPVeh[source])
		TruckPVeh[source] = nil
	end
	if (getElementData (source, "working") == "transportador de petróleo") then
		outputChatBox ("Usted finalizó el servicio de Transportador de Petróleo.", source)
		setElementData (source, "working", false)
		if (isElement (cargas[source])) then
			destroyElement (cargas[source])
			loop[source] = true
		end
	end
end
addEventHandler ("onPlayerWasted", getRootElement(), killJob)

addCommandHandler ("reset", function (theStaff, cmd, theResource)
	if theResource == "job-petrolero" then
		if hasObjectPermissionTo (theStaff, "function.setResourceDefaultSetting", false) then
			local metaXML = xmlLoadFile ("meta.xml")
			local settings = xmlFindChild (metaXML, "settings", 0)
			local setting01 = xmlFindChild (settings, "setting", 0)
			local setting02 = xmlFindChild (settings, "setting", 1)

			local valor = xmlNodeGetAttribute (setting01, "value")
			valor = string.gsub(valor, "%p", "")
			if valor == "true" then
				valor = true
			elseif valor == "false" then
				valor = false
			end
			set ("*repairTruck", valor)
			
			local valor = xmlNodeGetAttribute (setting02, "value")
			valor = string.gsub (valor, "%p", "")
			set ("Everyone", valor)

			outputChatBox ("La configuración del recurso '"..theResource.."' se han restaurado al valor predeterminado.", theStaff)
		else
			outputChatBox ("Usted no tiene acceso a este comando.", theStaff, 255, 50, 50)
		end
	end
end)