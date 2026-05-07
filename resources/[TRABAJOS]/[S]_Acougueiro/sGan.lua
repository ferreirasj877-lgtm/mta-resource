local meats = {}
local boxes = {}



addEvent("givePlayerMeat",true)
addEventHandler("givePlayerMeat",getRootElement(),function(playerSource)
	if not isElement(meats[playerSource]) then
		meats[playerSource] = createObject(2806,0,0,0)
		setObjectScale(meats[playerSource],0.7)
		setElementCollisionsEnabled(meats[playerSource], false)
		setElementInterior(meats[playerSource],getElementInterior(playerSource))
		setElementDimension(meats[playerSource],getElementDimension(playerSource))
		exports.bone_attach:attachElementToBone(meats[playerSource],playerSource,12, 0.10, 0.05, 0.15, 0, 80, 80)
		setElementData(playerSource,"meat",meats[playerSource])
		setPedAnimation(playerSource, "CARRY", "crry_prtial", 0, true, false, true, true)
		setElementData(playerSource,"isMeatInHand",true)
	end
end)

addEvent("takePlayerMeat",true)
addEventHandler("takePlayerMeat",getRootElement(),function(playerSource)
	if isElement(meats[playerSource]) then
		exports.bone_attach:detachElementFromBone(meats[playerSource])
		destroyElement(meats[playerSource])
		meats[playerSource] = false
		setPedAnimation(playerSource,"CARRY","putdwn",1100,false,false,false,false)
		setElementData(playerSource,"isMeatInHand",false)
		toggleControl(playerSource,"fire", true)
		toggleControl(playerSource,"sprint", true)
		toggleControl(playerSource,"crouch", true)
		toggleControl(playerSource,"jump", true)
	end
end)

addEvent("givePlayerBox",true)
addEventHandler("givePlayerBox",getRootElement(),function (playerSource)
	if not isElement(boxes[playerSource] ) then
		boxes[playerSource] = createObject(1271,0,0,0)
		setObjectScale(boxes[playerSource],0.7)
		setElementInterior(boxes[playerSource],getElementInterior(playerSource))
		setElementDimension(boxes[playerSource],getElementDimension(playerSource))
		exports.bone_attach:attachElementToBone(boxes[playerSource],playerSource,12,0.2,0.2,0.2,0,90,65)
		setPedAnimation(playerSource, "CARRY", "crry_prtial", 0, true, false, true, true)
		setElementData(playerSource,"isBoxInHand",true)
	end
end)

addEvent("takePlayerBox",true)
addEventHandler("takePlayerBox",getRootElement(),function(playerSource)
	if isElement(boxes[playerSource]) then
		exports.bone_attach:detachElementFromBone(boxes[playerSource])
		destroyElement(boxes[playerSource])
		boxes[playerSource] = false
		setPedAnimation(playerSource,"CARRY","putdwn",1100,false,false,false,false)
		setElementData(playerSource,"isBoxInHand",false)
		toggleControl(playerSource,"fire", true)
		toggleControl(playerSource,"sprint", true)
		toggleControl(playerSource,"crouch", true)
		toggleControl(playerSource,"jump", true)
	end
end)

local entrar = createMarker(2501.84863, -1494.78955, 24.00000,"cylinder",1,65, 105, 225, 30)
local sair = createMarker(965.03198, 2107.87915, 1011.0-0.85,"cylinder",1,65, 105, 225,60)
local blip_trab = createBlipAttachedTo (entrar, 56)
setElementVisibleTo (blip_trab, root, false)
setElementDimension(sair,48)
setElementInterior(sair,1)

function entrar1 (source)
    setElementInterior(source, 1, 962.68292, 2107.75903, 1011.03027)
    setElementDimension(source, 48)
end
addEventHandler ("onMarkerHit", entrar, entrar1)

function sair1 (source)
        setElementInterior(source, 0, 2501.76709, -1497.24475, 24.00000)
        setElementDimension(source, 0)
		takeWeapon(source, 2, 999999)
end
addEventHandler ("onMarkerHit", sair, sair1)

---------------

local marker_machete = createMarker (961.408203125, 2098.9658203125, 1011-0.5, "cylinder", 0.6, 16, 111, 231, 50)
setElementInterior(marker_machete,1)
setElementDimension(marker_machete,48)

local marker_emprego = createMarker (960.48828125, 2098.9658203125, 1011-0.5, "cylinder", 0.6, 16, 111, 231, 50)
setElementInterior(marker_emprego,1)
setElementDimension(marker_emprego,48)

---------------


---------------
function infosJob (source)
	local Encaminhamento = getElementData ( source, "Emprego" )
	if Encaminhamento == "Açougueiro" then
		if isElementVisibleTo (blip_trab, source) then 
			setElementVisibleTo (blip_trab, source, false)
			exports.YM_DxMessages:addBox(source, " Seu emprego foi desmarcado do GPS!", "info")
		elseif isElementVisibleTo (blip_trab, source) == false then
			setElementVisibleTo (blip_trab, source, true)
			exports.YM_DxMessages:addBox(source, " Seu emprego foi marcado no GPS!", "info")
		end
	end
end
addCommandHandler ("infos", infosJob)


function msg_buy(source)
	if isElementWithinMarker(source, marker_machete) then
		exports.YM_DxMessages:addBox(source, " Use /equipar para pegar seu facão", "info")
	end
end
addEventHandler("onMarkerHit", marker_machete, msg_buy)

function msg_emprego ( source )
if getElementData(source, "Acougueiro", true) then
exports.YM_DxMessages:addBox(source, "/acotrabalhar Para iniciar o emprego de açougueiro, você precisa estar encaminhado da agencia de empregos.", "info")
exports.YM_DxMessages:addBox(source, "Para sair do emprego vá até a agência e selecione outro emprego.", "info")
else

exports.YM_DxMessages:addBox(source, "/acotrabalhar Para iniciar o emprego de açougueiro", "info")
end
end
addEventHandler("onMarkerHit", marker_emprego, msg_emprego)

function equipar(source) 			
local Encaminhamento = getElementData ( source, "Emprego" )
local Arma = getPedWeapon(source)
	if isElementWithinMarker(source, marker_machete) then
	    if Arma == 2 then
			if Encaminhamento == "Açougueiro" then
				exports.YM_DxMessages:addBox(source, " Você equipou seu facão", "success")
			giveWeapon(source, 2, 1)
			else
			exports.YM_DxMessages:addBox(source, " Primeiro pegue o emprego", "info")
			end
		else
		exports.YM_DxMessages:addBox(source, " Você já pegou seu equipamento", "info")
	    end
	end
end
addCommandHandler("equipar", equipar)

function emprego(source) 			

	local Encaminhamento = getElementData ( source, "Emprego" )
	if Encaminhamento == "Açougueiro" then
		if isElementWithinMarker(source, marker_emprego) then
			exports.YM_DxMessages:addBox(source, " Você Virou um Açogueiro entre dentro da camara fria e começe a cortar as carnes!", "success")
			setElementData ( source, "Açougueiro", 1)
		end
	else 
		exports.YM_DxMessages:addBox(source, "Você Precisa Ser Encaminhado Da Agencia De Empregos", "error")
	end
end
addCommandHandler("acotrabalhar", emprego)


function givemaitmoney()
local aleatorio = math.random(300,500)
givePlayerMoney(source,aleatorio)
exports.YM_DxMessages:addBox(source, "Você ganhou R$"..aleatorio..",00", "info")
end
addEvent("vz_GiveMoney", true)
addEventHandler("vz_GiveMoney", root, givemaitmoney)   