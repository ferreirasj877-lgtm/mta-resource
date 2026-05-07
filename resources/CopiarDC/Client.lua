local DiscordLink = "https://discord.gg/jJRPBMpTHa"  --<<<<<     Coloque o link do discord entre as "aspas"..
local Botao = "J"  --<<<<<     Coloque o Botão que irá abrir o painel entre as "aspas"..

local screenH, screenW = guiGetScreenSize()
local x, y = (screenH/1366), (screenW/768)
local Font = dxCreateFont("gfx/Roboto-Condensed.ttf", 13) 


cor = {}  
function PainelDc()

    cor[1] = tocolor(0, 0, 0, 0)
    if isCursorOnElement(x*633, y*416, x*100, y*30) then  
        cor[1] = tocolor(30,144,255, 0)
    end

    cor[2] = tocolor(255, 255, 255, 0)
    if isCursorOnElement(x*797, y*290, x*23, y*22) then 
        cor[2] = tocolor(255, 0, 0, 0)
    end



    dxDrawImage(x*710, y*210, x*190, y*210, "gfx/Logo.png", 0, 0, 0, tocolor(255, 255, 255, 255), true)
    dxDrawImage(x*445, y*221, x*480, y*400, "gfx/Fundo.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)


end


Painelstt = false 

function OpenPainel()  
    if Painelstt == false then 
        addEventHandler("onClientRender", getRootElement(), PainelDc)
        Painelstt = true
        showCursor(true)

    else  
        removeEventHandler("onClientRender", getRootElement(), PainelDc)
        Painelstt = false
        showCursor(false)

    end 
end 
bindKey(Botao, "down", OpenPainel)


function onClientButtonClick(Button, State)
    if Painelstt == true and Button == "left" and State == "down" then 
        if isCursorOnElement(x*530, y*558, x*300, y*45) then
            setClipboard(""..DiscordLink.."")
            outputChatBox("#FFFFFF[#0000CDLink De Nuestro#FFFFFF] #FFFFFF Discord Copiado !", 255, 255, 255, true)
            removeEventHandler("onClientRender", getRootElement(), PainelDc)
            Painelstt = false
            showCursor(false)

        elseif isCursorOnElement(x*797, y*310, x*23, y*22) then
            removeEventHandler("onClientRender", getRootElement(), PainelDc)
            Painelstt = false
            showCursor(false)
        else
        end 
    end 
end 
addEventHandler("onClientClick", getRootElement(), onClientButtonClick)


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