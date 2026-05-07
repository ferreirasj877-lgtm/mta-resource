Grupo = "Policial"
Pegar_Armas = createPickup ( 1596.9189453125,-1704.0672607422,18.629688262939, 3, 1252, 1 )

function Entrar_Pickup ( pickup )
    if pickup == Pegar_Armas then
	    cancelEvent ( )
		if isObjectInACLGroup ("user."..getAccountName ( getPlayerAccount ( source ) ), aclGetGroup ( Grupo ) ) then
	    	giveWeapon ( source, 5, 1 )
	    	giveWeapon ( source, 23, 999 ) -- Pistola
	    	giveWeapon ( source, 27, 999 ) -- Sla
	    	giveWeapon ( source, 30, 999 ) -- AK
	    	giveWeapon ( source, 46, 999 ) -- Paraquedas
                giveWeapon ( source, 29, 999 ) -- Paraquedas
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