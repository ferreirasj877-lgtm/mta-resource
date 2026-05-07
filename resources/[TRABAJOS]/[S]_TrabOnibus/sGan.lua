trab2 = createMarker ( 1449.7485351563,-2287.5083007813,12.546875 , "cylinder", 1.5, 255,140,0, 255)

--blip = createBlipAttachedTo(trab2, 42, 3, 255, 0, 0, 255, 0, 65535)

entregartrab2 = createMarker ( 1627.8881835938,-2321.9890136719,13.3828125 , "checkpoint", 5, 255,140,0, 255)
setElementVisibleTo ( entregartrab2, root, false )

entregarparte2 = createMarker ( -2249.4982910156,2327.0158691406,4.8125 , "checkpoint", 3, 255,140,0, 255)
setElementVisibleTo ( entregarparte2, root, false )

bliptparte2 = createBlipAttachedTo(entregarparte2, 53, 3, 255, 0, 0, 255, 0, 65535, source)
setElementVisibleTo ( bliptparte2, root, false )

bliptrab2 = createBlipAttachedTo(entregartrab2, 53, 3, 255, 0, 0, 255, 0, 65535, source)
setElementVisibleTo ( bliptrab2, root, false )

--local Blip_Emprego = createBlip( 1449.7485351563,-2287.5083007813,12.546875 )
--setBlipVisibleDistance(Blip_Emprego, 150)
 --[[
         ><><><><><><><><><><><><><><><><><><><><
         ><             Infos Trab             ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
local Blip_Marcar = createBlipAttachedTo( trab2)
setElementVisibleTo ( Blip_Marcar, root, false )
function Infos_Emprego ( source )
	local Emprego = getElementData ( source, "Emprego" )
	if Emprego == "Onibus" then
		if isElementVisibleTo ( Blip_Marcar, source ) then
			setElementVisibleTo ( Blip_Marcar, source, false )
			exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Desmarcado do Mapa","info")
		else
			setElementVisibleTo ( Blip_Marcar, source, true )
			exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Marcado no Mapa","success")
		end
	end	
end    
addCommandHandler ( "infos", Infos_Emprego )

function msg (source)
exports.YM_DxMessages:addBox(source,'[Trabalho ] Digite /aceitartrab para aceitar o trabalho de motorista de onibus',"info")
end
addEventHandler( "onMarkerHit", trab2, msg )


veh = {}
function pegartrab ( source )
if isElementWithinMarker (source, trab2 ) then
local Encaminhamento = getElementData ( source, "Emprego" )
if Encaminhamento == "Onibus" then
if veh[source] and isElement( veh[source] ) then destroyElement(veh[source] )
 veh[source] = nil
 end
 local x,y,z = getElementPosition(source)
 veh[source] = createVehicle(431 ,1550.1964111328,-2236.6333007813,13.546875)
 warpPedIntoVehicle (source,veh[source])
setPedSkin ( source, 72 )
setElementVisibleTo ( bliptrab2, source, true )
setElementVisibleTo ( entregartrab2, source, true )
ped1 = createPed ( 1, 1626.453125,-2325.5517578125,13.546875 )
setPedRotation(ped1, 50)
ped2 = createPed ( 7, 1628.3549804688,-2325.4658203125,13.546875 )
setPedRotation(ped2, 50)
ped3 = createPed ( 15, 1630.2360839844,-2325.7419433594,13.546875 )
setPedRotation(ped3, 50)
ped4 = createPed ( 16, 1629.5208740234,-2327.2788085938,13.546875 )
setPedRotation(ped4, 50)
ped5 = createPed ( 17, 1627.7957763672,-2327.4816894531,13.546875 )
setPedRotation(ped5, 50)
ped6 = createPed ( 17, 1626.5053710938,-2328.6127929688,13.546875 )
setPedRotation(ped6, 50)
exports.YM_DxMessages:addBox(source, '[Trabalho ] Um grupo de empresarios perdeu seu avião leve-os até o heliponto particular em sf',"info")
exports.YM_DxMessages:addBox(source, '[Trabalho ] Agora busque os passageiros vá na bandeira do mapa caso não encontre aperte F11',"info")
else
exports.YM_DxMessages:addBox(source, '[Trabalho ] Você não pegou o emprego na Agencia',"error")
end
end
end
addCommandHandler ( "aceitartrab", pegartrab  )

function parte2 (source)
if veh[source] and isElement(veh[source]) then
setElementVisibleTo ( entregartrab2, source, false )
setElementVisibleTo ( bliptrab2, source, false )
exports.YM_DxMessages:addBox(source, '[Trabalho ] Espere eles entrarem para prosseguir',"info")
setPedAnimation( ped1, "ped", "WOMAN_walknorm")
setPedAnimation( ped2, "ped", "WOMAN_walknorm")
setPedAnimation( ped3, "ped", "WOMAN_walknorm")
setPedAnimation( ped4, "ped", "WOMAN_walknorm")
setPedAnimation( ped5, "ped", "WOMAN_walknorm")
setPedAnimation( ped6, "ped", "WOMAN_walknorm")
setTimer ( function()
destroyElement (ped1)
destroyElement (ped2)
destroyElement (ped3)
destroyElement (ped4)
destroyElement (ped5)
destroyElement (ped6)
setElementVisibleTo ( bliptparte2, source, true )
setElementVisibleTo ( entregarparte2, source, true )
exports.YM_DxMessages:addBox(source, '[Trabalho ] Leve os passageiros até o heliponto em sf >>> bandeira do mapa caso não encontre aperte 11<<',"info")
	end, 3000, 1 )
else
end
end
addEventHandler( "onMarkerHit", entregartrab2, parte2 )

function finalizar (source)
if veh[source] and isElement(veh[source]) then
setElementVisibleTo ( bliptparte2, source, false )
setElementVisibleTo ( entregarparte2, source, false )
givePlayerMoney (source, 1000)
setPedSkin (source,0)
destroyElement (veh[source])
exports.YM_DxMessages:addBox(source, '[Trabalho ] Trabalho Finalizado você recebeu 10,000$$',"success")
else
end
end
addEventHandler( "onMarkerHit", entregarparte2, finalizar )

function sair (source)
if (veh[source]) and isElement(veh[source]) then
Trabalho = false
destroyElement (veh[source])
destroyElement (ped1)
destroyElement (ped2)
destroyElement (ped3)
setElementVisibleTo ( entregartrab2, source, false )
setElementVisibleTo ( bliptrab2, source, false )
setElementVisibleTo ( entregarparte2, source, false )
setElementVisibleTo ( bliptparte2, source, false )
setPedSkin (source,0)
exports.YM_DxMessages:addBox(source, '[Trabalho ] Você saiu do veiculo e perdeu o trabalho',"info")
setElementData(source, "Onibus", false)
   end
end
addEventHandler ("onVehicleExit", root, sair)