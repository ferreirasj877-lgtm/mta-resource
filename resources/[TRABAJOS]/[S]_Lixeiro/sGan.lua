--[[
/\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\/
										            Curta a Minha Página <3									        
 									     	https://www.facebook.com/danilinmtascr/		
								   
                        :::::::::      :::     ::::    ::: ::::::::::: :::        ::::::::::: ::::    ::: 
                        :+:    :+:   :+: :+:   :+:+:   :+:     :+:     :+:            :+:     :+:+:   :+: 
                        +:+    +:+  +:+   +:+  :+:+:+  +:+     +:+     +:+            +:+     :+:+:+  +:+ 
                        +#+    +:+ +#++:++#++: +#+ +:+ +#+     +#+     +#+            +#+     +#+ +:+ +#+ 
                        +#+    +#+ +#+     +#+ +#+  +#+#+#     +#+     +#+            +#+     +#+  +#+#+# 
                        #+#    #+# #+#     #+# #+#   #+#+#     #+#     #+#            #+#     #+#   #+#+# 
                        #########  ###     ### ###    #### ########### ########## ########### ###    #### 
                                        						
/\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\/
--]]	
local Marker_Emprego = createMarker ( 2182.86792, -1982.49438 +6, 13.55141 -1, "cylinder", 1.5, 148, 0, 211, 300)
setElementFrozen( Veiculo, true )
setVehicleDamageProof( Veiculo, true )
setVehicleLocked(Veiculo, true)

Marker_Aleatorios = 
 {   
   {2182.49585, -1996.44495, 14.54688 +1},
   {2190.50732, -2002.93738, 14.54688 +1},
   {2165.94678, -1986.73853, 14.55469 +1},
   -- AS MESMA POS DA DE CIMA (PRA NÃO SAIR O MESMO TODA HORA)   
   {2190.50732, -2002.93738, 14.54688 +1},
   {2182.49585, -1996.44495, 14.54688 +1}, 
   {2165.94678, -1986.73853, 14.55469 +1},   
 }
 --[[
         ><><><><><><><><><><><><><><><><><><><><
         ><             Infos Trab             ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
local Blip_Marcar = createBlipAttachedTo( Marker_Emprego, 42 )
setElementVisibleTo ( Blip_Marcar, root, false )
function Infos_Emprego ( source )
	local Emprego = getElementData ( source, "Emprego" )
	if Emprego == "Lixeiro" then
		if isElementVisibleTo ( Blip_Marcar, source ) then
			setElementVisibleTo ( Blip_Marcar, source, false )
			exports.YM_DxMessages:addBox(source, " Seu Local de Trabalho foi Desmarcado do Mapa", "info")
		else
			setElementVisibleTo ( Blip_Marcar, source, true )
			exports.YM_DxMessages:addBox(source, " Seu Local de Trabalho foi Marcado no Mapa","success")
		end
	end	
end    
addCommandHandler ( "infos", Infos_Emprego )

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><           Carregar Lixo            ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
Object_Lixo = {}
Marker_Entregar = {}

function Pegar_Lixo (source) 			
	local Emprego = getElementData ( source, "Emprego" )
	local Px, Py, Pz = getElementPosition( Marker_Emprego )
	local Lixo = getElementData( source, "Lixo" )  
	local Random_Pos = math.random ( #Marker_Aleatorios )
	if not isPedInVehicle ( source ) then
		if isElementWithinMarker(source, Marker_Emprego) then
			if Lixo == false then 		
				if Emprego == "Lixeiro" then
					setPedAnimation( source, "CARRY", "liftup", 1.0, false )
					setTimer(function()
						if isElement( Object_Lixo[source] ) then destroyElement( Object_Lixo[source] ) end
						if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
						setElementData(source, "Recompensa", 0)
						setPedAnimation( source, nil )
						setElementData( source, "Lixo", true )
						toggleControl( source, "jump", false )
						toggleControl( source, "fire", false )
						toggleControl(source, "aim_weapon", false)
						setPedAnimation( source, "CARRY", "crry_prtial", 4.1, true, true, true )
						Object_Lixo[source] = createObject( 1264, Px, Py, Pz )
						Marker_Entregar[source] = createMarker ( Marker_Aleatorios[Random_Pos][1], Marker_Aleatorios[Random_Pos][2], Marker_Aleatorios[Random_Pos][3] -2.2, "cylinder", 2.5, 148, 0, 211, 300)					
						setElementVisibleTo ( Marker_Entregar[source], root, false )
						setElementVisibleTo ( Marker_Entregar[source], source, true )
						addEventHandler("onMarkerHit", Marker_Entregar[source], Fim_Emprego)
						exports.bone_attach:attachElementToBone(Object_Lixo[source], source, 4, 0, 0.4, - 0.6, -90, 0, 0 )
					end, 1000, 1)
				else
					exports.YM_DxMessages:addBox(source, "Apenas lixeiros podem trabalhar aqui", "error")
				end
			end
		end
	end
end	
addCommandHandler("lixo", Pegar_Lixo)

function Mensagem_Aviso (source)
	local Emprego = getElementData ( source, "Emprego" )
	if isPedInVehicle ( source ) then return end
	if Emprego == "Lixeiro" then
		if isElementWithinMarker(source, Marker_Emprego) then
			exports.YM_DxMessages:addBox(source, " Digite /lixo para que pegue um lixo", "info")
		end
	end
end
addEventHandler("onMarkerHit", Marker_Emprego, Mensagem_Aviso)

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><           Entregar Lixo            ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Fim_Emprego (source) 
	local Xp = tonumber(getElementData(source, "Exp")) or 0
	local Lixo = getElementData( source, "Lixo" )	
	local Recompensa = math.random(1000, 1500)
	if not isPedInVehicle ( source ) then 
		if isElementWithinMarker(source, Marker_Entregar[source]) then
			if Lixo == true then    
				setPedAnimation( source, "CARRY", "putdwn", 1.0, false, false, false, true )  
				setTimer(function()
					if isElement( Object_Lixo[source] ) then destroyElement( Object_Lixo[source] ) end
					if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
					setElementData( source, "Lixo", false )	
					toggleControl( source, "jump", true )
					toggleControl( source, "fire", true )
					toggleControl(source, "aim_weapon", true)
					setPedAnimation( source, "CARRY", "liftup", 0.0, false, false, false, false )
					if isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Admin")) then
						setElementData(source, "Recompensa", Recompensa *2)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, getElementData(source, "Recompensa"))
						exports.YM_DxMessages:addBox(source, "Você entregou o lixo e ganhou: "..getElementData(source, "Recompensa").."$","success")
					elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Console")) then
						setElementData(source, "Recompensa", Recompensa *2)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, Recompensa)
						exports.YM_DxMessages:addBox(source, "Você entregou o lixo e ganhou: "..getElementData(source, "Recompensa").."$","success")
					elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Everyone")) then
						setElementData(source, "Recompensa", Recompensa)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, Recompensa)
						exports.YM_DxMessages:addBox(source, " Você entregou o lixo e ganhou: "..getElementData(source, "Recompensa").."$","success")
					end
				end, 1200, 1) 
			end
		end
	end
end	

addEventHandler( "onPlayerQuit", root,
  function()
	if isElement( Object_Lixo[source] ) then destroyElement( Object_Lixo[source] ) end
	if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
  end)
  
addEventHandler( "onPlayerWasted", root,
  function()
	if isElement( Object_Lixo[source] ) then destroyElement( Object_Lixo[source] ) end
	if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
	setElementData( source, "Lixo", false )	
	toggleControl( source, "jump", true )
	toggleControl( source, "fire", true )
	toggleControl(source, "aim_weapon", true)
  end)