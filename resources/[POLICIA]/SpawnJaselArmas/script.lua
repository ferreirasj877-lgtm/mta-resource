Grupo = "JFPolice"
Pegar_Armas = createPickup ( 1580.7941894531,-1647.8109130859,19.007499694824, 3, 1252, 1 )

function Entrar_Pickup ( pickup )
    if pickup == Pegar_Armas then
	    cancelEvent ( )
		if isObjectInACLGroup ("user."..getAccountName ( getPlayerAccount ( source ) ), aclGetGroup ( Grupo ) ) then
	    	giveWeapon ( source, 17, 30 )
	    	giveWeapon ( source, 24, 999 ) -- Pistola
	    	giveWeapon ( source, 26, 999 ) -- Sla
	    	giveWeapon ( source, 31, 999 ) -- AK
	    	giveWeapon ( source, 46, 999 ) -- Paraquedas
	        giveWeapon ( source, 34, 999 ) -- Paraquedas
                giveWeapon ( source, 28, 999 ) -- Paraquedas
	    giveWeapon ( source, 46, 999 ) -- Paraquedas
			setPedArmor ( source, 100 )
			setElementHealth ( source, 100 )
		end
	end
end
addEventHandler ( "onPlayerPickupHit", getRootElement ( ), Entrar_Pickup )

function Mensagem_HypeSCR ( Jogador, Texto, Tipo )
    exports.Hype_MensagemDX:outputDx ( Jogador, Texto, Tipo )
end