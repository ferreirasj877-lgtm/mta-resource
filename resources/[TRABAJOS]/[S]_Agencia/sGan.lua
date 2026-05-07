function Pegar_Emprego (source, Trab, Level, Hab)
	local Trabalho = getElementData ( source, "Emprego" ) or "Desempregado"
	local Level_Player = tonumber(getElementData(source, "Level")) or 0  
	if Level_Player >= tonumber(Level) then 
		if Trabalho == Trab then 		
			exports.YM_DxMessages:addBox(source, "Você Já Trabalha Como: "..Trab..".", "error") return end
			setElementData ( source, "Emprego", Trab )
				exports.YM_DxMessages:addBox(source, "Voce Agora Trabalha De "..Trab..". De /infos, Para marcar seu Local de Trabalho", "success")
	else
                exports.YM_DxMessages:addBox(source, "Seu level e muito baixo para o trabalho: "..Trab.."", "error")
	end
end
addEvent("MTZ:Pegar_Emprego", true)
addEventHandler("MTZ:Pegar_Emprego", root, Pegar_Emprego)

--[[
         ><><><><><><><><><><><><><><><><><><><><
         ><          Demissao Trabalho         ><
         ><><><><><><><><><><><><><><><><><><><><
--]]

function Pedir_Demissao (source)
	local Trab = getElementData ( source, "Emprego" ) or "Desempregado"
	if Trabalho == "Desempregado" then triggerClientEvent(source, "BoxManager", root, "info", "Selecione o Emprego Desejado") return end
	setElementData ( source, "Emprego", "Desempregado" )
	exports.YM_DxMessages:addBox(source, "Voce se demitiu de "..Trab.."", "success")
end
addEvent("MTZ:Pedir_Demissao", true)
addEventHandler("MTZ:Pedir_Demissao", root, Pedir_Demissao)