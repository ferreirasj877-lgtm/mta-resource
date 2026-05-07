function pickup () 

objects = {                                  

{-604.895, -2373.431, 27.774},
} --Emprego de Tratorista


for i, pos in ipairs(objects) do
local ob = createObject(1210, unpack(objects[i]))
setObjectScale(ob, 2)
setElementCollisionsEnabled(ob, false)
local x, y, z = getElementPosition(ob)
setTimer(moveObject, 2000, 0, ob, 2000, x, y, z, 0, 0, 360)
end 

colTratorista = createColSphere(-604.895, -2373.431, 27.774, 1)
end
addEventHandler("onResourceStart", resourceRoot, pickup)

--------------------------

local Tratorista = createMarker(-604.895, -2373.431, 27.77, "cylinder", 1.2, 0, 0, 0, 0)
local blip_trab = createBlipAttachedTo (Tratorista)
setElementVisibleTo(blip_trab, root, false)

local MarkFimTratorista = createMarker(-712.258, -2313.395, 31.958-1, "checkpoint", 2, 0, 255, 0, 10)
local MarkFimTratorista2 = createMarker(-682.408, -2274.988, 19.861-1, "checkpoint", 2, 0, 255, 0, 10)
local MarkFimTratorista3 = createMarker(-637.041, -2182.3, 16.346-1, "checkpoint", 2, 0, 255, 0, 10)
local MarkFimTratorista4 = createMarker(-515.914, -2159.321, 55.018-1, "checkpoint", 2, 0, 255, 0, 10)
local MarkFimTratorista5 = createMarker(-416.867, -2203.872, 59.615-1, "checkpoint", 2, 0, 255, 0, 10)
local MarkFimTratorista6 = createMarker(-275.398, -2097.481, 40.696-1, "checkpoint", 2, 0, 255, 0, 10)
local MarkFimTratorista7 = createMarker(-328.308, -2007.242, 27.594-1, "checkpoint", 2, 0, 255, 0, 10)
local MarkFimTratorista8 = createMarker(-337.856, -2185.543, 29.997-1, "checkpoint", 2, 0, 255, 0, 10)
local MarkFimTratorista9 = createMarker(-416.581, -2261.796, 49.245-1, "checkpoint", 2, 0, 255, 0, 10)
local MarkFimTratorista10 = createMarker(-551.646, -2334.714, 29.919-1, "checkpoint", 2, 0, 255, 0, 10)

------ Blip

local blipFimTratorista = createBlip (-712.258, -2313.395, 31.958, 56)
local blipFimTratorista2 = createBlip (-682.408, -2274.988, 19.861, 56)
local blipFimTratorista3 = createBlip (-637.041, -2182.3, 16.346, 56)
local blipFimTratorista4 = createBlip (-515.914, -2159.321, 55.018, 56)
local blipFimTratorista5 = createBlip (-416.867, -2203.872, 59.615, 56)
local blipFimTratorista6 = createBlip (-275.398, -2097.481, 40.696, 56)
local blipFimTratorista7 = createBlip (-328.308, -2007.242, 27.594, 56)
local blipFimTratorista8 = createBlip (-337.856, -2185.543, 29.997, 56)
local blipFimTratorista9 = createBlip (-416.581, -2261.796, 49.245, 56)
local blipFimTratorista10 = createBlip (-551.646, -2334.714, 29.919, 56)

--------Ped

local NpcArvore = createObject(889, -712.258, -2313.395, 31.958-2.4, 0, 0, 0)
local NpcArvore2 = createObject(889, -682.408, -2274.988, 19.861-2.4, 0, 0, 0)
local NpcArvore3 = createObject(889, -637.041, -2182.3, 16.346-2.4, 0, 0, 0)
local NpcArvore4 = createObject(889, -515.914, -2159.321, 55.018-2.4, 0, 0, 0)
local NpcArvore5 = createObject(889, -416.867, -2203.872, 59.615-2.4, 0, 0, 0)
local NpcArvore6 = createObject(889, -275.398, -2097.481, 40.696-2.4, 0, 0, 0)
local NpcArvore7 = createObject(889, -328.308, -2007.242, 27.594-2.4, 0, 0, 0)
local NpcArvore8 = createObject(889, -337.856, -2185.543, 29.997-2.4, 0, 0, 0)
local NpcArvore9 = createObject(889, -416.581, -2261.796, 49.245-2.4, 0, 0, 0)
local NpcArvore10 = createObject(889, -551.646, -2334.714, 29.919-2.4, 0, 0, 0)

setElementVisibleTo ( MarkFimTratorista, root, false )
setElementVisibleTo ( blipFimTratorista, root, false )
setElementVisibleTo ( NpcArvore, root, false )
setElementVisibleTo ( MarkFimTratorista2, root, false )
setElementVisibleTo ( blipFimTratorista2, root, false )
setElementVisibleTo ( NpcArvore2, root, false )
setElementVisibleTo ( MarkFimTratorista3, root, false )
setElementVisibleTo ( blipFimTratorista3, root, false )
setElementVisibleTo ( NpcArvore3, root, false )
setElementVisibleTo ( MarkFimTratorista4, root, false )
setElementVisibleTo ( blipFimTratorista4, root, false )
setElementVisibleTo ( NpcArvore4, root, false )
setElementVisibleTo ( MarkFimTratorista5, root, false )
setElementVisibleTo ( blipFimTratorista5, root, false )
setElementVisibleTo ( NpcArvore5, root, false )
setElementVisibleTo ( MarkFimTratorista6, root, false )
setElementVisibleTo ( blipFimTratorista6, root, false )
setElementVisibleTo ( NpcArvore6, root, false )
setElementVisibleTo ( MarkFimTratorista7, root, false )
setElementVisibleTo ( blipFimTratorista7, root, false )
setElementVisibleTo ( NpcArvore7, root, false )
setElementVisibleTo ( MarkFimTratorista8, root, false )
setElementVisibleTo ( blipFimTratorista8, root, false )
setElementVisibleTo ( NpcArvore8, root, false )
setElementVisibleTo ( MarkFimTratorista9, root, false )
setElementVisibleTo ( blipFimTratorista9, root, false )
setElementVisibleTo ( NpcArvore9, root, false )
setElementVisibleTo ( MarkFimTratorista10, root, false )
setElementVisibleTo ( blipFimTratorista10, root, false )
setElementVisibleTo ( NpcArvore10, root, false )

veiculo = {}

local levelnecessario = 20 --- MUDAR AQUI LEVEL PARA EMPREGO

-------------------------------------------

function TratoristaIniciarTratorista (source)

	exports.YM_DxMessages:addBox(source, 'Digite /vtrabalhar para começar o emprego de Entregador de Tratorista', "info")
end
addEventHandler ("onMarkerHit", Tratorista, TratoristaIniciarTratorista)

function TratoristaTratorista (source)
	if not isElementWithinMarker(source, Tratorista) then 
		return 
	end
		triggerClientEvent (source, "", source)
		if not isElementWithinMarker(source, Tratorista) then 
			return 
		end
		local level = getElementData(source,"Level") or 0
		if not (level>= 20) then 
			exports.YM_DxMessages:addBox(source, "Você precisa do Level " ..levelnecessario.. " para começar esse emprego","error") 
			return 
		end
		local Encaminhamento = getElementData ( source, "Emprego" )
		if Encaminhamento == "Tratorista" then
			exports.YM_DxMessages:addBox(source, "Você começou trabalhar de entregador de Tratorista nas ruas", "info")
			setElementData(source,"Skin",id)
			setElementData(source, "Tratorista", true)
			setPedSkin(source, 27)  
			--setVehicleColor(veiculo[source], 0, 0, 0, 0)
			veiculo[source] = createVehicle (486, -578.131, -2362.696, 28.941)
			setElementData(veiculo[source],"VIP->OWNER",getPlayerName(source))
			setElementRotation(veiculo[source], 0,0,88.54)
			warpPedIntoVehicle (source, veiculo[source])
			---exports.emp_infobox:addNotification(source, "[Tratorista] Você começou emprego de Entregador de Tratorista. Faça as entrega nas residência da população", "info")
			exports.YM_DxMessages:addBox(source, "Os locais são as bolinhas amarelas que aparecem no GPS. Derrube todas as árvores marcadas.!", "info")		
			setElementVisibleTo ( MarkFimTratorista, source, true )
			setElementVisibleTo ( blipFimTratorista, source, true )
		else
			exports.YM_DxMessages:addBox(source, "Você Precisa Ser Encaminhado Da Agência De Empregos", "error")
	end	
end
addCommandHandler("vtrabalhar", TratoristaTratorista)
-----------------------------------------

function Emprego ( source )
if getElementData(source, "Tratorista", true) then
outputChatBox( "/trabalhar Para trabalhar de Tratorista, /sairemprego Para sair do emprego",source,255,255,255,true)
outputChatBox( "Derrube as árvores marcadas em todos blips de bolinha amarela até o final",source,255,255,255,true)
else      				 
 end
				  end
addCommandHandler("emprego", Emprego )

---------------------------

function TratoristaChego (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	outputChatBox( "Você chegou ao primeiro marker, aguarde alguns segundos para o próximo marker",source,255,255,255,true)
	setElementVisibleTo ( MarkFimTratorista, source, false )
	setElementVisibleTo ( blipFimTratorista, source, false )
	setElementVisibleTo ( NpcArvore, source, false )
	setElementVisibleTo ( MarkFimTratorista2, source, true )
	setElementVisibleTo ( blipFimTratorista2, source, true )
	setElementVisibleTo ( NpcArvore2, source, true )
givePlayerMoney (source, 0)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista,1000,1,source)
	setElementFrozen ( vehicle, true )
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista, TratoristaChego)

function TratoristaChego2 (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	outputChatBox( "Você chegou ao segundo marker, aguarde alguns segundos para o próximo marker",source,255,255,255,true)
	setElementVisibleTo ( MarkFimTratorista2, source, false )
	setElementVisibleTo ( blipFimTratorista2, source, false )
	setElementVisibleTo ( NpcArvore2, source, false )
	setElementVisibleTo ( MarkFimTratorista3, source, true )
	setElementVisibleTo ( blipFimTratorista3, source, true )
	setElementVisibleTo ( NpcArvore3, source, true )
	givePlayerMoney (source, 0)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista,1000,1,source)
	setElementFrozen ( vehicle, true )
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista2, TratoristaChego2)

			
function TratoristaChego3 (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	outputChatBox( "Você chegou ao terceiro marker, aguarde alguns segundos para o próximo marker",source,255,255,255,true)
	setElementVisibleTo ( MarkFimTratorista3, source, false )
	setElementVisibleTo ( blipFimTratorista3, source, false )
	setElementVisibleTo ( NpcArvore3, source, false )
	setElementVisibleTo ( MarkFimTratorista4, source, true )
	setElementVisibleTo ( blipFimTratorista4, source, true )
	setElementVisibleTo ( NpcArvore4, source, true )
	givePlayerMoney (source, 0)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista,1000,1,source)
	setElementFrozen ( vehicle, true )
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista3, TratoristaChego3)

			
function TratoristaChego4 (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	outputChatBox( "Você chegou ao quarto marker, aguarde alguns segundos para o próximo marker",source,255,255,255,true)
	setElementVisibleTo ( MarkFimTratorista4, source, false )
	setElementVisibleTo ( blipFimTratorista4, source, false )
	setElementVisibleTo ( NpcArvore4, source, false )
	setElementVisibleTo ( MarkFimTratorista5, source, true )
	setElementVisibleTo ( blipFimTratorista5, source, true )
	setElementVisibleTo ( NpcArvore5, source, true )
	givePlayerMoney (source, 0)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista,1000,1,source)
	setElementFrozen ( vehicle, true )
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista4, TratoristaChego4)

			
function TratoristaChego5 (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	outputChatBox( "Você chegou ao quinto marker, aguarde alguns segundos para o próximo marker",source,255,255,255,true)
	setElementVisibleTo ( MarkFimTratorista5, source, false )
	setElementVisibleTo ( blipFimTratorista5, source, false )
	setElementVisibleTo ( NpcArvore5, source, false )
	setElementVisibleTo ( MarkFimTratorista6, source, true )
	setElementVisibleTo ( blipFimTratorista6, source, true )
	setElementVisibleTo ( NpcArvore6, source, true )
	givePlayerMoney (source, 0)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista,1000,1,source)
	setElementFrozen ( vehicle, true )
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista5, TratoristaChego5)

---

function TratoristaChego6 (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	outputChatBox( "Você chegou ao sexto marker, aguarde alguns segundos para o próximo marker",source,255,255,255,true)
	setElementVisibleTo ( MarkFimTratorista6, source, false )
	setElementVisibleTo ( blipFimTratorista6, source, false )
	setElementVisibleTo ( NpcArvore6, source, false )
	setElementVisibleTo ( MarkFimTratorista7, source, true )
	setElementVisibleTo ( blipFimTratorista7, source, true )
	setElementVisibleTo ( NpcArvore7, source, true )
	givePlayerMoney (source, 0)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista,1000,1,source)
	setElementFrozen ( vehicle, true )
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista6, TratoristaChego6)

---
function TratoristaChego7 (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	outputChatBox( "Você chegou ao sétimo marker, aguarde alguns segundos para o próximo marker",source,255,255,255,true)
	setElementVisibleTo ( MarkFimTratorista7, source, false )
	setElementVisibleTo ( blipFimTratorista7, source, false )
	setElementVisibleTo ( NpcArvore7, source, false )
	setElementVisibleTo ( MarkFimTratorista8, source, true )
	setElementVisibleTo ( blipFimTratorista8, source, true )
	setElementVisibleTo ( NpcArvore8, source, true )
	givePlayerMoney (source, 0)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista,1000,1,source)
	setElementFrozen ( vehicle, true )
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista7, TratoristaChego7)

---

function TratoristaChego8 (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	outputChatBox( "Você chegou ao oitavo marker, aguarde alguns segundos para o próximo marker",source,255,255,255,true)
	setElementVisibleTo ( MarkFimTratorista8, source, false )
	setElementVisibleTo ( blipFimTratorista8, source, false )
	setElementVisibleTo ( NpcArvore8, source, false )
	setElementVisibleTo ( MarkFimTratorista9, source, true )
	setElementVisibleTo ( blipFimTratorista9, source, true )
	setElementVisibleTo ( NpcArvore9, source, true )
	givePlayerMoney (source, 0)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista,1000,1,source)
	setElementFrozen ( vehicle, true )
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista8, TratoristaChego8)

----

function TratoristaChego9 (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	outputChatBox( "Você chegou ao nono marker, aguarde alguns segundos para o próximo marker",source,255,255,255,true)
	setElementVisibleTo ( MarkFimTratorista9, source, false )
	setElementVisibleTo ( blipFimTratorista9, source, false )
	setElementVisibleTo ( NpcArvore9, source, false )
	setElementVisibleTo ( MarkFimTratorista10, source, true )
	setElementVisibleTo ( blipFimTratorista10, source, true )
	setElementVisibleTo ( NpcArvore, source10, true )
	givePlayerMoney (source, 0)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista,1000,1,source)
	setElementFrozen ( vehicle, true )
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista9, TratoristaChego9)


--- Fim			
function TratoristaChego10 (source)
	if veiculo[source] and isElement(veiculo[source]) and getElementData (source, "Tratorista", true) then
	exports.YM_DxMessages:addBox(source, 'Você completou todo trabalho e recebeu R$7000 no total', "info")
	setElementVisibleTo ( MarkFimTratorista10, source, false )
	setElementVisibleTo ( blipFimTratorista10, source, false )
	setElementVisibleTo ( NpcArvore10, source, false )
	givePlayerMoney (source, 7000)
	local vehicle = getPedOccupiedVehicle(source)
	setTimer(unfreezeTratorista2,1000,1,source)
	destroyElement(veiculo[source])
end
end
addEventHandler ("onMarkerHit", MarkFimTratorista10, TratoristaChego10)


function unfreezeTratorista(source)
	local vehicle = getPedOccupiedVehicle(source)

	setElementFrozen ( vehicle, false )

	exports.YM_DxMessages:addBox(source, 'Continue a rota!', "info")

end

function unfreezeTratorista2(source)
	local vehicle = getPedOccupiedVehicle(source)

	setElementFrozen ( vehicle, false )

	exports.YM_DxMessages:addBox(source, 'Você pode retornar a derrubar árvores retornando na maleta e digitando /trabalhar novamente!', "info")

end
	

function SaiuVehTratorista (source)
if (veiculo[source]) and isElement(veiculo[source]) then
	   	setElementData(source, "Encaminhamento", false)
exports.YM_DxMessages:addBox(source, 'Você desistiu do trabalho e o  caminhão foi recolhido.!', "info")
setElementData(source, "Tratorista", false)
Skin = getElementData(source,"Skin")
setElementModel ( source, Skin, 0)
setElementData(source,"Skin",0)
setElementVisibleTo ( MarkFimTratorista, source, false )
setElementVisibleTo ( blipFimTratorista, source, false )
setElementVisibleTo ( NpcArvore, source, false )
setElementVisibleTo ( MarkFimTratorista2, source, false )
setElementVisibleTo ( blipFimTratorista2, source, false )
setElementVisibleTo ( NpcArvore2, source, false )
setElementVisibleTo ( MarkFimTratorista3, source, false )
setElementVisibleTo ( blipFimTratorista3, source, false )
setElementVisibleTo ( NpcArvore3, source, false )
setElementVisibleTo ( MarkFimTratorista4, source, false )
setElementVisibleTo ( blipFimTratorista4, source, false )
setElementVisibleTo ( NpcArvore4, source, false )
setElementVisibleTo ( MarkFimTratorista5, source, false )
setElementVisibleTo ( blipFimTratorista5, source, false )
setElementVisibleTo ( NpcArvore5, source, false )
setElementVisibleTo ( MarkFimTratorista6, source, false )
setElementVisibleTo ( blipFimTratorista6, source, false )
setElementVisibleTo ( NpcArvore6, source, false )
setElementVisibleTo ( MarkFimTratorista7, source, false )
setElementVisibleTo ( blipFimTratorista7, source, false )
setElementVisibleTo ( NpcArvore7, source, false )
setElementVisibleTo ( MarkFimTratorista8, source, false )
setElementVisibleTo ( blipFimTratorista8, source, false )
setElementVisibleTo ( NpcArvore8, source, false )
setElementVisibleTo ( MarkFimTratorista9, source, false )
setElementVisibleTo ( blipFimTratorista9, source, false )
setElementVisibleTo ( NpcArvore9, source, false )
setElementVisibleTo ( MarkFimTratorista10, source, false )
setElementVisibleTo ( blipFimTratorista10, source, false )
setElementVisibleTo ( NpcArvore10, source, false )
destroyElement(veiculo[source])
end
end
addEventHandler ("onVehicleExit", root, SaiuVehTratorista)

function rreemjobs (source)
	if getElementData(source, "Tratorista", true) then
	local vehicle = getPedOccupiedVehicle(source)

exports.YM_DxMessages:addBox(source, 'Você desistiu do trabalho de Tratorista.', "info")
setElementData(source, "Tratorista" , false )
local Skin = getElementData(source,"Skin")
setElementModel ( source, Skin )
setElementData(source,"Skin",0)
setElementVisibleTo ( MarkFimTratorista, source, false )
setElementVisibleTo ( blipFimTratorista, source, false )
setElementVisibleTo ( NpcArvore, source, false )
setElementVisibleTo ( MarkFimTratorista2, source, false )
setElementVisibleTo ( blipFimTratorista2, source, false )
setElementVisibleTo ( NpcArvore2, source, false )
setElementVisibleTo ( MarkFimTratorista3, source, false )
setElementVisibleTo ( blipFimTratorista3, source, false )
setElementVisibleTo ( NpcArvore3, source, false )
setElementVisibleTo ( MarkFimTratorista4, source, false )
setElementVisibleTo ( blipFimTratorista4, source, false )
setElementVisibleTo ( NpcArvore4, source, false )
setElementVisibleTo ( MarkFimTratorista5, source, false )
setElementVisibleTo ( blipFimTratorista5, source, false )
setElementVisibleTo ( NpcArvore5, source, false )
setElementVisibleTo ( MarkFimTratorista6, source, false )
setElementVisibleTo ( blipFimTratorista6, source, false )
setElementVisibleTo ( NpcArvore6, source, false )
setElementVisibleTo ( MarkFimTratorista7, source, false )
setElementVisibleTo ( blipFimTratorista7, source, false )
setElementVisibleTo ( NpcArvore7, source, false )
setElementVisibleTo ( MarkFimTratorista8, source, false )
setElementVisibleTo ( blipFimTratorista8, source, false )
setElementVisibleTo ( NpcArvore8, source, false )
setElementVisibleTo ( MarkFimTratorista9, source, false )
setElementVisibleTo ( blipFimTratorista9, source, false )
setElementVisibleTo ( NpcArvore9, source, false )
setElementVisibleTo ( MarkFimTratorista10, source, false )
setElementVisibleTo ( blipFimTratorista10, source, false )
setElementVisibleTo ( NpcArvore10, source, false )
destroyElement(vehicle)
end
end
addCommandHandler("sairemprego",rreemjobs)

function infoJob (source)
	local Encaminhamento = getElementData ( source, "Emprego" )
	if Encaminhamento == "Tratorista" then
		if isElementVisibleTo (blip_trab, source) then
			exports.YM_DxMessages:addBox(source, "[Tratorista] Você desmarcou o seu Trabalho do GPS!", "info")
			setElementVisibleTo(blip_trab, source, false)
		else
			exports.YM_DxMessages:addBox(source, "[Tratorista] Você marcou o seu Trabalho do GPS!","success")
			setElementVisibleTo(blip_trab, source, true)
		end
	end
end
addCommandHandler("infos", infoJob)