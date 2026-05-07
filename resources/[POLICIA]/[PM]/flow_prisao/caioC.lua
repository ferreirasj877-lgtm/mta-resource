local screen = {guiGetScreenSize()} local x, y = (screen[1]/1366), (screen[2]/768) local artSelects = {} local minutes = 0 local motivo = ''

edit = {
    {guiCreateEdit(screen[1] - 1000, screen[2] - 1000, 0, 0, '', false), x * 532, y * 347, x * 250, y * 41},
}

local editF = guiCreateEdit(screen[1] - 1000, screen[2] - 1000, 0, 0, '', false)
guiSetVisible(editF, false)

for i=1, #edit do
    guiSetVisible(edit[i][1], false)
end

setDevelopmentMode(true)

barrasArtigos = {
    {x * 885.35, y * 317.82, x * 180.95, y * 17.97, x * 885.35, y * 317.82, x * 791, y * 303},
    {x * 885.35, y * 340.78, x * 180.95, y * 17.97, x * 885.35, y * 340.78, x * 791, y * 331},
    {x * 885.35, y * 363.74, x * 180.95, y * 17.97, x * 885.35, y * 363.74, x * 791, y * 358},
    {x * 885.35, y * 386.69, x * 180.95, y * 17.97, x * 885.35, y * 386.69, x * 791, y * 386},
    {x * 885.35, y * 409.65, x * 180.95, y * 17.97, x * 885.35, y * 409.65, x * 791, y * 413},
    {x * 885.35, y * 432.61, x * 180.95, y * 17.97, x * 885.35, y * 432.61, x * 791, y * 441},
    {x * 885.35, y * 455.57, x * 180.95, y * 17.97, x * 885.35, y * 455.57, x * 791, y * 468},
}

proximaPagina = 0
maxLinhas = #barrasArtigos

function drawPainel ()
    local alpha = interpolateBetween(0, 0, 0, 255, 0, 0, ((getTickCount() - tick) / 800), 'Linear')
    dxDrawImage(x * 453, y * 269, x * 408, y * 229, 'files/prisao.png', 0, 0, 0, tocolor(255, 255, 255, alpha), false)
    dxDrawImage(x * 532, y * 416, x * 250, y * 41, 'files/button-prender.png', 0, 0, 0, (isMouseInPosition(x * 532, y * 416, x * 250, y * 41) and tocolor(192, 142, 242, alpha) or tocolor(196, 196, 196, alpha)), false)
    dxDrawText((editSelect == 1 and guiGetText(edit[1][1])..'|' or guiGetText(edit[1][1])), x * 400, y * 400, x * 780, y * 332, tocolor(77, 77, 77, 255), 1.00, 'clear', 'right', 'center', false, false, false, false, false)

    dxDrawImage(x * 867, y * 266, x * 216, y * 235.18, 'files/base.png', 0, 0, 0, tocolor(255, 255, 255, alpha), false)
    linha = 0
    for i, v in ipairs(config.artigos) do
        if (i > proximaPagina and linha < maxLinhas) then
            linha = linha + 1
            dxDrawRectangle(barrasArtigos[linha][1], barrasArtigos[linha][2], barrasArtigos[linha][3], barrasArtigos[linha][4], tocolor(135, 135, 135, alpha), false)
            dxDrawImage(barrasArtigos[linha][1] + 4, barrasArtigos[linha][2] + 4, x * 10.97, y * 9.98, 'files/circulo.png', 0, 0, 0, (artSelects[i] and tocolor(0, 255, 0, alpha) or tocolor(51, 51, 51, alpha)), false)
            dxDrawText('Artigo '..v[1]..' ('..v[2]..' meses)', barrasArtigos[linha][1] + 20, barrasArtigos[linha][2] + 5, 0, 0, tocolor(255, 255, 255, 255), 0.9, 'arial')
        end
    end

end

function drawFianca ()
    local alpha = interpolateBetween(0, 0, 0, 255, 0, 0, ((getTickCount() - tick) / 800), 'Linear')
    dxDrawImage(x * 518, y * 286, x * 348, y * 196, 'files/fianca.png', 0, 0, 0, tocolor(255, 255, 255, alpha), false)
    dxDrawImage(x * 563, y * 426, x * 250, y * 41, 'files/button-liberar.png', 0, 0, 0, (isMouseInPosition(x * 563, y * 418, x * 250, y * 41) and tocolor(192, 142, 242, alpha) or tocolor(196, 196, 196, alpha)), false)
    dxDrawText((editSelect == 1 and guiGetText(editF)..'|' or guiGetText(editF)), x * 563, y * 359, x * 805, y * 401, tocolor(255, 255, 255, 255), 1.00, 'default', 'right', 'center', false, false, false, false, false)
    dxDrawText((price ~= nil and 'Passaporte '..passaporte..' custa '..formatNumber(price, '.')..' para ser liberado' or 'Pressione enter para saber o valor da fiança'), x * 562, y * 397, x * 813, y * 429, tocolor(255, 255, 255, 255), 1.00, 'default', 'center', 'center', false, false, false, false, false)
end

addEvent('Caio.onSetPassaporteAndPrice', true)
addEventHandler('Caio.onSetPassaporteAndPrice', root,
    function (id, money)
        if (id) and (money) then
            passaporte = tonumber(id)
            price = tonumber(money)
        end
    end
)

bindKey('enter', 'down',
    function()
        if isEventHandlerAdded('onClientRender', root, drawFianca) then
            triggerServerEvent('Caio.onBuscarPrice', localPlayer, localPlayer, guiGetText(editF))
        end
    end
)

function drawText ()
    local tempo = interpolateBetween(timerz, 0, 0, 0, 0, 0, ((getTickCount() - tick2) / timerz), 'Linear')
    local minute, second = convertTime(tempo)
    if minute < 10 then minute = '0'..minute end
    if second < 10 then second = '0'..second end
    dxDrawTextOnElement(localPlayer, '#FFFFFFVocê está preso por #C13FFF'..minute..' #FFFFFFminutos e #C13FFF'..second..' #FFFFFFsegundos.', 1.1, 10, 255, 255, 255, 255, 2, 'clear')
    if (tempo == 0) then
        removeEventHandler('onClientRender', root, drawText)
    end
end

function formatNumber(number, sep)
	assert(type(tonumber(number))=="number", "Bad argument @'formatNumber' [Expected number at argument 1 got "..type(number).."]")
	assert(not sep or type(sep)=="string", "Bad argument @'formatNumber' [Expected string at argument 2 got "..type(sep).."]")
	local money = number
	for i = 1, tostring(money):len()/3 do
		money = string.gsub(money, "^(-?%d+)(%d%d%d)", "%1"..sep.."%2")
	end
	return money
end

addEvent('Caio.onTimerPreso', true)
addEventHandler('Caio.onTimerPreso', root,
    function (timer)
        if not isEventHandlerAdded('onClientRender', root, drawText) then
            if timer and tonumber(timer) then
                addEventHandler('onClientRender', root, drawText)
                timerz = timer
                tick2 = getTickCount()
                setTimer(function ()
                    if isEventHandlerAdded('onClientRender', root, drawText) then
                        removeEventHandler('onClientRender', root, drawText)
                    end
                end, timer, 1)
            end
        else
            if timer then
                timerz = timer
                tick2 = getTickCount()
                removeEventHandler('onClientRender', root, drawText)
                addEventHandler('onClientRender', root, drawText)
            else
                removeEventHandler('onClientRender', root, drawText)
            end
        end
    end
)

function convertTime(ms) 
    local min = math.floor ( ms/60000 ) 
    local sec = math.floor( (ms/1000)%60 ) 
    return min, sec 
end

function drawHackear ()
    local alpha = interpolateBetween(0, 0, 0, 255, 0, 0, ((getTickCount() - tick) / 800), 'Linear')
    dxDrawImage(x * 498, y * 342, x * 369, y * 84, 'files/hackear.png', 0, 0, 0, tocolor(255, 255, 255, alpha), false)
end

function progressBar ()
    local barra = interpolateBetween(0, 0, 0, 100, 0, 0, ((getTickCount() - tick) / 30000), 'Linear')
    dxDrawRectangle(x * 590, y * 689, x * 186, y * 32, tocolor(0, 0, 0, 162), false)
    dxDrawRectangle(x * 590, y * 689, x * 186 / 100 * barra, y * 32, tocolor(161, 41, 255, 162), false)
    dxDrawText('Hackeando: '..math.floor(barra)..'%', x * 589, y * 688, x * 776, y * 721, tocolor(255, 255, 255, 255), 1.00, 'default', 'center', 'center', false, false, false, false, false)
end

addEventHandler('onClientKey', root,
    function ()
        if isEventHandlerAdded('onClientRender', root, progressBar) then
            cancelEvent()
        end
    end
)

addEvent('Caio.onAddProgressBar', true)
addEventHandler('Caio.onAddProgressBar', root,
    function ()
        if not isEventHandlerAdded('onClientRender', root, progressBar) then
            tick = getTickCount()
            removeEventHandler('onClientRender', root, drawHackear)
            addEventHandler('onClientRender', root, progressBar)
            setTimer(function()
                if isEventHandlerAdded('onClientRender', root, progressBar) then
                    removeEventHandler('onClientRender', root, progressBar)
                    triggerServerEvent('Caio.onHackearPrisao', localPlayer, localPlayer)
                end
            end, 30000, 1)
        end
    end
)

bindKey('enter', 'down',
    function ()
        if isEventHandlerAdded('onClientRender', root, drawHackear) then
            triggerServerEvent('Caio.onAddProgressBarServer', localPlayer, localPlayer)
        end
    end
)

addEvent('Caio.onOpenPainelHackear', true)
addEventHandler('Caio.onOpenPainelHackear', root,
    function ()
        if not isEventHandlerAdded('onClientRender', root, drawHackear) then
            tick = getTickCount()
            addEventHandler('onClientRender', root, drawHackear)
        else
            removeEventHandler('onClientRender', root, drawHackear)
        end
    end
)

addEvent('Caio.onOpenRemoveHackear', true)
addEventHandler('Caio.onOpenRemoveHackear', root,
    function ()
        if isEventHandlerAdded('onClientRender', root, drawHackear) then
            removeEventHandler('onClientRender', root, drawHackear)
        end
    end
)

addEvent('Caio.onPanelPM', true)
addEventHandler('Caio.onPanelPM', root,
    function ()
        if not isEventHandlerAdded('onClientRender', root, drawPainel) then
            addEventHandler('onClientRender', root, drawPainel)
            showCursor(true)
            for i=1, #edit do
                guiSetVisible(edit[i][1], true)
                guiSetText(edit[i][1], '')
            end
            tick = getTickCount()
        else
            removeEventHandler('onClientRender', root, drawPainel)
            showCursor(false)
            for i=1, #edit do
                guiSetVisible(edit[i][1], false)
            end
        end
    end
)

addEvent('Caio.onPanelFianca', true)
addEventHandler('Caio.onPanelFianca', root,
    function ()
        if not isEventHandlerAdded('onClientRender', root, drawFianca) then
            addEventHandler('onClientRender', root, drawFianca)
            showCursor(true)
            guiSetVisible(editF, true)
            guiSetText(editF, '')
            tick = getTickCount()
        else
            removeEventHandler('onClientRender', root, drawFianca)
            showCursor(false)
            guiSetVisible(editF, false)
        end
    end
)

bindKey('backspace', 'down',
    function ()
        if isEventHandlerAdded('onClientRender', root, drawPainel) then
            removeEventHandler('onClientRender', root, drawPainel)
            showCursor(false)
            for i=1, #edit do
                guiSetVisible(edit[i][1], false)
            end
        elseif isEventHandlerAdded('onClientRender', root, drawFianca) then
            removeEventHandler('onClientRender', root, drawFianca)
            showCursor(false)
            guiSetVisible(editF, false)
        end
    end
)

addEventHandler('onClientClick', root,
    function (button, state)
        if (button == 'left') and (state == 'down') then
            if isEventHandlerAdded('onClientRender', root, drawPainel) then
                if isMouseInPosition(x * 532, y * 416, x * 250, y * 41) then
                    triggerServerEvent('Caio.onPrenderPlayer', localPlayer, localPlayer, guiGetText(edit[1][1]), minutes, motivo)
                    playSoundFrontEnd(1)
                else

                    linha = 0
                    for i, v in ipairs(config.artigos) do
                        if (i > proximaPagina and linha < maxLinhas) then
                            linha = linha + 1
                            if isMouseInPosition(barrasArtigos[linha][1] + 4, barrasArtigos[linha][2] + 4, x * 10.97, y * 9.98) then
                                if (artSelects[i] == true) then
                                    minutes = minutes - tonumber(v[2])
                                    artSelects[i] = false
                                else
                                    minutes = minutes + tonumber(v[2])
                                    artSelects[i] = true
                                end
                                updateReason()
                                break
                            end
                        end
                    end

                    for i, v in ipairs(edit) do
                        if isMouseInPosition(v[2], v[3], v[4], v[5]) then
                            if guiEditSetCaretIndex(v[1], string.len(guiGetText(v[1]))) then
                                editSelect = i
                                guiBringToFront(v[1])
                                guiSetInputMode('no_binds_when_editing') 
                                playSoundFrontEnd(1)
                                return
                            end
                        end
                    end
                    editSelect = 0
                end
            elseif isEventHandlerAdded('onClientRender', root, drawFianca) then
                if isMouseInPosition(x * 563, y * 359, x * 250, y * 41) then
                    if guiEditSetCaretIndex(editF, string.len(guiGetText(editF))) then
                        editSelect = 1
                        guiBringToFront(editF)
                        guiSetInputMode('no_binds_when_editing') 
                        playSoundFrontEnd(1)
                        return
                    end
                elseif isMouseInPosition(x * 563, y * 418, x * 250, y * 41) then
                    triggerServerEvent('Caio.onLiberarFianca', localPlayer, localPlayer, price, passaporte)
                else
                    editSelect = 0
                end
            end
        end
    end
)

function UpDown (b)
    if isEventHandlerAdded('onClientRender', root, drawPainel) then
        if isMouseInPosition(x * 867, y * 266, x * 216, y * 235.18) then
            if (b == 'mouse_wheel_down') then
                proximaPagina = proximaPagina + 1
                if (proximaPagina > #config.artigos - maxLinhas) then
                    proximaPagina = #config.artigos - maxLinhas
                end
            elseif (b == 'mouse_wheel_up')  then
                if (proximaPagina > 0) then
                    proximaPagina = proximaPagina - 1
                end
            end
        end
    end
end
bindKey('mouse_wheel_up', 'down', UpDown)
bindKey('mouse_wheel_down', 'down', UpDown)

function updateReason ()
    motivo = ''
    for i, v in ipairs(config.artigos) do
        if (artSelects[i] == true) then
            if motivo == '' then
                motivo = v[1]
            else
                motivo = motivo..', '..v[1]
            end
        end
    end
end

function getArtigosSelect()
    count = 0
    for i, v in ipairs(config.artigos) do
        if (artSelects[i] == true) then
            count = count + 1
        end
    end
    return count
end

function dxDrawTextOnElement(TheElement,text,height,distance,R,G,B,alpha,size,font,...)
	local x, y, z = getElementPosition(TheElement)
	local x2, y2, z2 = getCameraMatrix()
	local distance = distance or 20
	local height = height or 1

	if (isLineOfSightClear(x, y, z+2, x2, y2, z2, ...)) then
		local sx, sy = getScreenFromWorldPosition(x, y, z+height)
		if(sx) and (sy) then
			local distanceBetweenPoints = getDistanceBetweenPoints3D(x, y, z, x2, y2, z2)
			if(distanceBetweenPoints < distance) then
				dxDrawText(text, sx+2, sy+2, sx, sy, tocolor(R or 255, G or 255, B or 255, alpha or 255), (size or 1)-(distanceBetweenPoints / distance), font or 'arial', 'center', 'center', false, false, false, true)
			end
		end
	end
end

function isMouseInPosition(x,y,w,h)
	if isCursorShowing() then
		local sx,sy = guiGetScreenSize()
		local cx,cy = getCursorPosition()
		local cx,cy = (cx*sx),(cy*sy)
		if (cx >= x and cx <= x+w) and (cy >= y and cy <= y+h) then
			return true
		end
	end
end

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