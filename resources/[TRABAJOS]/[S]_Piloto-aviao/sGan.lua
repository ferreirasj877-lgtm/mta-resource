MarkerSafePilotoDeAviao = createMarker( 1754.39929, -2627.22119, 13.54688, "cylinder", 200, 0, 255, 0, 0)

PilotoDeAviaoPickup = createPickup ( 1919.63525, -2641.47046, 13.54688, 3, 1210)
MarkerPilotoDeAviao = createMarker ( 1919.63525, -2641.47046, 13.54688, "cylinder", 1.2, 255, 255, 255, 0 )
attachElements ( MarkerPilotoDeAviao, PilotoDeAviaoPickup, 0, 0, -1 )
BlipPilotoDeAviao = createBlipAttachedTo ( MarkerPilotoDeAviao, 42 )
setBlipVisibleDistance ( BlipPilotoDeAviao, 150 )

function CancelarSumirPickup ( player )
   cancelEvent()
end
addEventHandler ( "onPickupHit", PilotoDeAviaoPickup, CancelarSumirPickup )

LetraParaMarkers = "k"
cmd1 = "infos"
cmd2 = "profissao"

local HQPilotoDeAviaoBlip = createBlip ( 1919.63525, -2641.47046, 13.54688 )
setElementVisibleTo ( HQPilotoDeAviaoBlip, root, false )

--------------------------------------------------------------------

function VerificarBlipEmprego(player)
  if player then
  acc = getPlayerAccount ( player )
  if isGuestAccount ( acc ) then return end
  setElementVisibleTo ( HQPilotoDeAviaoBlip, player, false )
  end
end

setTimer(
function()
	for i, pl in pairs(getElementsByType("player")) do
		if pl ~= (false or nil) then
		    if getElementData ( pl, "Emprego" ) == "Piloto de Aviao" then return end
			   VerificarBlipEmprego(pl)
		end
	end
end,
3000,0)

--------------------------------------------------------------------

function ComandoHQ ( source )
    if getElementData ( source, "Emprego" ) == "Piloto de Aviao" then
	if isElementVisibleTo ( HQPilotoDeAviaoBlip, source ) then
	setElementVisibleTo ( HQPilotoDeAviaoBlip, source, false )
	exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Desmarcado do Mapa!", "info")
	else
	setElementVisibleTo ( HQPilotoDeAviaoBlip, source, true )
	exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Marcado no Mapa!", "info")
end
end	
end    
addCommandHandler ( cmd1, ComandoHQ )

--------------------------------------------------------------------

function AceitarEmprego02 (source)
exports.Scripts_OnMarkerMsgs_:delete(source)
unbindKey ( source, LetraParaMarkers, "down", AceitarEmprego02 )
if getElementData ( source, "AirNew>Encaminhamento" ) == "Piloto de Aviao" then
setElementData ( source, "AirNew>Encaminhamento", false )
setElementData ( source, "Emprego", "Piloto de Aviao" )
exports.YM_DxMessages:addBox(source, "Você Agora Trabalha de Piloto de Avião, Para Mais Informações Digite ( /Profissao )", "success")
else
exports.YM_DxMessages:addBox(source, "Você Precisa Estar Encaminhado da Agencia de Empregos para Trabalhar neste Local!", "error")
end
end

function RecusarEmprego02 (source)
exports.Scripts_OnMarkerMsgs_:delete(source)
unbindKey ( source, LetraParaMarkers, "down", RecusarEmprego02 )
if isElementVisibleTo ( HQPilotoDeAviaoBlip, source ) then
setElementVisibleTo ( HQPilotoDeAviaoBlip, source, false )
end
removeElementData ( source, "Emprego", "Piloto de Aviao" )
exports.YM_DxMessages:addBox(source, "Você se Demitiu do Emprego de Piloto de Avião com Sucesso!", "warning")
end

--------------------------------------------------------------------

function ComandosProf ( ThePlayer )
if getElementData ( ThePlayer, "Emprego" ) == "Piloto de Aviao" then
playSoundFrontEnd ( ThePlayer, 43 )
outputChatBox ( "#F9A631~~~~~~~~~~~~~~~~~~~~~~~~~~~~ #F96031Profissão #F9A631~~~~~~~~~~~~~~~~~~~~~~~~~~~~", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F96031» #BEE09AComandos da Profissão de Piloto de Avião", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F96031» #55D444/infos #ffffff- #9ABDE0Para Marcar / Desmarcar o seu Local de Trabalho", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F96031» #55D444/rotas #ffffff- #9ABDE0Abre a Lista de Rotas Disponiveis Para Trabalhar", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F96031» #FFD700Entre no Avião e Digite /rotas Selecione uma Rota e Voe Até o Local Selecionado!", ThePlayer, 255, 255, 255, true )
outputChatBox ( "#F9A631~~~~~~~~~~~~~~~~~~~~~~~~~~~~ #F96031Profissão #F9A631~~~~~~~~~~~~~~~~~~~~~~~~~~~~", ThePlayer, 255, 255, 255, true )
end
end
addCommandHandler(cmd2, ComandosProf )

--------------------------------------------------------------------

function emarker(marker,md) 
	if (md) then
	  if isPedInVehicle ( source ) then return end
		if marker == MarkerPilotoDeAviao then
		    if getElementData ( source, "Emprego" ) == "Piloto de Aviao" then
			exports.Scripts_OnMarkerMsgs_:create(source,"Aperte 'K' Para se Demitir do Emprego de Piloto de Avião")
			bindKey ( source, LetraParaMarkers, "down", RecusarEmprego02 )
		else
			exports.Scripts_OnMarkerMsgs_:create(source,"Aperte 'K' Para Aceitar o Emprego de Piloto de Avião")
			bindKey ( source, LetraParaMarkers, "down", AceitarEmprego02 )
		end
	 end
  end	
end
addEventHandler("onPlayerMarkerHit",getRootElement(),emarker)

function lmarker(marker,md)
	if (md) then
		if marker == MarkerPilotoDeAviao then
			exports.Scripts_OnMarkerMsgs_:delete(source)			
			unbindKey ( source, LetraParaMarkers, "down", AceitarEmprego02 )
			unbindKey ( source, LetraParaMarkers, "down", RecusarEmprego02 )
		end
	end
end
addEventHandler("onPlayerMarkerLeave",getRootElement(),lmarker)

function CriarVeiculosComData ()
VeiculosComDataPilotoDeAviao = {
createVehicle(519, 1890.05371, -2626.72144, 14.54688, 0, 0, 0 ),
createVehicle(519, 1822.48035, -2626.72144, 14.54688, 0, 0, 0 ),
createVehicle(519, 1753.90466, -2626.72144, 14.54688, 0, 0, 0 ),
createVehicle(519, 1683.26917, -2626.72144, 14.54688, 0, 0, 0 ),
createVehicle(519, 1617.56067, -2626.72144, 14.54688, 0, 0, 0 ),
}

for i, veh in ipairs(VeiculosComDataPilotoDeAviao) do
setElementData ( veh, "Emprego", "Piloto de Aviao" )
setVehicleDamageProof(veh,true)
setVehicleColor( veh, 0, 0, 0 )
setVehiclePlateText ( veh, "RPGAMING" )
addEventHandler("onVehicleStartEnter", veh, VerificarEmprego )
--addEventHandler("onVehicleExit", veh, SairDoVeiculosComData )
local tx, ty, tz = getElementPosition(veh)
local rx, ry, rz = getElementRotation(veh)
setVehicleRespawnPosition(veh, tx, ty, tz, rx, ry, rz)
end
end
addEventHandler("onResourceStart", resourceRoot, CriarVeiculosComData )

function VerificarEmprego (thePlayer, seat)
local Jogador = getElementData(thePlayer, "Emprego" )
if seat == 0 then
    if Jogador == "Piloto de Aviao" then	
	else
    cancelEvent()
    exports.YM_DxMessages:addBox(thePlayer, "Esse Veiculo é Exclusivo dos Pilotos de Aviões!", "error")
    end
  end
end

--[[function SairDoVeiculosComData ()
local veh = source
setTimer(function()
  if getVehicleOccupant(veh) == false then
respawnVehicle(veh)
end
end, 30000, 1)
end
addEventHandler ( "onPlayerQuit", getRootElement(), SairDoVeiculosComData ) --]]

--------------------------------------------------------------------

local rElement = getRootElement() 
  
function respawnVehicles(player, seconds)
    for i, veh in ipairs(VeiculosComDataPilotoDeAviao) do
        if isEmpty( veh ) then 
                respawnVehicle ( veh ) 
            end 
        end 
    end
setTimer(respawnVehicles, 60000,0)

function isEmpty( vehicle ) 
    local passengers = getVehicleMaxPassengers( vehicle ) 
    if type( passengers ) == 'number' then 
        for seat = 0, passengers do 
            if getVehicleOccupant( vehicle, seat ) then 
                return false 
            end 
        end 
    end 
    return true 
end

--------------------------------------------------------------------

atualrotnumberBUSPilotoDeAviao = {}
ppcikBUSPilotoDeAviao = {}
blips = {}

rotasBUSPilotoDeAviao = {
	["Los Santos até San Fierro - $40000"] = {
		{-1646.35962, -153.78372, 14.14844},
	},
	["Los Santos até Las Venturas - $25000"] = {
	    {1478.35193, 1805.50806, 10.81250},
	},
	["Los Santos até areia - $80000"] = {
		{339.21030, 2502.64795, 16.48438},
	},
}

pay = {
	["Los Santos até Las Venturas - $25000"] = 25000,
	["Los Santos até San Fierro - $40000"] = 40000,
	["Los Santos até areia - $80000"] = 80000,
}

function ifPlayerEnterOnMarker(markerHit,matchingDimension)
	if isPedInVehicle(source) then
		if markerHit == ppcikBUSPilotoDeAviao[source] then
			if (matchingDimension) then
				if isElement(ppcikBUSPilotoDeAviao[source]) then
					local rname = getElementData(source,"rtnameBUSPilotoDeAviao") or nil
					if rname == nil then return end
					destroyElement(ppcikBUSPilotoDeAviao[source])
					triggerClientEvent(source,"AirNew>JOBPilotoDeAviao>blips<Client",source,false)
					local vh = getPedOccupiedVehicle(source)
					
					toggleAllControls ( source, false )
					setControlState ( source, "handbrake", true )
					
					if atualrotnumberBUSPilotoDeAviao[source] <= #rotasBUSPilotoDeAviao[rname] then
					    exports.YM_DxMessages:addBox(source, "Desembarcando Passageiros... Aguarde 5 Segundos!", "info")
						setTimer(gerarrota,5000,1,source)
						--setTimer(function(source) exports.Scripts_Dxmessages:outputDx(source, "Todos os Passageiros Embarcaram. Siga Para o Proximo Checkpoint!", "success") end,5000,1,source)
					elseif atualrotnumberBUSPilotoDeAviao[source] == #rotasBUSPilotoDeAviao[rname]+1 then
						setElementData(source,"rtnameBUSPilotoDeAviao",rname)
						atualrotnumberBUSPilotoDeAviao[source] = 1
						local rec = pay[rname]
						givePlayerMoney(source,tonumber(rec))	
						local vh = getPedOccupiedVehicle(source)
						setTimer(function(source) exports.YM_DxMessages:addBox(source, "Você Recebeu um Valor de $"..rec.." Por Finalizar a Rota!", "success") end,5000,1,source)
						
						setElementData ( source, "AirNewSCR_LiberarXP", "Sim" )
						
						setTimer(function(source) toggleAllControls ( source, true ) end, 5000,1, source )
						setTimer(function(source) setControlState ( source, "handbrake", false ) end, 5000,1, source )
						setElementData(source,"rtnameBUSPilotoDeAviao",nil)	
					end

					
				end

			end	
		end
	end
end
addEventHandler("onPlayerMarkerHit",getRootElement(),ifPlayerEnterOnMarker)

--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

function pickjobonbusBUS(source)
	if not isElement(source) then return end
	local im = isPedInVehicle(source)
	if im == false then return end	
	local job = getElementData(source,"Emprego") or false
	if job == "Piloto de Aviao" then
	local vh = getPedOccupiedVehicle(source)
	if isElement(vh) then
		local x,y = getElementPosition(vh)
		local x1,y1 = getElementPosition(source)
		local dist = getDistanceBetweenPoints2D(x,y,x1,y1)
		local isMarkerSafePilotoDeAviao = isElementWithinMarker(vh,MarkerSafePilotoDeAviao)
		local id = getElementModel(vh)
		local seat = getPedOccupiedVehicleSeat(source)
		if dist > 0 then return end
		if id == 519 then		
			if seat == 0 then
				if isMarkerSafePilotoDeAviao == false then return end
				triggerClientEvent(source,"AirNew>JOBPilotoDeAviao>AbrirPainel<Client",source,rotasBUSPilotoDeAviao)
			end
		end
	end
end
end
addCommandHandler("rotas",pickjobonbusBUS)

function receivert(source,rotaname)
	if isElement(ppcikBUSPilotoDeAviao[source]) then
		destroyElement(ppcikBUSPilotoDeAviao[source])
	end	
	triggerClientEvent(source,"AirNew>JOBPilotoDeAviao>blips<Client",source,false)
	setElementData(source,"rtnameBUSPilotoDeAviao",rotaname)
	atualrotnumberBUSPilotoDeAviao[source] = 1
	gerarrota(source)
end
addEvent("AirNew>request>Startrota>Server>PilotoDeAviao", true)
addEventHandler("AirNew>request>Startrota>Server>PilotoDeAviao",getRootElement(), receivert)

function gerarrota(source)
	local rname = getElementData(source,"rtnameBUSPilotoDeAviao") or nil
	if rname == nil then return end
	if not isElement(ppcikBUSPilotoDeAviao[source]) and isPedInVehicle(source) then
		local vh = getPedOccupiedVehicle(source)
		toggleAllControls ( source, true )
		setControlState ( source, "handbrake", false )
		local id = tonumber(atualrotnumberBUSPilotoDeAviao[source]) or nil
		local x,y,z = rotasBUSPilotoDeAviao[rname][id][1],rotasBUSPilotoDeAviao[rname][id][2],rotasBUSPilotoDeAviao[rname][id][3]
		ppcikBUSPilotoDeAviao[source] = createMarker (x, y,z, "checkpoint", 4, 255, 0, 0, 50,source)
		triggerClientEvent(source,"AirNew>JOBPilotoDeAviao>blips<Client",source,true,x,y,z)
		atualrotnumberBUSPilotoDeAviao[source] = id+1
	end
end

function sair ( quitType )
	if isElement(ppcikBUSPilotoDeAviao[source]) then
		destroyElement(ppcikBUSPilotoDeAviao[source])
	end
end
addEventHandler ( "onPlayerQuit", getRootElement(), sair )

function SairDoOnibus ( thePlayer, seat, jacked )
   local rname = getElementData(thePlayer,"rtnameBUSPilotoDeAviao") or nil
   if rname == nil then return end
   canceljobtimer (thePlayer)
   exports.YM_DxMessages:addBox(thePlayer, "Você Saiu do Avião e Sua Rota foi Cancelada!", "warning")
end
addEventHandler ( "onVehicleExit", getRootElement(), SairDoOnibus )

function canceljobtimer(source)
	if isElement(ppcikBUSPilotoDeAviao[source]) then
		destroyElement(ppcikBUSPilotoDeAviao[source])
	end	
	triggerClientEvent(source,"AirNew>JOBPilotoDeAviao>blips<Client",source,false)	
	atualrotnumberBUSPilotoDeAviao[source] = 1
	setElementData(source,"rtnameBUSPilotoDeAviao",nil)	
end

function canceljobdeath()
	local job = getElementData(source,"Emprego") or false
	if job ~= "Piloto de Aviao" then return end
	local rname = getElementData(source,"rtnameBUSPilotoDeAviao") or nil
	if rname == nil then return end
	canceljobtimer(source)
	exports.YM_DxMessages:addBox(source, "Você Morreu e Sua Rota foi Cancelada!", "warning")
end	
addEventHandler( "onPlayerWasted", getRootElement( ),canceljobdeath)