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
local Marker_Emprego = createMarker ( 2194.38940, -2231.21606, 13.53292 -0.5, "cylinder", 2.5, 16, 111, 231, 600)

 --[[
         ><><><><><><><><><><><><><><><><><><><><
         ><             Infos Trab             ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
local Blip_Marcar = createBlipAttachedTo( Marker_Emprego, 56 )
setElementVisibleTo ( Blip_Marcar, root, false )
function Infos_Emprego ( source )
	local Emprego = getElementData ( source, "Emprego" )
	if Emprego == "Carregador" then
		if isElementVisibleTo ( Blip_Marcar, source ) then
			setElementVisibleTo ( Blip_Marcar, source, false )
			exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Desmarcado do Mapa", "success")
		else
			setElementVisibleTo ( Blip_Marcar, source, true )
			exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Marcado no Mapa", "info")
		end
	end	
end    
addCommandHandler ( "infos", Infos_Emprego )

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><           Carregar Caixa           ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
Object_Caixa = {}
Marker_Entregar = {}
Blip_Entregar = {}

function Pegar_Caixa (source) 			
	local Emprego = getElementData ( source, "Emprego" )
	local Px, Py, Pz = getElementPosition( Marker_Emprego )
	local Caixa = getElementData( source, "Caixa" )  
	if not isPedInVehicle ( source ) then
		if isElementWithinMarker(source, Marker_Emprego) then
			if Caixa == false then 		
				if Emprego == "Carregador" then
					setPedAnimation( source, "CARRY", "liftup", 1.0, false )
					setTimer(function()
						if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
						if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
						if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
						setElementData(source, "Recompensa", 0)
						setPedAnimation( source, nil )
						setElementData( source, "Caixa", true )
						toggleControl( source, "jump", false )
						toggleControl( source, "fire", false )
						toggleControl(source, "aim_weapon", false)
						setPedAnimation( source, "CARRY", "crry_prtial", 4.1, true, true, true )
						Object_Caixa[source] = createObject( 1271, Px, Py, Pz )
						Marker_Entregar[source] = createMarker (2156.35352, -2235.30151, 13.30646 -0.5, "cylinder", 2.5, 16, 111, 231, 50)	
						Blip_Entregar[source] = createBlipAttachedTo( Marker_Entregar[source], 0 )				
						setElementVisibleTo ( Marker_Entregar[source], root, false )
						setElementVisibleTo ( Blip_Entregar[source], root, false )
						setElementVisibleTo ( Marker_Entregar[source], source, true )
						setElementVisibleTo ( Blip_Entregar[source], source, true )
						addEventHandler("onMarkerHit", Marker_Entregar[source], Fim_Emprego)
						exports.bone_attach:attachElementToBone(Object_Caixa[source], source, 4, 0, 0.4, - 0.6, -90, 0, 0 )
					end, 1000, 1)
				else
					exports.YM_DxMessages:addBox(source, " Apenas Carregadores podem trabalhar aqui", "error")
				end
			end
		end
	end
end	
addCommandHandler("caixa", Pegar_Caixa)

function Mensagem_Aviso (source)
	local Emprego = getElementData ( source, "Emprego" )
	if isPedInVehicle ( source ) then return end
	if Emprego == "Carregador" then
		if isElementWithinMarker(source, Marker_Emprego) then
			exports.YM_DxMessages:addBox(source, " Digite /caixa para que pegue uma caixa", "info")
		end
	end
end
addEventHandler("onMarkerHit", Marker_Emprego, Mensagem_Aviso)

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><           Entregar Caixa           ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Fim_Emprego (source) 
	local Xp = tonumber(getElementData(source, "Exp")) or 0
	local Caixa = getElementData( source, "Caixa" )	
	local Recompensa = math.random(10, 25)
	if not isPedInVehicle ( source ) then 
		if isElementWithinMarker(source, Marker_Entregar[source]) then
			if Caixa == true then    
				setPedAnimation( source, "CARRY", "putdwn", 1.0, false, false, false, true )  
				setTimer(function()
					if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
					if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
					if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
					setElementData( source, "Caixa", false )	
					toggleControl( source, "jump", true )
					toggleControl( source, "fire", true )
					toggleControl(source, "aim_weapon", true)
					setPedAnimation( source, "CARRY", "liftup", 0.0, false, false, false, false )
					if isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Staff")) then
						setElementData(source, "Recompensa", Recompensa *2)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, getElementData(source, "Recompensa"))
						exports.YM_DxMessages:addBox(source, "Você entregou a caixa e ganhou: "..getElementData(source, "Recompensa").."$","success")
					elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Cosole")) then
						setElementData(source, "Recompensa", Recompensa *2)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, Recompensa)
						exports.YM_DxMessages:addBox(source, "Você entregou a caixa e ganhou: "..getElementData(source, "Recompensa").."$","success")
					elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Everyone")) then
						setElementData(source, "Recompensa", Recompensa)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, Recompensa)
						exports.YM_DxMessages:addBox(source, " Você entregou a caixa e ganhou: "..getElementData(source, "Recompensa").."$","success")
					end
				end, 1200, 1) 
			end
		end
	end
end	

addEventHandler( "onPlayerQuit", root,
  function()
	if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
	if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
	if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
  end)
  
addEventHandler( "onPlayerWasted", root,
  function()
	if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
	if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
	if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
	setElementData( source, "Caixa", false )	
	toggleControl( source, "jump", true )
	toggleControl( source, "fire", true )
	toggleControl(source, "aim_weapon", true)
  end)