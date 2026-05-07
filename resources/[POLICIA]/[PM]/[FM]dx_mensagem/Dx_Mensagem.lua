local sx,sy = guiGetScreenSize()
local px,py = 1360,768
local x2,y2 = (sx/px), (sy/py)
local dxfont2_font = dxCreateFont("font/fonte.ttf", y2*10)

messages = {}

function renderMensages()       
    tickJ = getTickCount()
    if #messages > 1 then
        table.remove(messages, 1)
    end 
    
    for i, v in ipairs(messages) do
    	local xx = dxGetTextWidth(v[1], 1.00, dxfont2_font, true)
		exports["[FM]Blur"]:dxDrawBluredRectangle(x2*10, y2*490 + (i*y2*-44), x2*xx + 16, y2*38, tocolor(255, 255, 255, 255))
        dxDrawRectangle(x2*10, y2*490 + (i*y2*-44), x2*xx + 16, y2*38, tocolor(0, 0, 0, 130), false)

        dxDrawText(v[1]:gsub("#%x%x%x%x%x%x", ""), x2*17, y2*500 + (i*y2*-44), x2*417, y2*686, tocolor(0, 0, 0, 120), 1.00, dxfont2_font, "left", "top", false, false, false, true, false)
        dxDrawText(v[1], x2*17, y2*500 + (i*y2*-44), x2*417, y2*686, tocolor(254, 254, 254, 210), 1.00, dxfont2_font, "left", "top", false, false, false, true, false)
       
        if tickJ >= v[2] then
            messages[i][3] = v[3]-2
            if v[3] <= 5 then
                table.remove(messages,i)
            end
        end	
    end
end
addEventHandler("onClientRender", root, renderMensages) 

function addNotification(message, type)
    tickJ = getTickCount()
    table.insert(messages, {message, tickJ+13000, 255, type})
end
addEvent("addNotification", true)
addEventHandler("addNotification", resourceRoot, addNotification)