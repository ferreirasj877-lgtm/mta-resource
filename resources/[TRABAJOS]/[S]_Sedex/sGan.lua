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

local Painel_Open = createMarker(2378.3100585938, -2084.900390625, 13.514527320862 -1, "cylinder", 1.2, 16, 111, 231, 90)

function Abrir_Painel (source)
	local Emprego = getElementData ( source, "Emprego" )
    if isElementWithinMarker(source, Painel_Open) then
		if Emprego == "Sedex" then
			if getElementData ( source, "Entrega_Acionada" ) == false then
				triggerClientEvent(source, "DNL:Abrir_Correios", source)	
			else
				exports.YM_DxMessages:addBox(source, "Você já está em uma viagem e não pode pegar outra","info")
			end
		else 
			exports.YM_DxMessages:addBox(source, "Apenas Motoristas do Sedex pode pegar correiros","info")
		end
	end
end
addEventHandler( "onMarkerHit", Painel_Open, Abrir_Painel )

 --[[
         ><><><><><><><><><><><><><><><><><><><><
         ><             Infos Trab             ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
local Blip_Marcar = createBlipAttachedTo( Painel_Open, 42 )
setElementVisibleTo ( Blip_Marcar, root, false )
function Infos_Emprego ( source )
	local Emprego = getElementData ( source, "Emprego" )
	if Emprego == "Sedex" then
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
 --[[
         ><><><><><><><><><><><><><><><
         ><       Pegar Cargas       ><
         ><><><><><><><><><><><><><><><
--]]
function Pegar_Cargas (source)
	local Cargas = tonumber(getElementData(source, "DNL:Cargas")) or 0
	if Cargas < 25 then
		setElementData(source, "DNL:Cargas", Cargas +1)
		setElementData(source, "DNL:Entregar_Cargas", true)
		exports.YM_DxMessages:addBox(source, "Você Pegou Uma Caixa ("..Cargas.."/25)","info")
	else		
		setElementData(source, "DNL:Cargas", 25)
		exports.YM_DxMessages:addBox(source, "Você já pegou o máximo de caixas para entregar","info")
	end
end
addEvent("DNL:Pegar_Cargas", true)
addEventHandler("DNL:Pegar_Cargas", root, Pegar_Cargas)

--[[
         ><><><><><><><><><><><><><><><
         ><        Pegar Carro       ><
         ><><><><><><><><><><><><><><><
--]]
Carro = {}
function Pegar_Carro (source)
	if getElementData ( source, "DNL:Entregar_Cargas" ) == true then
		if isElement(Carro[source]) then destroyElement(Carro[source]) end
		Carro[source] = createVehicle(413, 2385.42578125, -2084.9265136719, 13.517734527588)
		setElementData(Carro[source],"VIP->OWNER",getPlayerName(source))
		setElementRotation(Carro[source], 0,0,0)
		setElementInterior(Carro[source], 0)
		setElementDimension(Carro[source], 0)
		warpPedIntoVehicle ( source, Carro[source] )
		setElementInterior(source, 0)
		setElementDimension(source, 0)
		triggerClientEvent(source, "DNL:Fechar_Correios", source)
		exports.YM_DxMessages:addBox(source, "Digite /entregarcaixas para começar a entregar as encomendas","info")
	else
		exports.YM_DxMessages:addBox(source, "Você deve pegar encomendas para que pegue a van da empresa","info")
	end
end
addEvent("DNL:Pegar_Carro", true)
addEventHandler("DNL:Pegar_Carro", root, Pegar_Carro)

--[[
         ><><><><><><><><><><><><><><><><><
         ><        Pegar Uniforme        ><
         ><><><><><><><><><><><><><><><><><
--]]
function Pegar_Uniforme (source)
	if getElementData ( source, "DNL:Entregar_Cargas" ) == true then
		setElementModel(source, 213)
		exports.YM_DxMessages:addBox(source, "Você pegou o uniforme da empresa","info")
	else
		exports.YM_DxMessages:addBox(source, "Você deve pegar encomendas para que pegue o uniforme da empresa","info")
	end
end
addEvent("DNL:Pegar_Uniforme(Sedex)", true)
addEventHandler("DNL:Pegar_Uniforme(Sedex)", root, Pegar_Uniforme)

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><              Trabalho              ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
Object_Caixa = {}
Marker_Entregar = {}
Blip_Entregar = {}
Marker_Van = {}

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><           Iniciar Entrega          ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Entregar_Caixas (source) 		
	local Emprego = getElementData ( source, "Emprego" )
	local Occupied_Veh = getPedOccupiedVehicle(source)
	local Cargas = tonumber(getElementData(source, "DNL:Cargas")) or 0
	local Random_Pos = math.random ( #Marker_Aleatorios )
	if isPedInVehicle ( source ) then
		if (getElementModel (Occupied_Veh) == 413) then
			if Cargas >= 1 then 		
				if Emprego == "Sedex" then
					if getElementData ( source, "Entrega_Acionada" ) == false then
						if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
						if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
						if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
						setElementData(source, "Entrega_Acionada", true)
						Marker_Entregar[source] = createMarker ( Marker_Aleatorios[Random_Pos][1], Marker_Aleatorios[Random_Pos][2], Marker_Aleatorios[Random_Pos][3] -1, "cylinder", 1.2, 0 ,255 ,0, 50)	
						Blip_Entregar[source] = createBlipAttachedTo( Marker_Entregar[source], 0 )								
						setElementVisibleTo ( Marker_Entregar[source], root, false )
						setElementVisibleTo ( Marker_Entregar[source], source, true )			
						setElementVisibleTo ( Blip_Entregar[source], root, false )
						setElementVisibleTo ( Blip_Entregar[source], source, true )
						addEventHandler("onMarkerHit", Marker_Entregar[source], Entregar_Caixa_Casa)
						exports.YM_DxMessages:addBox(source, "Entregue todas as Caixas que você pegou no correio","info")
					else
						exports.YM_DxMessages:addBox(source, "Você já está em uma corrida, Entregue todas as caixas primeiro","info")
					end
				else
					exports.YM_DxMessages:addBox(source, "Apenas Motorisas do Sedex pode trabalhar aqui","info")
				end
			else
				exports.YM_DxMessages:addBox(source, "Você não tem caixas para entregar","info")
			end
		end
	end
end	
addCommandHandler("entregarcaixas", Entregar_Caixas)

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><      Criar/Destruir Marker Van     ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Pegar_Caixa_Carro (source)
	local Occupied_Veh = getPedOccupiedVehicle(source)
	local Veiculo = getPedOccupiedVehicle(source)
	if isPedInVehicle ( source ) then
		if (getElementModel (Occupied_Veh) == 413) then
			if getElementData ( source, "Entrega_Acionada" ) == true then                        
				Marker_Van[source] = createMarker ( 0, 0, 0, "cylinder", 1.2, 16, 111, 231, 90)
				attachElements (  Marker_Van[source], Veiculo, 0, -3.3, -1 )						
				setElementVisibleTo ( Marker_Van[source], root, false )
				setElementVisibleTo ( Marker_Van[source], source, true )
				addCommandHandler("caixa", Pegar_Caixa_Object)
				addEventHandler("onMarkerHit", Marker_Van[source], Mensagem_Aviso)
			end
		end
	end
end
addEventHandler ( "onVehicleStartExit", root, Pegar_Caixa_Carro )

function Destroy_Marker_VanEnter (source)
	local Occupied_Veh = getPedOccupiedVehicle(source)
	local Veiculo = getPedOccupiedVehicle(source)
	local Cargas = tonumber(getElementData(source, "DNL:Cargas")) or 0
	if isPedInVehicle ( source ) then
		if (getElementModel (Occupied_Veh) == 413) then
			if getElementData ( source, "Entrega_Acionada" ) == true then  
				if isElement( Marker_Van[source] ) then destroyElement( Marker_Van[source] ) end
			elseif Cargas >= 1 then
				exports.YM_DxMessages:addBox(source, "Digite /entregarcaixas para começar a entregar as encomendas","info")
			end	
		end
	end
end
addEventHandler ( "onVehicleEnter", root, Destroy_Marker_VanEnter )

-- Destruir Emprego
Tempo = {}
function Exit_Veh (source)
	if (Carro[source]) and isElement(Carro[source]) then	
		Tempo[source] = setTimer ( function()
			if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
			if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
			if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
			if isElement( Marker_Van[source] ) then destroyElement( Marker_Van[source] ) end
			destroyElement (Carro[source])
			removeCommandHandler("caixa", Pegar_Caixa_Object)
			setElementData(source, "Entrega_Acionada", false)
			setElementData(source, "DNL:Entregar_Cargas", false)
			setElementData( source, "DNL:Cargas", 0 )	
			exports.YM_DxMessages:addBox(source, "Sua van foi destruida e seu emprego foi encerrado","info")
		end, 120000, 1 )
	end
end
addEventHandler ("onVehicleExit", root, Exit_Veh)

function Enter_Veh (source)
	if (Carro[source]) and isElement(Carro[source]) then	
		if isTimer(Tempo[source]) then
			killTimer(Tempo[source])
		end
	end
end
addEventHandler ("onVehicleEnter", root, Enter_Veh)

-- Aviso Pegar Caixa
function Mensagem_Aviso (source)
	if getElementData ( source, "Entrega_Acionada" ) == true then  
		if isElementWithinMarker(source, Marker_Van[source]) then
			exports.YM_DxMessages:addBox(source, "Digite /caixa para que pegue uma caixa","info")
		end
	end
end

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><          Pegar Caixa Van           ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Pegar_Caixa_Object (source)
	local Caixa_Correios = getElementData( source, "Caixa" )  
	local Px, Py, Pz = getElementPosition(Marker_Van[source])
	if not isPedInVehicle ( source ) then
		if isElementWithinMarker(source, Marker_Van[source]) then
			if Caixa_Correios == false then
				setPedAnimation( source, "CARRY", "liftup", 1.0, false )
				setTimer(function()
					if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
					setElementData(source, "Recompensa", 0)
					setPedAnimation( source, nil )
					setElementData( source, "Caixa", true )
					toggleControl( source, "jump", false )
					toggleControl( source, "fire", false )
					toggleControl(source, "aim_weapon", false)
					setPedAnimation( source, "CARRY", "crry_prtial", 4.1, true, true, true )
					Object_Caixa[source] = createObject( 1271, Px, Py, Pz )		
					exports.bone_attach:attachElementToBone(Object_Caixa[source], source, 4, 0, 0.4, - 0.6, -90, 0, 0 )
					exports.YM_DxMessages:addBox(source, "Leve a Caixa no Marker Criado","info")
				end, 1000, 1)
			end
		end
	end
end

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><         Entregar Caixa Casa        ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Entregar_Caixa_Casa (source)
	local Random_Pos = math.random ( #Marker_Aleatorios )
	local Xp = tonumber(getElementData(source, "Exp")) or 0
	local Cargas = tonumber(getElementData(source, "DNL:Cargas")) or 0
	local Caixa_Caixa = getElementData( source, "Caixa" )	
	local Recompensa = math.random(499, 500)
	if isElementWithinMarker(source, Marker_Entregar[source]) then
		if not isPedInVehicle ( source ) then 
			if Caixa_Caixa == true then    
				if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
				if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
				if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
				setPedAnimation( source, "CARRY", "putdwn", 1.0, false, false, false, true ) 
				setElementData( source, "DNL:Cargas", Cargas -1 )	
				setTimer(function()
					setElementData( source, "Caixa", false )	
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
					addEventHandler("onMarkerHit", Marker_Entregar[source], Entregar_Caixa_Casa)
					if isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Staff")) then
						setElementData(source, "Recompensa", Recompensa *2)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, getElementData(source, "Recompensa"))
						exports.YM_DxMessages:addBox(source, "Você entregou a encomenda e ganhou R$:"..getElementData(source, "Recompensa")..", vá para próxima casa","info")
					elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Console")) then
						setElementData(source, "Recompensa", Recompensa *2)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, Recompensa)
						exports.YM_DxMessages:addBox(source, "Você entregou a encomenda e ganhou R$:"..getElementData(source, "Recompensa")..", vá para próxima casa","info")
					elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Everyone")) then
						setElementData(source, "Recompensa", Recompensa)
						setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
						givePlayerMoney(source, Recompensa)
						exports.YM_DxMessages:addBox(source, "Você entregou a encomenda e ganhou R$:"..getElementData(source, "Recompensa")..", vá para próxima casa","info")
					end
					if Cargas <= 1 then					
						if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
						if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
						if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
						if isElement( Marker_Van[source] ) then destroyElement( Marker_Van[source] ) end
						removeCommandHandler("caixa", Pegar_Caixa_Object)
						setElementData(source, "Entrega_Acionada", false)
						setElementData(source, "DNL:Entregar_Cargas", false)
						setElementData( source, "DNL:Cargas", 0 )	
						exports.YM_DxMessages:addBox(source, "Suas caixas acabou e sua viagem foi encerrada","info")
					end
				end, 1200, 1) 
			else			
				exports.YM_DxMessages:addBox(source, "Você Deve Pegar Uma Cauxa em Sua Van","info")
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
			if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
			if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
			if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
			if isElement( Marker_Van[source] ) then destroyElement( Marker_Van[source] ) end
			if isElement(Carro[source]) then destroyElement(Carro[source]) end
		end
	end)
  

addEventHandler( "onPlayerWasted", root,
	function()
		if getElementData ( source, "Entrega_Acionada" ) == true then
			if isElement( Object_Caixa[source] ) then destroyElement( Object_Caixa[source] ) end
			if isElement( Marker_Entregar[source] ) then destroyElement( Marker_Entregar[source] ) end
			if isElement( Blip_Entregar[source] ) then destroyElement( Blip_Entregar[source] ) end
			if isElement( Marker_Van[source] ) then destroyElement( Marker_Van[source] ) end
			if isElement(Carro[source]) then destroyElement(Carro[source]) end
			removeCommandHandler("caixa", Pegar_Caixa_Object)
			setElementData( source, "Caixa", false )	
			setElementData(source, "DNL:Entregar_Cargas", false)
			setElementData(source, "Entrega_Acionada", false)
			toggleControl( source, "jump", true )
			toggleControl( source, "fire", true )
			toggleControl(source, "aim_weapon", true)
		end
	end)