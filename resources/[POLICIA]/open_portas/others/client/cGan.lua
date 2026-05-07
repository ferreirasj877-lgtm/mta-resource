local screenW, screenH = guiGetScreenSize()
local resW, resH = 1360, 768
local x, y = (screenW/resW), (screenH/resH)

local font = dxCreateFont("others/fonts/font_medium.ttf", 7.8)



function dxmenunomes()
    for i,v in ipairs(portas.portas) do
        local eff  = interpolateBetween(80, 0, 0, 255, 0, 0, ((getTickCount()) / 2500), "SineCurve")
        dxDrawColorText("Pressione #00ff73'"..BIND.."'#ffffff abrir/fechar", v[4], v[5], v[6], v[3], tocolor(255, 255, 255, eff), 1.00, font)
   end
end
addEventHandler("onClientRender", root, dxmenunomes)


function openportas ()
for i,v in ipairs(portas.portas) do 
local rx, ry = getScreenFromWorldPosition( v[4], v[5], v[6] )
local xr, yr, zr = getElementPosition(localPlayer)
local dis = getDistanceBetweenPoints3D( v[4], v[5], v[6], xr, yr, zr )
if dis <= v[3] then
triggerServerEvent("AbrirPortas", localPlayer, v[2])
end
end
end
bindKey(BIND, "down", openportas)


function dxDrawColorText(text, x, y, z, distance, color, scale, font) 
    if (getDistanceBetweenPoints3D(x, y, z, getElementPosition(getLocalPlayer()))) < distance then
    local rx = {getScreenFromWorldPosition( x, y, z )}
    local xx = dxGetTextWidth(text, 1.00, font, true)
    if rx[1] and rx[2] and rx[3] then
        dxDrawImage(rx[1]-82, rx[2]-16, xx + 50, 35, "others/gfx/main.png", 0, 0, 0, tocolor(36, 36, 36, 255), false)
        dxDrawText(text, rx[1], rx[2]-1, rx[1], rx[2], color, scale, font, "center", "center", false, false, false, true, false)
        end    
    end
end

function convertNumber ( number )  
    local formatted = number   
    while true do       
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1.%2')     
        if ( k==0 ) then       
            break   
        end   
    end   
    return formatted 
end


function isCursorOnElement( posX, posY, width, height )
    if isCursorShowing( ) then
      local mouseX, mouseY = getCursorPosition( )
      local clientW, clientH = guiGetScreenSize( )
      local mouseX, mouseY = mouseX * clientW, mouseY * clientH
      if ( mouseX > posX and mouseX < ( posX + width ) and mouseY > posY and mouseY < ( posY + height ) ) then
        return true
      end
    end
    return false
end


function isEventHandlerAdded( sEventName, pElementAttachedTo, func )
    if 
        type( sEventName ) == 'string' and 
        isElement( pElementAttachedTo ) and 
        type( func ) == 'function' 
    then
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

---

function roundedRectangle(x, y, w, h, borderColor, bgColor, postGUI)
	if (x and y and w and h) then
		if (not borderColor) then
			borderColor = tocolor(0, 255, 0, 200);
		end
		
		if (not bgColor) then
			bgColor = borderColor;
		end
		
		--> Background
		dxDrawRectangle(x, y, w, h, bgColor, postGUI);
		
		--> Border
		dxDrawRectangle(x + 2, y - 1, w - 4, 1, borderColor, postGUI); -- top
		dxDrawRectangle(x + 2, y + h, w - 4, 1, borderColor, postGUI); -- bottom
		dxDrawRectangle(x - 1, y + 2, 1, h - 4, borderColor, postGUI); -- left
		dxDrawRectangle(x + w, y + 2, 1, h - 4, borderColor, postGUI); -- right
	end
end

function convertTime(ms) 
    local min = math.floor ( ms/60000 ) 
    local sec = math.floor( (ms/1000)%60 ) 
    return min, sec 
end