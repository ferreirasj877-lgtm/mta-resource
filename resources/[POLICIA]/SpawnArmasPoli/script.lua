Grupo = "Policial"
Pegar_Armas = createPickup ( 1596.6796875, -1679.435546875, 18.629688262939, 3, 1252, 1 )

function Entrar_Pickup ( pickup )
    if pickup == Pegar_Armas then
	    cancelEvent ( )
		if isObjectInACLGroup ("user."..getAccountName ( getPlayerAccount ( source ) ), aclGetGroup ( Grupo ) ) then
	    	giveWeapon ( source, 3, 1 )
	    	giveWeapon ( source, 23, 2000 ) -- Pistola
	    	giveWeapon ( source, 29, 2000 ) -- Sla
	    	giveWeapon ( source, 31, 2000 ) -- AK
	    	giveWeapon ( source, 34, 2000 ) -- Paraquedas
			setPedArmor ( source, 200 )
			setElementHealth ( source, 200 )
		end
	end
end
addEventHandler ( "onPlayerPickupHit", getRootElement ( ), Entrar_Pickup )

function Mensagem_HypeSCR ( Jogador, Texto, Tipo )
    exports.Hype_MensagemDX:outputDx ( Jogador, Texto, Tipo )
end