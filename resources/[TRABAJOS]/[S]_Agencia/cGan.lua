
createBlip(1167.20239, -1680.30762, 14.02048,23)

local screenW,screenH = guiGetScreenSize()
local resW,resH = 1366,768
local x,y =  (screenW/resW), (screenH/resH)

local Font_1 = dxCreateFont("fonts/font.ttf", y*11)
local Font_5 = dxCreateFont("fonts/font.ttf", y*18)
local Font_2 = dxCreateFont("fonts/font1.ttf", y*11)
local Font_3 = dxCreateFont("fonts/fontNick.ttf", y*10)
local Font_4 = dxCreateFont("fonts/OpenSans-Bold.ttf", y*11)

local Font_6 = dxCreateFont("fonts/font.ttf", y*15)

------------- ############################################ -------------
------------- #     Edite aqui (Level)      # -------------
------------- ############################################ -------------

Trabalhos = {
    {"Lixeiro", 0}, -- 1 Emprego, Level
    {"Pizzaboy", 0}, -- 2 Emprego, Level
    {"Carregador", 1}, -- 3 Emprego, Level
    {"Sedex", 4}, -- 4 Emprego, Level    
    {"Taxista", 5}, -- 5 Emprego, Level
	{"Eletricista", 6}, -- 6 Emprego, Level
	{"Entregador", 7}, -- 7 Emprego, Level
	{"Onibus", 9}, -- 8 Emprego, Level
	{"Maquinista", 10}, -- 9 Emprego, Level
	{"Petroleiro", 12}, -- 10 Emprego, Level 

	
    {"Açougueiro", 17}, -- 11 Emprego, Level
    {"Leiteiro", 25}, -- 12 Emprego, Level
    {"Pescaria", 0}, -- 13 Emprego, Level
    {"Lenhador", 35}, -- 14 Emprego, Level    
    {"Mineirador", 50}, -- 15 Emprego, Level
	{"Piloto de Aviao", 80}, -- 16 Emprego, Level
}
	                               --===================================--
                                  -------------- PED/AGENCIA --------------
                                   --===================================--

local rootElement = getRootElement() 
local screenWidth, screenHeight = guiGetScreenSize() 
local maxrange = 20 

local Agencia = createPed (2, 1405.9803466797, -1703.1059570312, 13.6484375)

setElementFrozen(Agencia, true)
setElementRotation(Agencia, -0, 0, 178.000488)


                                   --===================================--
emprego = 0 

function dxClick(_, state)
	if isEventHandlerAdded("onClientRender", getRootElement(), Dx_Agencia) then 
	if isCursorOnElement(x*298, y*163, x*121, y*165) and state == "down" then
		emprego = 1
	elseif isCursorOnElement(x*460, y*163, x*121, y*165) and state == "down" then
		emprego = 2
	elseif isCursorOnElement(x*621, y*163, x*121, y*165) and state == "down" then
		emprego = 3
	elseif isCursorOnElement(x*779, y*163, x*121, y*165) and state == "down" then
		emprego = 4
	elseif isCursorOnElement(x*938, y*163, x*121, y*165) and state == "down" then
		emprego = 5
	elseif isCursorOnElement(x*297, y*349, x*121, y*165) and state == "down" then
		emprego = 6
	elseif isCursorOnElement(x*459, y*350, x*121, y*165) and state == "down" then
		emprego = 7
	elseif isCursorOnElement(x*618, y*350, x*121, y*165) and state == "down" then
		emprego = 8
	elseif isCursorOnElement(x*778, y*349, x*121, y*165) and state == "down" then
		emprego = 9
	elseif isCursorOnElement(x*936, y*351, x*121, y*165) and state == "down" then
		emprego = 10		
		end
	end
end


function dxClick2(_, state)
	if isEventHandlerAdded("onClientRender", getRootElement(), Dx_Agencia2) then 
	if isCursorOnElement(x*299, y*165, y*121, y*165) and state == "down" then
		emprego = 11
	elseif isCursorOnElement(x*458, y*162, x*121, y*165) and state == "down" then
		emprego = 12
	elseif isCursorOnElement(x*618, y*164, x*121, y*165) and state == "down" then
		emprego = 13
	elseif isCursorOnElement(x*779, y*163, x*121, y*165) and state == "down" then
		emprego = 14
	elseif isCursorOnElement(x*939, y*162, x*121, y*165) and state == "down" then
		emprego = 15
	elseif isCursorOnElement(x*540, y*347, x*121, y*165) and state == "down" then
		emprego = 16
	elseif isCursorOnElement(x*697, y*351, x*121, y*165) and state == "down" then
		emprego = 17
		end
	end
end

function agencia()
local screenx, screeny, worldx, worldy, worldz = getCursorPosition()
local px, py, pz = getCameraMatrix()
local hit, x, y, z, elementHit = processLineOfSight ( px, py, pz, worldx, worldy, worldz )
local tx, ty, tz = getElementPosition(localPlayer) 
local rx, ry, rz = getElementPosition(Agencia) 
local distancia = getDistanceBetweenPoints3D(tx, ty, tz, rx, ry, rz) 
	if not isEventHandlerAdded("onClientRender", root, Dx_Agencia) then
		if not isEventHandlerAdded("onClientRender", root, Dx_Agencia2) then
      if (distancia < 2)  then 
        if hit then
            if elementHit == Agencia then
				 addEventHandler ("onClientRender", root, Dx_Agencia)
				 --addEventHandler ("onClientRender", root, Dx_Agencia2)
                 showCursor(true)
			addEventHandler("onClientClick", getRootElement(), dxClick)
			addEventHandler("onClientClick", getRootElement(), dxClick2)
            end 
         end
    end
end
end
end
addEventHandler("onClientClick", root, agencia)

function dxDrawTextOnElement(TheElement,text,height,distance,R,G,B,alpha,size,font, ...)
    local x, y, z = getElementPosition(TheElement)
    local x2, y2, z2 = getCameraMatrix()
    local distance = distance or 20
    local height = height or 1
    local value1 = 2
    local value2 = 2

    if (isLineOfSightClear(x, y, z+2, x2, y2, z2, ...)) then
        local sx, sy = getScreenFromWorldPosition(x, y, z+height)
        if(sx) and (sy) then
            local distanceBetweenPoints = getDistanceBetweenPoints3D(x, y, z, x2, y2, z2)
            if(distanceBetweenPoints < distance) then
                dxDrawText(text, sx+value1, sy+value2, sx, sy, tocolor(R or 255, G or 255, B or 255, alpha or 255), (size or 1)-(distanceBetweenPoints / distance), font or "arial", "center", "center", false, false, false, true, false)
            end
        end
    end
end

function wolrdTexts()
 dxDrawTextOnElement(Agencia," 「 Agência de #FF0000empregos 」",1, 20, 255, 255, 255, 255, 1, Font_5)
end
addEventHandler("onClientRender", rootElement, wolrdTexts)

function cancelPedDamage(attacker)
  cancelEvent() 
end
addEventHandler("onClientPedDamage", Agencia, cancelPedDamage)

	                               --=======================================--
                                  -------------- ABRIR / FECHAR ---------------
                                   --=======================================--

function Abrir_agencia ()
	if isEventHandlerAdded("onClientRender", getRootElement(), Dx_Agencia) then return end
	if isEventHandlerAdded("onClientRender", getRootElement(), Dx_Agencia2) then return end
	showCursor(true)
	addEventHandler("onClientRender", root, Dx_Agencia)
	addEventHandler("onClientClick", getRootElement(), dxClick)
	addEventHandler("onClientClick", getRootElement(), dxClick2)
end
addEvent("MTZ:Abrir", true)
addEventHandler("MTZ:Abrir", root, Abrir_agencia)



function CloseAgencia ()
	if isEventHandlerAdded("onClientRender", getRootElement(), Dx_Agencia) then  
		if isEventHandlerAdded("onClientRender", getRootElement(), Dx_Agencia2) then  
		showCursor(false)
		removeEventHandler("onClientRender", root, Dx_Agencia)
		removeEventHandler("onClientRender", root, Dx_Agencia2)
		emprego = 0
	end
end
end



	                               --=======================================--
                                  -------------- Interface Painel -------------
                                   --=======================================--
                             
function Dx_Agencia ()
    dxDrawImage(x*3, y*2, x*1353, y*756, "imgs/pag1.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
    if emprego == 1 then
        dxDrawImage(x*298, y*163, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
    elseif emprego == 2 then
    	dxDrawImage(x*460, y*163, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	elseif emprego == 3 then
		dxDrawImage(x*621, y*163, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	elseif emprego == 4 then
		dxDrawImage(x*779, y*163, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	elseif emprego == 5 then
		dxDrawImage(x*938, y*163, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	elseif emprego == 6 then
		dxDrawImage(x*297, y*349, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	elseif emprego == 7 then
		dxDrawImage(x*459, y*350, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	elseif emprego == 8 then
		dxDrawImage(x*618, y*350, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	elseif emprego == 9 then
		dxDrawImage(x*778, y*349, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	elseif emprego == 10 then
		dxDrawImage(x*936, y*351, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)		
    end
end

function Dx_Agencia2 ()
    dxDrawImage(x*3, y*2, x*1353, y*756, "imgs/pag2.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
    if emprego == 11 then
        dxDrawImage(x*299, y*165, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), true)
    elseif emprego == 12 then
		dxDrawImage(x*458, y*162, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), true)
	elseif emprego == 13 then
		dxDrawImage(x*618, y*164, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), true)
	elseif emprego == 14 then
		dxDrawImage(x*779, y*164, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), true)
	elseif emprego == 15 then
		dxDrawImage(x*939, y*162, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), true)
	elseif emprego == 16 then
		dxDrawImage(x*540, y*347, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), true)
	elseif emprego == 17 then
		dxDrawImage(x*697, y*351, x*121, y*165, "imgs/borda.png", 0, 0, 0, tocolor(255, 255, 255, 255), true)
    end
end


function Pegar_Trabalho ( _,state )
	if isEventHandlerAdded("onClientRender", getRootElement(), Dx_Agencia) then  
		if state == "down" then
			if isCursorOnElement(x*1089, y*78, x*54, y*40) then -- Fechar Agencia
				removeEventHandler("onClientClick", getRootElement(), dxClick)
				removeEventHandler("onClientClick", getRootElement(), dxClick2)
				removeEventHandler("onClientRender", root, Dx_Agencia)
				removeEventHandler("onClientRender", root, Dx_Agencia2)
				CloseAgencia () 
				showCursor(false)
			end
			if isCursorOnElement(x*495, y*540, x*168, y*29) then -- Pegar emprego
				if emprego == 1 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Lixeiro", 0)
				elseif emprego == 2 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Pizzaboy", 1)
				elseif emprego == 3 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Carregador", 3)
				elseif emprego == 4 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Sedex", 4)
				elseif emprego == 5 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Taxista", 5)
				elseif emprego == 6 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Eletricista", 6)
				elseif emprego == 7 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Entregador De Imoveis", 7)
				elseif emprego == 8 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Onibus", 9)
				elseif emprego == 9 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Maquinista", 10)
				elseif emprego == 10 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Petroleiro", 12)
				elseif emprego == 0 then				   
					exports.YM_DxMessages:addBox( "Selecione o Emprego Que Você Deseja..!","info")
				end
			elseif isCursorOnElement(x*682, y*540, x*168, y*29) then -- Demitir
				playSoundFrontEnd(12)
				triggerServerEvent("MTZ:Pedir_Demissao", root, localPlayer)
				elseif isCursorOnElement(x*1055, y*537, x*90, y*61) then -- Demitir
					playSoundFrontEnd(12)
					 addEventHandler("onClientRender", root, Dx_Agencia2)
					 removeEventHandler("onClientRender", root, Dx_Agencia)     
					 CloseAgencia () 	 
			end
		end	
	end
end
addEventHandler ( "onClientClick", root, Pegar_Trabalho )


function Pegar_Trabalho2 ( _,state )
	if isEventHandlerAdded("onClientRender", getRootElement(), Dx_Agencia2) then  
		if state == "down" then
			if isCursorOnElement(x*1089, y*78, x*54, y*40) then -- Fechar Agencia
				removeEventHandler("onClientClick", getRootElement(), dxClick)
				removeEventHandler("onClientClick", getRootElement(), dxClick2)
				removeEventHandler("onClientRender", root, Dx_Agencia)
				removeEventHandler("onClientRender", root, Dx_Agencia2)
				CloseAgencia () 
				showCursor(false)
				
			end
			if isCursorOnElement(x*495, y*540, x*168, y*29) then -- Pegar emprego
				if emprego == 11 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Açougueiro", 17)
				elseif emprego == 12 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Leiteiro", 25)
				elseif emprego == 13 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Pescaria", 30)
				elseif emprego == 14 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Tratorista", 35)
				elseif emprego == 15 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Lenhador", 40)
				elseif emprego == 16 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Mineirador", 50)
				elseif emprego == 17 then  
					triggerServerEvent("MTZ:Pegar_Emprego", root, localPlayer, "Piloto de Aviao", 80)
				elseif emprego == 0 then				   
					exports.YM_DxMessages:addBox( "Selecione o Emprego Que Você Deseja" ,"info")
				end
			elseif isCursorOnElement(x*682, y*540, x*168, y*29) then -- Demitir
			    playSoundFrontEnd(12)
				 triggerServerEvent("MTZ:Pedir_Demissao", root, localPlayer)
			elseif isCursorOnElement(x*157, y*537, x*90, y*61) then -- Demitir
				playSoundFrontEnd(12)
				addEventHandler("onClientRender", root, Dx_Agencia)
				removeEventHandler("onClientRender", root, Dx_Agencia2)     
				CloseAgencia () 	 
			end
		end	
	end
end
addEventHandler ( "onClientClick", root, Pegar_Trabalho2 )



	                               --=============================--
                                   ------------- IGNORA ------------
                                   --=============================--

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-

addEventHandler("onClientKey", root, 
	function (button, press)
    if isEventHandlerAdded("onClientRender", getRootElement(), Dx_Agencia) then  
			if button == "F1" or button == "F2" or button == "F3" or button == "F5" or button == "F6" or button == "F7" or button == "F9" or button == "F10" or button == "F11" or button == "F12" or button == "t" or button == "p" or button == "m" then
				cancelEvent()
			end
		end
	end
)

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-
						  
function isEventHandlerAdded( sEventName, pElementAttachedTo, func )
	if type( sEventName ) == 'string' and isElement( pElementAttachedTo ) and type( func ) == 'function' then
		local aAttachedFunctions = getEventHandlers( sEventName, pElementAttachedTo )
		if type( aAttachedFunctions ) == 'table' and #aAttachedFunctions > 0 then
			for i, v in ipairs( aAttachedFunctions ) do
				if v == func then
					return true
				end
			end
		end
	end
	return false
end

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-

local x,y = guiGetScreenSize()
function isCursorOnElement(x, y, w, h)
	if (not isCursorShowing()) then
		return false
	end
	local mx, my = getCursorPosition()
	local fullx, fully = guiGetScreenSize()
	cursorx, cursory = mx*fullx, my*fully
	if cursorx > x and cursorx < x + w and cursory > y and cursory < y + h then
		return true
	else
		return false
	end
end

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-

function cursorPosition(x, y, width, height)
	if (not isCursorShowing()) then
		return false
	end
	local sx, sy = guiGetScreenSize()
	local cx, cy = getCursorPosition()
	local cx, cy = (cx*sx), (cy*sy)
	if (cx >= x and cx <= x + width) and (cy >= y and cy <= y + height) then
		return true
	else
		return false
	end
end