--[[
===========================================================
# Minha página: https://www.facebook.com/TioSteinScripter/#
#      ╔════╗╔══╗╔═══╗     ╔═══╗╔════╗╔═══╗╔══╗╔═╗─╔╗     #
#      ║╔╗╔╗║╚╣─╝║╔═╗║     ║╔═╗║║╔╗╔╗║║╔══╝╚╣─╝║║╚╗║║     #
#      ╚╝║║╚╝─║║─║║─║║     ║╚══╗╚╝║║╚╝║╚══╗─║║─║╔╗╚╝║     #
#      ──║║───║║─║║─║║     ╚══╗║──║║──║╔══╝─║║─║║╚╗║║     #
#      ──║║──╔╣─╗║╚═╝║     ║╚═╝║──║║──║╚══╗╔╣─╗║║─║║║     #
#      ──╚╝──╚══╝╚═══╝     ╚═══╝──╚╝──╚═══╝╚══╝╚╝─╚═╝     #
===========================================================
--]]

------------------ Markers 
local Entrar_Loja = createMarker(2105.48291, -1806.41614, 13.55469 -1, "cylinder", 1.1, 16, 102, 231, 50)
local SairLoja = createMarker(372.34, -133.511, 1001.492 -1, "cylinder", 1.1, 16, 102, 231, 50)
setElementInterior(SairLoja, 5)
setElementDimension(SairLoja, 9)
local Blip = createBlipAttachedTo ( Entrar_Loja, 10 )

function entrar (source)

    setElementPosition(source, 371.102, -130.268, 1001.492)
    setElementInterior(source, 5)
	setElementDimension(source, 9)
	
	
end
addEventHandler("onMarkerHit",Entrar_Loja,entrar)


function sair (source)
 if getElementDimension(source) ~= 9 then return end
    setElementPosition(source, 2101.03760, -1806.21838, 13.55469)
    setElementInterior(source, 0)
	setElementDimension(source, 0)

end
addEventHandler("onMarkerHit",SairLoja,sair)

local AbrirPainel = createMarker(376.498, -118.819, 1001.5  -1,"cylinder",1.1, 16, 102, 231, 50) 
setElementInterior(AbrirPainel, 5)
setElementDimension(AbrirPainel, 9)

------ Abrir Loja

function AbrirLoja (source)
 if getElementDimension(source) ~= 9 then return end
triggerClientEvent(source, "TS:PainelAlimentos", source)
end
addEventHandler("onMarkerHit",AbrirPainel,AbrirLoja)

------------- Config

function ComprarAlimento (source, Alimento_Selecionado, Preco)
local Valor = tonumber(Preco)
local Quantidade = getElementData(source, "TS:"..Alimento_Selecionado.."") or 0
if getPlayerMoney(source) >= Valor then
triggerClientEvent(source, "addNotification", root, "#0037FF✘#ffffffINFO#0037FF✘➺ #ffffffVocê comprou um "..Alimento_Selecionado.."!")
setElementData(source, "TS:"..Alimento_Selecionado.."", Quantidade +1)
takePlayerMoney(source, Valor)
else
triggerClientEvent(source, "addNotification", root, "#0037FF✘#ffffffINFO#0037FF✘➺ #ffffffDinheiro insuficiente!")
end
end
addEvent("TS:ComprarAlimento", true)
addEventHandler("TS:ComprarAlimento", root, ComprarAlimento)
