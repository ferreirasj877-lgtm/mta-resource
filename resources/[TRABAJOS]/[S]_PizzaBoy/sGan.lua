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
Marker_Aleatorios = -- ADICIONE AQUI OS LOCAIS QUE O JOGADOR DEVE PASSAR
 {   
   {2068.24609, -1731.58191, 13.87616},
   {2068.04126, -1656.60168, 13.54688},
   {2244.13843, -1638.71289, 15.90741},
   {2362.96875, -1644.05603, 13.53448},
   {2495.21948, -1686.87842, 13.51452},
   {2402.39307, -1716.66272, 13.63514},
   {2636.39722, -2012.44897, 13.81386},
   {2523.80981, -1998.94214, 13.78261},
   {2241.90771, -1885.28027, 13.54688},
   {1936.28735, -1923.59924, 13.54688},
   {1830.26245, -1173.45874, 23.82813},
   {1335.48645, -1065.77051, 27.91941},
   {880.21442, -1423.76440, 14.48554},
   {648.45441, -1694.37317, 14.79229},
   {766.98206, -1746.01270, 12.53445},
 }

local Blip_Emprego = createBlip(  2104.50513, -1806.43298, 13.55469, 14)
setBlipVisibleDistance(Blip_Emprego, 150)
 --[[
         ><><><><><><><><><><><><><><><><><><><><
         ><             Infos Trab             ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
local Blip_Marcar = createBlipAttachedTo( Blip_Emprego, 56 )
setElementVisibleTo ( Blip_Marcar, root, false )
function Infos_Emprego ( source )
	local Emprego = getElementData ( source, "Emprego" )
	if Emprego == "Pizzaboy" then
		if isElementVisibleTo ( Blip_Marcar, source ) then
			setElementVisibleTo ( Blip_Marcar, source, false )
			exports.YM_DxMessages:addBox(source, " Seu Local de Trabalho foi Desmarcado do Mapa","info")
		else
			setElementVisibleTo ( Blip_Marcar, source, true )
			exports.YM_DxMessages:addBox(source, " Seu Local de Trabalho foi Marcado no Mapa","success")
		end
	end	
end    
addCommandHandler ( "infos", Infos_Emprego )
 --[[
         ><><><><><><><><><><><><><><><
         ><       Pegar Pizza        ><
         ><><><><><><><><><><><><><><><
--]]
function Pegar_Pizza (source)
	local Pizza = tonumber(getElementData(source, "DNL:Pizza")) or 0
	if Pizza < 25 then
		setElementData(source, "DNL:Pizza", Pizza +1)
		setElementData(source, "DNL:Entregar_Pizzas", true)
		exports.YM_DxMessages:addBox(source, " Você Pegou Uma Pizza ("..Pizza.."/25)","info")
	else		
		setElementData(source, "DNL:Pizza", 25)
		exports.YM_DxMessages:addBox(source, " Você já pegou o máximo de pizzas para entregar","info")
	end
end
addEvent("DNL:Pegar_Pizza", true)
addEventHandler("DNL:Pegar_Pizza", root, Pegar_Pizza)

--[[
         ><><><><><><><><><><><><><><><
         ><        Pegar Moto        ><
         ><><><><><><><><><><><><><><><
--]]
Moto = {}
function Pegar_Moto (source)
	if getElementData ( source, "DNL:Entregar_Pizzas" ) == true then
		if isElement(Moto[source]) then destroyElement(Moto[source]) end
		Moto[source] = createVehicle(448, 2114.99878, -1784.13477, 13.38744)
		setElementRotation(Moto[source], 0,0,0)
		setElementInterior(Moto[source], 0)
		setElementDimension(Moto[source], 0)
		warpPedIntoVehicle ( source, Moto[source] )
		setElementInterior(source, 0)
		setElementDimension(source, 0)
		triggerClientEvent(source, "DNL:Fechar_Pizzaria", source)
		exports.YM_DxMessages:addBox(source, " Digite /entregarpizza para começar a entregar as pizzas","info")
	else
		exports.YM_DxMessages:addBox(source, " Você deve pegar pizzas para que pegue a moto da empresa","info")
	end
end
addEvent("DNL:Pegar_Moto", true)
addEventHandler("DNL:Pegar_Moto", root, Pegar_Moto)

--[[
         ><><><><><><><><><><><><><><><><><
         ><        Pegar Uniforme        ><
         ><><><><><><><><><><><><><><><><><
--]]
function Pegar_Uniforme (source)
	if getElementData ( source, "DNL:Entregar_Pizzas" ) == true then
		setElementModel(source, 216)
		exports.YM_DxMessages:addBox(source, " Você pegou o uniforme da empresa","info")
	else
		exports.YM_DxMessages:addBox(source, " Você deve pegar pizzas para que pegue o uniforme da empresa","info")
	end
end
addEvent("DNL:Pegar_Uniforme", true)
addEventHandler("DNL:Pegar_Uniforme", root, Pegar_Uniforme)

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><              Trabalho              ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
Object_Pizza = {}
Marker_Entregar = {}
Blip_Entregar = {}
Marker_Moto = {}

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><           Iniciar Entrega          ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Entregar_Pizza (source) 		
	local Emprego = getElementData ( source, "Emprego" )
	local Occupied_Veh = getPedOccupiedVehicle(source)
	local Pizza = tonumber(getElementData(source, "DNL:Pizza")) or 0
	local Random_Pos = math.random ( #Marker_Aleatorios )
	if isPedInVehicle ( source ) then
		if (getElementModel (Occupied_Veh) == 448) then
			if Pizza >= 1 then 		
				if Emprego == "Pizzaboy" then
					if getElementData ( source, "Entrega_Acionada" ) == false then
						if isElement( Object_Pizza[source] ) then destroyElement( Object_Pizza[source] ) end
						if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
						if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
						setElementData(source, "Entrega_Acionada", true)
						Marker_Entregar[source] = createMarker ( Marker_Aleatorios[Random_Pos][1], Marker_Aleatorios[Random_Pos][2], Marker_Aleatorios[Random_Pos][3] -1, "cylinder", 1.2, 0 ,255 ,0, 50)	
						Blip_Entregar[source] = createBlipAttachedTo( Marker_Entregar[source], 0 )								
						setElementVisibleTo ( Marker_Entregar[source], root, false )
						setElementVisibleTo ( Marker_Entregar[source], source, true )			
						setElementVisibleTo ( Blip_Entregar[source], root, false )
						setElementVisibleTo ( Blip_Entregar[source], source, true )
						addEventHandler("onMarkerHit", Marker_Entregar[source], Entregar_Pizza_Casa)
						exports.YM_DxMessages:addBox(source, " Entregue todas as pizza que você pegou na pizzaria","info")
					else
						exports.YM_DxMessages:addBox(source, " Você já está em uma corrida, Entregue todas as pizzas primeiro","info")
					end
				else
					exports.YM_DxMessages:addBox(source, " Apenas Motoboy's podem fazer delivery","info")
				end
			else
				exports.YM_DxMessages:addBox(source, " Você não tem pizzas para entregar","info")
			end
		end
	end
end	
addCommandHandler("entregarpizza", Entregar_Pizza)

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><     Criar/Destruir Marker Moto     ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Pegar_Pizza_Moto (source)
	local Occupied_Veh = getPedOccupiedVehicle(source)
	local Veiculo = getPedOccupiedVehicle(source)
	if isPedInVehicle ( source ) then
		if (getElementModel (Occupied_Veh) == 448) then
			if getElementData ( source, "Entrega_Acionada" ) == true then                        
				Marker_Moto[source] = createMarker ( 0, 0, 0, "cylinder", 1.2, 16, 111, 231, 90)
				attachElements (  Marker_Moto[source], Veiculo, 0, -1.8, -0.5 )						
				setElementVisibleTo ( Marker_Moto[source], root, false )
				setElementVisibleTo ( Marker_Moto[source], source, true )
				addCommandHandler("pizza", Pegar_Pizza_Object)
				addEventHandler("onMarkerHit", Marker_Moto[source], Mensagem_Aviso)
			end
		end
	end
end
addEventHandler ( "onVehicleStartExit", root, Pegar_Pizza_Moto )

function Destroy_Marker_PizzaEnter (source)
	local Occupied_Veh = getPedOccupiedVehicle(source)
	local Veiculo = getPedOccupiedVehicle(source)
	local Pizza = tonumber(getElementData(source, "DNL:Pizza")) or 0
	if isPedInVehicle ( source ) then
		if (getElementModel (Occupied_Veh) == 448) then
			if getElementData ( source, "Entrega_Acionada" ) == true then  
				if isElement( Marker_Moto[source] ) then destroyElement( Marker_Moto[source] ) end
			elseif Pizza >= 1 then
				exports.YM_DxMessages:addBox(source, " Digite /entregarpizza para começar a entregar as pizzas","info")
			end	
		end
	end
end
addEventHandler ( "onVehicleEnter", root, Destroy_Marker_PizzaEnter )

-- Destruir Emprego
Tempo = {}

function Exit_Veh (source)
	if (Moto[source]) and isElement(Moto[source]) then	
		Tempo[source] = setTimer ( function()
			if isElement( Object_Pizza[source] ) then destroyElement( Object_Pizza[source] ) end
			if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
			if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
			if isElement( Marker_Moto[source] ) then destroyElement( Marker_Moto[source] ) end
			destroyElement (Moto[source])
			removeCommandHandler("pizza", Pegar_Pizza_Object)
			setElementData(source, "Entrega_Acionada", false)
			setElementData(source, "DNL:Entregar_Pizzas", false)
			setElementData( source, "DNL:Pizza", 0 )	
			exports.YM_DxMessages:addBox(source, " Sua moto foi destruida e seu emprego foi encerrado","info")
		end, 300000, 1 )
	end
end
addEventHandler ("onVehicleExit", root, Exit_Veh)

function Enter_Veh (source)
	if (Moto[source]) and isElement(Moto[source]) then	
		if isTimer(Tempo[source]) then
			killTimer(Tempo[source])
		end
	end
end
addEventHandler ("onVehicleEnter", root, Enter_Veh)

-- Aviso Pegar Pizza
function Mensagem_Aviso (source)
	if getElementData ( source, "Entrega_Acionada" ) == true then  
		if isElementWithinMarker(source, Marker_Moto[source]) then
			exports.YM_DxMessages:addBox(source, " Digite /pizza para que pegue uma pizza","info")
		end
	end
end

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><          Pegar Pizza Moto          ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Pegar_Pizza_Object (source)
	local Caixa_Pizza = getElementData( source, "Pizza" )  
	if not isPedInVehicle ( source ) then
		if isElementWithinMarker(source, Marker_Moto[source]) then
			local Px, Py, Pz = getElementPosition(Marker_Moto[source])
			if Caixa_Pizza == false then
				setPedAnimation( source, "CARRY", "liftup", 1.0, false )
				setTimer(function()
					if isElement( Object_Pizza[source] ) then destroyElement( Object_Pizza[source] ) end
					setElementData(source, "Recompensa", 0)
					setPedAnimation( source, nil )
					setElementData( source, "Pizza", true )
					toggleControl( source, "jump", false )
					toggleControl( source, "fire", false )
					toggleControl(source, "aim_weapon", false)
					setPedAnimation( source, "CARRY", "crry_prtial", 4.1, true, true, true )
					Object_Pizza[source] = createObject( 1582, Px, Py, Pz )		
					exports.bone_attach:attachElementToBone(Object_Pizza[source], source, 4, 0, 0.4, - 0.6, -90, 0, 0 )
					exports.YM_DxMessages:addBox(source, " Leve a Pizza no Marker Criado","info")
				end, 1000, 1)
			end
		end
	end
end

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><         Entregar Pizza Casa        ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Entregar_Pizza_Casa (source)
	local Random_Pos = math.random ( #Marker_Aleatorios )
	local Xp = tonumber(getElementData(source, "Exp")) or 0
	local Pizza = tonumber(getElementData(source, "DNL:Pizza")) or 0
	local Caixa_Pizza = getElementData( source, "Pizza" )	
	local Recompensa = math.random(20, 80)
	if isElementWithinMarker(source, Marker_Entregar[source]) then
		if not isPedInVehicle ( source ) then 
			if Caixa_Pizza == true then    
				if isElement( Object_Pizza[source] ) then destroyElement( Object_Pizza[source] ) end
				if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
				if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
				setPedAnimation( source, "CARRY", "putdwn", 1.0, false, false, false, true ) 
				setElementData( source, "DNL:Pizza", Pizza -1 )	
				setTimer(function()
					setElementData( source, "Pizza", false )	
					toggleControl( source, "jump", true )
					toggleControl( source, "fire", true )
					toggleControl(source, "aim_weapon", true)
					setPedAnimation( source, "CARRY", "liftup", 0.0, false, false, false, false )						
					Marker_Entregar[source] = createMarker ( Marker_Aleatorios[Random_Pos][1], Marker_Aleatorios[Random_Pos][2], Marker_Aleatorios[Random_Pos][3] -1, "cylinder", 1.2, 0 ,255 ,0, 50)	
					Blip_Entregar[source] = createBlipAttachedTo( Marker_Entregar[source], 0 )								
					setElementVisibleTo ( Marker_Entregar[source], root, false )
					setElementVisibleTo ( Marker_Entregar[source], source, true )			
					setElementVisibleTo ( Blip_Entregar[source], root, false )
					setElementVisibleTo ( Blip_Entregar[source], source, true )
					addEventHandler("onMarkerHit", Marker_Entregar[source], Entregar_Pizza_Casa)
					if isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Console")) then
						setElementData(source, "Recompensa", Recompensa *2)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, getElementData(source, "Recompensa"))
						exports.YM_DxMessages:addBox(source, "Você entregou a pizza e ganhou R$:"..getElementData(source, "Recompensa")..", vá para próxima casa","info")
					elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Admin")) then
						setElementData(source, "Recompensa", Recompensa *2)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, Recompensa)
						exports.YM_DxMessages:addBox(source, "Você entregou a pizza e ganhou R$:"..getElementData(source, "Recompensa")..", vá para próxima casa","info")
					elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Everyone")) then
						setElementData(source, "Recompensa", Recompensa)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, Recompensa)
						exports.YM_DxMessages:addBox(source, " Você entregou a pizza e ganhou R$:"..getElementData(source, "Recompensa")..", vá para próxima casa","info")
					end
					if Pizza <= 1 then					
						if isElement( Object_Pizza[source] ) then destroyElement( Object_Pizza[source] ) end
						if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
						if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
						if isElement( Marker_Moto[source] ) then destroyElement( Marker_Moto[source] ) end
						removeCommandHandler("pizza", Pegar_Pizza_Object)
						setElementData(source, "Entrega_Acionada", false)
						setElementData(source, "DNL:Entregar_Pizzas", false)
						setElementData( source, "DNL:Pizza", 0 )	
						exports.YM_DxMessages:addBox(source, " Suas pizza acabou e sua viagem foi encerrada","info")
					end
				end, 1200, 1) 
			else			
				exports.YM_DxMessages:addBox(source, " Você Deve Pegar Uma Pizza em Sua Moto","info")
			end
		end
	end
end

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><              Anti_Bugs             ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
addEventHandler( "onPlayerQuit", root,
	function()
		if getElementData ( source, "Entrega_Acionada" ) == true then
			if isElement( Object_Pizza[source] ) then destroyElement( Object_Pizza[source] ) end
			if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
			if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
			if isElement( Marker_Moto[source] ) then destroyElement( Marker_Moto[source] ) end
			if isElement(Moto[source]) then destroyElement(Moto[source]) end
		end
	end)
  

addEventHandler( "onPlayerWasted", root,
	function()
		if getElementData ( source, "Entrega_Acionada" ) == true then
			if isElement( Object_Pizza[source] ) then destroyElement( Object_Pizza[source] ) end
			if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
			if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
			if isElement( Marker_Moto[source] ) then destroyElement( Marker_Moto[source] ) end
			if isElement(Moto[source]) then destroyElement(Moto[source]) end
			setElementData( source, "Pizza", false )	
			setElementData(source, "DNL:Entregar_Pizzas", false)
			setElementData(source, "Entrega_Acionada", false)
			toggleControl( source, "jump", true )
			toggleControl( source, "fire", true )
			toggleControl(source, "aim_weapon", true)
			removeCommandHandler("pizza", Pegar_Pizza_Object)
		end
	end)