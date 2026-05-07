zombiehunterpickup55555 = createPickup (1044.7253417969, -983.09039306641 , 32.182285308838, 3, 1275, 1000 ) ----- AQUÍ SE PONEN LAS COORDENADAS DEL LUGAR DONDE SERÁ EL APARICIÓN DE LA SKINS
function zombiehunterskinpickup55555 ( thePlayer )
		local nomeAcc = getAccountName (getPlayerAccount (thePlayer)) 
	if isObjectInACLGroup ("user."..nomeAcc, aclGetGroup("Mecanico")) then -- AQUI TENDRAS QUEN PONER EL NOMBRE DEL GRUPO ACL QUE QUIERES EN A SKINS "CV,PCC,PM, etc..."
		setElementModel (thePlayer, 50) -- AQUI COLOCARAS EN ID DE LA SKINS QUE QUIERES
	else --Se não estiver na ACL "Policial", faz o seguinte:
		outputChatBox ("(Error)Solo Mecanicos¡", thePlayer, 255, 0, 0, true) --Manda isso em vermelho, onde "Exército Brasileiro" fica em verde e o resto vermelho. Manda isso somente para quem executou o comando.
	end --Finaliza o If e o Else.
end
addEventHandler ( "onPickupUse", zombiehunterpickup55555, zombiehunterskinpickup55555 )
addEventHandler ("onPickupUse", getRootElement(), 

function (playerWhoUses)
  if (source == zombiehunterpickup55555) then
    setPlayerNametagText (playerWhoUses, "" .. getPlayerName (playerWhoUses))
    setElementData (playerWhoUses, "job", "farm")
  end
end)