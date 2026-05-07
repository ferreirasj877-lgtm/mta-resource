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

--[[
         ><><><><><><><><><><><><><><><><><><><><><><><
         ><          Table Gerador Minerios          ><
         ><><><><><><><><><><><><><><><><><><><><><><><
--]]
Minerios = 
 {   
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Esmeralda"},						-- Esmeralda
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Rubi"},										-- Rubi
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Esmeralda"},						-- Esmeralda
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Rubi"},										-- Rubi
   {"Esmeralda"},						-- Esmeralda
   {"Safira"},												-- Safira
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Esmeralda"},						-- Esmeralda
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Rubi"},										-- Rubi
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Diamante"},														-- Diamante
   {"Esmeralda"},						-- Esmeralda
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Rubi"},										-- Rubi
   {"Esmeralda"},						-- Esmeralda
   {"Prata"},			-- Prata
   {"Safira"},												-- Safira
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Esmeralda"},						-- Esmeralda
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Rubi"},										-- Rubi
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Diamante"},														-- Diamante
   {"Esmeralda"},						-- Esmeralda
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Safira"},												-- Safira
   {"Rubi"},										-- Rubi
   {"Esmeralda"},						-- Esmeralda
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Esmeralda"},						-- Esmeralda
   {"Prata"},			-- Prata
   {"Diamante"},														-- Diamante
   {"Cobre"},	-- Cobre
   {"Rubi"},										-- Rubi
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Esmeralda"},						-- Esmeralda
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Prata"},			-- Prata
   {"Cobre"},	-- Cobre
   {"Rubi"},										-- Rubi
   {"Ouro"},					-- Ouro
   {"Cobre"},	-- Cobre
   {"Esmeralda"},						-- Esmeralda
 }

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><           Vender Minérios          ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Vender_Minerio (source, Minerio, Quantidade, Valor)
	local Minerio_ = tonumber(getElementData ( source, "min."..Minerio.."" )) or 0
	if Minerio_ >= 1 then
		givePlayerMoney(source, Valor)
		setElementData(source, "min."..Minerio.."", Minerio_ -1)
		exports.YM_DxMessages:addBox(source, "Você Vendeu Um Minério: "..Minerio.."", "info")
	else
		exports.YM_DxMessages:addBox(source, "Você não tem esse tipo de minério", "info")
	end
end
addEvent ("DNL:Vender_Minerio", true)
addEventHandler ("DNL:Vender_Minerio", root, Vender_Minerio)



Marker_Minerar = {}
Markers_Minerios = 
 {   
   {631.21447753906,809.82647705078,-42.9609375},
   {640.05676269531,810.14611816406,-42.9609375},
   {650.36883544922,810.10559082031,-42.9609375},
   {658.95172119141,813.97613525391,-42.9609375},
   {670.85406494141,818.58197021484,-42.953437805176},
   {599.09228515625,819.51202392578,-43.043647766113},
   {606.83868408203,818.62268066406,-42.953437805176},
   {612.68658447266,817.70935058594,-42.953437805176},
   {618.51220703125,811.70281982422,-42.9609375},
   {692.16760253906,878.28253173828,-39.405490875244},
   {690.04925537109,885.59185791016,-39.120819091797},
   {693.82830810547,891.75885009766,-39.000190734863},
   {690.35778808594,900.23150634766,-39.351299285889},
   {685.81353759766,905.24761962891,-39.835426330566},
   {687.29931640625,912.09558105469,-39.864879608154},
   {683.69061279297,921.68713378906,-40.75891494751},
   {678.11767578125,924.74591064453,-40.82804107666},
   {671.22845458984,929.85272216797,-40.662803649902},
   {664.25579833984,930.29650878906,-40.426013946533},
   {662.09582519531,939.44598388672,-37.406879425049},
 }
 
--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><             Infos Trab             ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
local Blip_Marcar = createBlip( 589.64331, 875.42719, -42.49732, 42 )
setElementVisibleTo ( Blip_Marcar, root, false )
function Infos_Emprego ( source )
	local Emprego = getElementData ( source, "Emprego" )
	if Emprego == "Mineirador" then
		if isElementVisibleTo ( Blip_Marcar, source ) then
			setElementVisibleTo ( Blip_Marcar, source, false )
			exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Desmarcado do Mapa", "info")
		else
			setElementVisibleTo ( Blip_Marcar, source, true )
			exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Marcado no Mapa", "success")
			for i, M_Minerar in ipairs ( Marker_Minerar ) do
				if isElement ( M_Minerar ) then
					setElementVisibleTo ( M_Minerar, source, true )		
				end
			end
		end
	end	
end    
addCommandHandler ( "infos", Infos_Emprego )

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><           Gerar_Minerio            ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Gerar_Minerios ()
	for i, markers in ipairs ( Marker_Minerar ) do
		if isElement ( markers ) then destroyElement ( markers ) end
	end
	for i, v in ipairs ( Markers_Minerios ) do
		Marker_Minerar[i] = createMarker ( v[1], v[2], v[3] -2.2, "cylinder", 2.5, 16, 111, 231, 500)			
		setElementData(Marker_Minerar[i], "Marker_Minerar", true)
		setElementVisibleTo ( Marker_Minerar[i], root, false )		
	end	
	for ins, Player in ipairs(getElementsByType("player")) do
		local Emprego = getElementData ( Player, "Emprego" )	
		if Emprego == "Mineirador" then
			for i, M_Minerar in ipairs ( Marker_Minerar ) do
				setElementVisibleTo ( M_Minerar, Player, true )		
			end
			exports.YM_DxMessages:addBox(source, "Atenção os minérios foram liberados pra extração", "info")		
		end
	end
end

Gerar_Minerios ()
setTimer(function()
	Gerar_Minerios ()
end, 300000, 0)
--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><          Minerar Minerios          ><
         ><><><><><><><><><><><><><><><><><><><><
--]]
function Minerar (source)
	local Emprego = getElementData ( source, "Emprego" )	
	local Xp = tonumber(getElementData(source, "Exp")) or 0
	local Random_Minerio = math.random ( #Minerios )
	local Recompensa = math.random(60, 200)
	if Emprego == "Mineirador" then
		if getElementData(source, "Minerando") == false then
			for _, Marker in ipairs( getElementsByType 'marker' ) do 
				if getElementData(Marker, "Marker_Minerar") == true then
					if isElementWithinMarker(source, Marker) then
						local Minerio_Ganho = getElementData(source, "Minerio_Ganho") or "Nada"
						local Minerio_Player = tonumber(getElementData(source, "min."..Minerio_Ganho.."")) or 0
						if isElement ( Marker ) then destroyElement ( Marker ) end
						setElementData(source, "Minerio_Ganho", nil)
						setElementData(source, "Recompensa", 0)
						giveWeapon(source, 15, 1, true)
						setElementData(source, "Minerando", true)
						setPedAnimation( source, "BASEBALL", "Bat_4", 20000, true)
						exports.YM_DxMessages:addBox(source, "Você está minerando, aguarde 20 segundos", "info")			
						setTimer(function()
							takeWeapon(source, 2)    
							setPedAnimation( source, nil )
							setElementData(source, "Minerando", false)
							setElementData(source, "Minerio_Ganho", ""..Minerios[Random_Minerio][1].."")
							setElementData(source, "min."..Minerio_Ganho.."", Minerio_Player +1)
							exports.YM_DxMessages:addBox(source, "Você Minerou e Ganhou "..Minerio_Ganho.."", "info")
							if isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Omega")) then -- ACL VIP
								setElementData(source, "Recompensa", Recompensa *2)
								setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
							elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Omega")) then -- ACL VIP
								setElementData(source, "Recompensa", Recompensa *2)
								setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
							elseif isObjectInACLGroup("user." ..getAccountName(getPlayerAccount(source)), aclGetGroup("Everyone")) then
								setElementData(source, "Recompensa", Recompensa)
								setElementData(source, "Exp", Xp + getElementData(source, "Recompensa"))
							end
						end, 20000, 1)
					end
				end
			end
		else
			exports.YM_DxMessages:addBox(source, "Você já está minerando aguarde mais um pouco", "info")
		end
	else
		exports.YM_DxMessages:addBox(source, "Apenas Mineradores Podem Minerar Aqui", "info")
	end
end
addCommandHandler("minerar", Minerar)

-- Aviso
function Mensagem_Aviso (source)
	local Emprego = getElementData ( source, "Emprego" )	
	if Emprego == "Mineirador" then
		if getElementData(source, "Minerando") == false then
			for _, Marker in ipairs( getElementsByType 'marker' ) do 
				if getElementData(Marker, "Marker_Minerar") == true then
					if isElementWithinMarker(source, Marker) then
						exports.YM_DxMessages:addBox(source, " Utilize /minerar para que começe o serviço", "info")
					end
				end
			end
		end
	end
end
addEventHandler("onMarkerHit", root, Mensagem_Aviso)