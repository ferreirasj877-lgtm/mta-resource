--[[



 ################################################
 #                                              #
 #              Script Criado Por               #
 #           FACEBOOK.COM/AIRNEWSCR             #
 #                                              #
 #                                              #
 ################################################



--]]

--------------------------------------------------------------------

PetroleiroPickup = createPickup ( 283.75128, 1432.13159, 10.79398, 3, 1210)
MarkerPetroleiro = createMarker ( 283.75128, 1432.13159, 10.79398, "cylinder", 1.2, 255, 255, 255, 0 )
attachElements ( MarkerPetroleiro, PetroleiroPickup, 0, 0, -1 )
BlipPetroleiro = createBlipAttachedTo ( MarkerPetroleiro, 42 )
setBlipVisibleDistance ( BlipPetroleiro, 150 )

safe = createMarker ( 192.2998046875, 1400.599609375, 9, "cylinder", 11, 0, 255, 0, 0)

function CancelarSumirPickup ( player )
   cancelEvent()
end
addEventHandler ( "onPickupHit", PetroleiroPickup, CancelarSumirPickup )

--------------------------------------------------------------------

LetraParaMarkers = "k"
cmd1 = "infos"
cmd2 = "profissao"

--------------------------------------------------------------------

local HQPetroleiroBlip = createBlip ( 270.59879, 1409.27441, 10.46635 )
setElementVisibleTo ( HQPetroleiroBlip, root, false )

--------------------------------------------------------------------

function VerificarBlipEmprego(player)
  if player then
  acc = getPlayerAccount ( player )
  if isGuestAccount ( acc ) then return end
  setElementVisibleTo ( HQPetroleiroBlip, player, false )
  end
end

setTimer(
function()
	for i, pl in pairs(getElementsByType("player")) do
		if pl ~= (false or nil) then
		    if getElementData ( pl, "Emprego" ) == "Petroleiro" then return end
			   VerificarBlipEmprego(pl)
		end
	end
end,
3000,0)

--------------------------------------------------------------------

function ComandoHQ ( source )
    if getElementData ( source, "Emprego" ) == "Petroleiro" then
	if isElementVisibleTo ( HQPetroleiroBlip, source ) then
	setElementVisibleTo ( HQPetroleiroBlip, source, false )
	exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Desmarcado do Mapa!", "info")
	else
	setElementVisibleTo ( HQPetroleiroBlip, source, true )
	exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Marcado no Mapa!", "info")
end
end	
end    
addCommandHandler ( cmd1, ComandoHQ )

--------------------------------------------------------------------

function AceitarEmprego02 (source)
exports.Scripts_OnMarkerMsgs_:delete(source)
unbindKey ( source, LetraParaMarkers, "down", AceitarEmprego02 )
if getElementData ( source, "AirNew>Encaminhamento" ) == "Petroleiro" then
setElementData ( source, "AirNew>Encaminhamento", false )
setElementData ( source, "Emprego", "Petroleiro" )
exports.YM_DxMessages:addBox(source, "Você Agora Trabalha de Petroleiro, Para Mais Informações Digite ( /Profissao )", "success")
else
exports.YM_DxMessages:addBox(source, "Você Precisa Estar Encaminhado da Agencia de Empregos para Trabalhar neste Local!", "error")
end
end

function RecusarEmprego02 (source)
exports.Scripts_OnMarkerMsgs_:delete(source)
unbindKey ( source, LetraParaMarkers, "down", RecusarEmprego02 )
if isElementVisibleTo ( HQPetroleiroBlip, source ) then
setElementVisibleTo ( HQPetroleiroBlip, source, false )
end
removeElementData ( source, "Emprego", "Petroleiro" )
exports.YM_DxMessages:addBox(source, "Você se Demitiu do Emprego de Petroleiro com Sucesso!", "warning")
end

--------------------------------------------------------------------

function ComandosProf ( ThePlayer )
if getElementData ( ThePlayer, "Emprego" ) == "Petroleiro" then
playSoundFrontEnd ( ThePlayer, 43 )
outputChatBox ( "#F9A631~~~~~~~~~~~~~~~~~~~~~~~~~~~~ #F96031Profissão #F9A631~~~~~~~~~~~~~~~~~~~~~~~~~~~~", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F96031» #BEE09AComandos da Profissão de Petroleiro", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F96031» #55D444/hq #ffffff- #9ABDE0Para Marcar / Desmarcar o seu Local de Trabalho", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F96031» #FFD700Entre no Caminhão e Dirija até a Area de Carregamento", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F96031» #FFD700Na Area de Carregamento Aperte a Letra 'K' Para Carregar!", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F9A631~~~~~~~~~~~~~~~~~~~~~~~~~~~~ #F96031Profissão #F9A631~~~~~~~~~~~~~~~~~~~~~~~~~~~~", ThePlayer, 255, 255, 255, true )
end
end
addCommandHandler(cmd2, ComandosProf )

--------------------------------------------------------------------

function emarker(marker,md) 
	if (md) then
	  if not isPedInVehicle ( source ) then
		if marker == MarkerPetroleiro then
		    if getElementData ( source, "Emprego" ) == "Petroleiro" then
			exports.Scripts_OnMarkerMsgs_:create(source,"Aperte 'K' Para se Demitir do Emprego de Petroleiro")
			bindKey ( source, LetraParaMarkers, "down", RecusarEmprego02 )
		else
			exports.Scripts_OnMarkerMsgs_:create(source,"Aperte 'K' Para Aceitar o Emprego de Petroleiro")
			bindKey ( source, LetraParaMarkers, "down", AceitarEmprego02 )
		end
		end
		end
		local seat = getPedOccupiedVehicleSeat ( source )
	    if seat == 0 then
		if marker == safe then
			bindKey ( source, LetraParaMarkers, "down", pickjobonbus )
			exports.Scripts_OnMarkerMsgs_:create(source,"Aperte 'K' Para Carregar o Seu Caminhão")
		end
		if marker == ppcik[source] then
			bindKey ( source, LetraParaMarkers, "down", ifPlayerEnterOnMarker )
			exports.Scripts_OnMarkerMsgs_:create(source,"Aperte 'K' Para Descarregar o Seu Caminhão")
        end
	  end
  end	
end
addEventHandler("onPlayerMarkerHit",getRootElement(),emarker)

function lmarker(marker,md)
	if (md) then
		if marker == MarkerPetroleiro then
			exports.Scripts_OnMarkerMsgs_:delete(source)			
			unbindKey ( source, LetraParaMarkers, "down", AceitarEmprego02 )
			unbindKey ( source, LetraParaMarkers, "down", RecusarEmprego02 )
		end
		if marker == safe then
			unbindKey ( source, LetraParaMarkers, "down", pickjobonbus )
			exports.Scripts_OnMarkerMsgs_:delete(source)
		end
		if marker == ppcik[source] then
			unbindKey ( source, LetraParaMarkers, "down", ifPlayerEnterOnMarker )
			exports.Scripts_OnMarkerMsgs_:delete(source)
		end
	end
end
addEventHandler("onPlayerMarkerLeave",getRootElement(),lmarker)

--------------------------------------------------------------------

atualrotnumber = {}
ppcik = {}
blips = {}

--------------------------------------------------------------------

rotas = {
	["Posto de Fort Carson - $350"] = {
		{70.36392, 1218.65625, 18.81190},
	},
	["Posto de Bone County - $720"] = {
		{612.14429, 1695.00281, 6.99219},
	},
	["Posto de Tierra Robada - $1600"] = {
	    {-1477.12805, 1863.58386, 32.63281},
	},
	["Posto de Tierra Robada II - $1800"] = {
	    {-1328.97241, 2672.06689, 50.06250},
	},
	["Posto de Redsands West - $2000"] = {
	    {1595.82605, 2198.85205, 10.82031},
	},
	["Posto de Spinybed - $2100"] = {
	    {2147.65674, 2747.65161, 10.82031},
	},
	["Posto de The Emerald Isle - $2300"] = {
	    {2202.37598, 2474.13965, 10.82031},
	},
	["Posto de Las Venturas - $2400"] = {
	    {2639.75928, 1106.16931, 10.82031},
	},
	["Posto de Las Venturas II - $2470"] = {
	    {2115.28882, 920.22015, 10.82031},
	},
	["Posto de Montgomery - $2580"] = {
	    {1382.29285, 460.14056, 20.34520},
	},
	["Posto de Dillimore - $2680"] = {
	    {654.96869, -559.74841, 16.50149},
	},
	["Posto de Temple - $2730"] = {
	    {1004.65613, -936.75317, 42.32813},
	},
	["Posto de Idlewood - $2800"] = {
	    {1942.37158, -1772.88501, 13.64063},
	},
	["Posto de Flint County - $2850"] = {
	    {-93.53500, -1174.47327, 2.28485},
	},
	["Posto de Whetstone - $2900"] = {
	    {-1605.74585, -2714.55273, 48.53347},
	},
	["Posto de Angel Pine - $2950"] = {
	    {-2244.26880, -2561.07104, 31.92188},
	},
	["Posto de Juniper Hallow - $3000"] = {
	    {-2410.03662, 976.18658, 45.42539},
	},
	["Posto de Easter Basin - $3500"] = {
	    {-1675.65918, 413.23929, 7.17969},
	},
}

--------------------------------------------------------------------

pay={["Posto de Fort Carson - $350"] = 350,
     ["Posto de Bone County - $720"] = 720,
	 ["Posto de Tierra Robada - $1600"] = 1600,
	 ["Posto de Tierra Robada II - $1800"] = 1800,
	 ["Posto de Redsands West - $2000"] = 2000,
	 ["Posto de Spinybed - $2100"] = 2100,
	 ["Posto de The Emerald Isle - $2300"] = 2300,
	 ["Posto de Las Venturas - $2400"] = 2400,
	 ["Posto de Las Venturas II - $2470"] = 2470,
	 ["Posto de Montgomery - $2580"] = 2580,
	 ["Posto de Dillimore - $2680"] = 2680,
	 ["Posto de Temple - $2730"] = 2730,
	 ["Posto de Idlewood - $2800"] = 2800,
	 ["Posto de Flint County - $2850"] = 2850,
	 ["Posto de Whetstone - $2900"] = 2900,
	 ["Posto de Angel Pine - $2950"] = 2950,
	 ["Posto de Juniper Hallow - $3000"] = 3000,
	 ["Posto de Easter Basin - $3500"] = 3500,
}

--------------------------------------------------------------------

function receivert(source,rotaname)
 if isElement(ppcik[source]) then
  destroyElement(ppcik[source])
 end	
 triggerClientEvent(source,"JOBUS>blips<Client",source,false)
 setElementData(source,"rtname",rotaname)
 atualrotnumber[source] = 1
 gerarrota(source)
end
addEvent("request>Startrota>Server", true)
addEventHandler("request>Startrota>Server",getRootElement(), receivert)

--------------------------------------------------------------------

function ifPlayerEnterOnMarker ( source )
if isPedInVehicle(source) then
    if not isElementWithinMarker(source, ppcik[source]) then return end
		if isElement(ppcik[source]) then
		local vh = getPedOccupiedVehicle(source)
		local id = getElementModel(vh)
			if id == 514 then
			    if ( getVehicleTowedByVehicle ( vh ) == CargaPet[source] ) then
			    local rname = getElementData(source,"rtname") or nil
			        if rname == nil then return end
				    destroyElement(ppcik[source])
				    triggerClientEvent(source,"JOBUS>blips<Client",source,false)		
				        if atualrotnumber[source] <= #rotas[rname] then
					    gerarrota(source)
				            elseif atualrotnumber[source] == #rotas[rname]+1 then
					        setElementData(source,"rtname",rname)
					        atualrotnumber[source] = 1
					        local rec = pay[rname]
					        givePlayerMoney(source,tonumber(rec))	
					        local vh = getPedOccupiedVehicle(source)
					        destroyElement ( CargaPet[source] )	
					        setElementData(source,"rtname",nil)
							exports.YM_DxMessages:addBox(source, "Sua Carreta foi Descarregada, e Você Recebeu $"..rec.." Pelo Serviço!", "success")
							
							setElementData ( source, "AirNewSCR_LiberarXP", "Sim" )
							
							unbindKey ( source, LetraParaMarkers, "down", ifPlayerEnterOnMarker )
			                exports.Scripts_OnMarkerMsgs_:delete(source)
							
				        end
	            else
				exports.YM_DxMessages:addBox(source, "Você Não pode Descarregar seu Caminhão sem Sua Carga!", "error")
                end
            end
        end
    end
end

--------------------------------------------------------------------

function pickjobonbus(source)
	if not isElement(source) then return end
	
	local im = isPedInVehicle(source)
	if im == false then return end	
	
	local job = getElementData(source,"Emprego") or false
	if job == false or job == nil then
	exports.YM_DxMessages:addBox(source, "Você Não é um Petroleiro, Portanto não Podera usar Esse Comando!", "error") return end
	if job == "Petroleiro" then
	
	local vh = getPedOccupiedVehicle(source)
	if isElement(vh) then
	local x,y = getElementPosition(vh)
	local x1,y1 = getElementPosition(source)
	local dist = getDistanceBetweenPoints2D(x,y,x1,y1)
	local issafe = isElementWithinMarker(vh,safe)
	local id = getElementModel(vh)
	local seat = getPedOccupiedVehicleSeat(source)
		if dist > 0 then return end
		    if id == 514 then		
			    if seat == 0 then
		        local speedX, speedY, speedZ = getElementVelocity ( vh  )
	            local actualSpeed = (speedX^2 + speedY^2 + speedZ^2)^(0.5) 
	            local KMH = math.floor(actualSpeed*180)
			        if KMH >= 1 then
					exports.YM_DxMessages:addBox(source, "Pare o Caminhão Para Poder Carregar!", "warning") return end
				        if issafe == false then return end
			            
						unbindKey ( source, LetraParaMarkers, "down", pickjobonbus )
			            exports.Scripts_OnMarkerMsgs_:delete(source)
				        
						triggerClientEvent(source,"JOBUS>AbrirPainel<Client",source,rotas)
                end
            end
        end
    end
end

--------------------------------------------------------------------

--[[function setPlayerBlipColor( thePlayer , r, g, b ,a) 
	if not a then
	a = 255
	end
    local blips = getElementsByType( "blip" ) 
	
    for k, theBlip in ipairs( blips ) do 
    if getElementAttachedTo( theBlip ) == thePlayer then 
    setBlipColor ( theBlip, r, g, b ,a )
    end 
    end 
end --]]

CargaPet = {}

function gerarrota(source)
	
	local rname = getElementData(source,"rtname") or nil
	if rname == nil then return end
	
	if not isElement(ppcik[source]) and isPedInVehicle(source) then
	
	local vh = getPedOccupiedVehicle(source)
	local id = tonumber(atualrotnumber[source])
	local x,y,z = rotas[rname][id][1],rotas[rname][id][2],rotas[rname][id][3]
	
	ppcik[source] = createMarker (x, y,z, "checkpoint", 5, 255, 0, 0, 50,source)
	triggerClientEvent(source,"JOBUS>blips<Client",source,true,x,y,z)
	atualrotnumber[source] = id+1
		
	local vh = getPedOccupiedVehicle(source)
	local xe,ye,ze = getElementPosition ( source )
	
	if CargaPet[source] and isElement( CargaPet[source] ) then
	destroyElement ( CargaPet[source] )
	CargaPet[source] = nil
	end
	
	CargaPet[source] = createVehicle ( 584, xe,ye,ze +15 )
	setTimer ( attachTrailerToVehicle, 50, 1, vh, CargaPet[source] )
	setTimer ( attachTrailerToVehicle, 1000, 1, vh, CargaPet[source] )
	setTimer ( attachTrailerToVehicle, 5000, 1, vh, CargaPet[source] )
	
	exports.YM_DxMessages:addBox(source, "Sua Carreta foi Carregada, Siga o Icone Marcado no Mapa Para Descarregar sua Carga!", "info")
	
end
end

--------------------------------------------------------------------

function sair ( quitType )
 if isElement(ppcik[source]) then
  destroyElement(ppcik[source])
 end
 if isElement( CargaPet[source] ) then
  destroyElement ( CargaPet[source] )
 end
end
addEventHandler ( "onPlayerQuit", getRootElement(), sair )

--------------------------------------------------------------------

function removeHelmetOnExit ( thePlayer, seat, jacked )
	local job = getElementData(thePlayer,"Emprego") or false
	if job ~= "Petroleiro" then return end
	local rname = getElementData(thePlayer,"rtname") or nil
	if rname == nil then return end
    if ( getElementModel ( source ) == 514 ) then 
    canceljobtimer (thePlayer)
    end
end
addEventHandler ( "onVehicleExit", getRootElement(), removeHelmetOnExit )

--------------------------------------------------------------------

function SairDoCaminhao ( thePlayer, seat, jacked )
   local rname = getElementData(thePlayer,"rtname") or nil
   if rname == nil then return end
   canceljobtimer (thePlayer)
   exports.YM_DxMessages:addBox(thePlayer, "Você Saiu do Caminhão e Sua Carga foi Destruida!", "warning")
end
addEventHandler ( "onVehicleExit", getRootElement(), SairDoCaminhao )

--------------------------------------------------------------------
   
function canceljobtimer(source)
 if isElement(ppcik[source]) then
  destroyElement(ppcik[source])
 end	
 triggerClientEvent(source,"JOBUS>blips<Client",source,false)	
 atualrotnumber[source] = 1
 setElementData(source,"rtname",nil)
 if isElement( CargaPet[source] ) then
  destroyElement ( CargaPet[source] )
 end
end

--------------------------------------------------------------------

function canceljobdeath()
	local job = getElementData(source,"Emprego") or false
	if job ~= "Petroleiro" then return end
	local rname = getElementData(source,"rtname") or nil
	if rname == nil then return end
	canceljobtimer(source)
	DestruirPetroleiroVeiculo(source)
	exports.YM_DxMessages:addBox(source, "Você Morreu e Sua Carga foi Destruida!", "warning")
	end
addEventHandler( "onPlayerWasted", getRootElement( ),canceljobdeath)

--------------------------------------------------------------------

local vehiclesToSpawn =
{
	{ 514, 282.71198, 1389.41418, 11.35385, 90 },
	{ 514, 282.71198, 1384.41418-3, 11.35385, 90 },
	{ 514, 282.71198, 1379.41418-6, 11.35385, 90 },
}

local vehicleDestroyTimers = {}
local playerVehicles = {}

local function destroyPlayerVehicles()
	local vehicles = playerVehicles[source]
	for _,vehicle in ipairs(vehicles) do
		if isElement(vehicle) then
			destroyElement(vehicle)
		end
	end
	playerVehicles[source] = nil
end

local function onEnter(player)
	local t = tonumber(get("vehicleRespawnTime")) or 60000
	source.damageProof = false
	source.frozen = false
	local vehicledata = vehiclesToSpawn[source]
	setTimer(createNewVehicle,(t > 50 and t or 50),1,vehicledata)
	vehiclesToSpawn[source] = nil
	if not playerVehicles[player] then
		playerVehicles[player] = {}
		addEventHandler("onPlayerQuit",player,destroyPlayerVehicles)
	end
	table.insert(playerVehicles[player],source)
	removeEventHandler("onVehicleEnter",source,onEnter)
end

local function destroyVehicle(vehicle)
	if vehicle and isElement(vehicle) and getElementType(vehicle) == "vehicle" then
		destroyElement(vehicle)
	end
end

local function destroyTimer()
	if vehicleDestroyTimers[source] and isTimer(vehicleDestroyTimers[source]) then killTimer(vehicleDestroyTimers[source]) end
	removeEventHandler("onVehicleEnter",source,destroyTimer)
end

local function onExit()
	local t = tonumber(get("vehicleExpireTime")) or 600000
	vehicleDestroyTimers[source] = setTimer(destroyVehicle,(t > 50 and t or 50),1,source)
	addEventHandler("onVehicleEnter",source,destroyTimer)
end

function VerificarEmprego ( thePlayer, seat )
    local Jogador = getElementData ( thePlayer, "Emprego" )
    if seat == 0 then
        if Jogador == "Petroleiro" then
		    -- Entra no Veiculo (OK!)
		else
            cancelEvent ( )
            exports.YM_DxMessages:addBox ( thePlayer, "Veiculo Exclusivo de Profissão!", "error" )
		end
    end
end

function createNewVehicle(vehicledata)
	local m,x,y,z,r = unpack(vehicledata)
	local vehicle = Vehicle(m,x,y,z,0,0,r)
	vehicle.damageProof = true
	vehicle.frozen = true
	vehiclesToSpawn[vehicle] = vehicledata
	addEventHandler("onVehicleEnter",vehicle,onEnter)
	addEventHandler("onVehicleExit",vehicle,onExit)
	addEventHandler("onVehicleStartEnter",vehicle,VerificarEmprego )
end

local function initScript()
	for _,vehicledata in ipairs(vehiclesToSpawn) do createNewVehicle(vehicledata) end
end
addEventHandler("onResourceStart",resourceRoot,initScript)