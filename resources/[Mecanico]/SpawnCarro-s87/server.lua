 

policeEX = { [525]=true } --ID DEL Carro
 policeEXSkins = { [50]=true,[50]=true } --

 function enterVehicle ( player, seat, jacked ) 
    if ( policeEX[getElementModel(source)] ) and ( not policeEXSkins[getElementModel(player)] ) then 
        cancelEvent()
        outputChatBox ( "(ERROR) Necesitas tener el skin para sacar a este vehículo", player, 255, 0, 0, true ) --CHAT
    end
	
end
addEventHandler ( "onVehicleStartEnter", getRootElement(), enterVehicle ) 

---Proteçao Carro

	function enterVehicle (player, seat, jacked) 
	local accName = getAccountName ( getPlayerAccount ( player ) )
	if not isObjectInACLGroup("user."..accName, aclGetGroup ("Mecanico")) and getElementModel(source) == 416 then 
	cancelEvent()                                                                                        
		outputChatBox ( "(ERROR) ¡Solo los miembros Del MC pueden ingresar a este vehículo!", player )
	end
end
addEventHandler ( "onVehicleStartEnter", getRootElement(), enterVehicle ) 


-------CREAR CARRO -------

local markerEX = createMarker(1034.2008056641, -1022.0341186523, 32.096347808838 -1,"cylinder", 2, 0,0,255, 100) --PSICION DEL MARKER DE CREAR EL CARRO

function vehicle(thePlayer)
local Deadusergroup = getAccountName(getPlayerAccount(thePlayer))
if isObjectInACLGroup("user."..Deadusergroup, aclGetGroup("Everyone")) then ---MUDAR O 'Everyone' q é a ACL Q VAI PODER PEGAR O CARRO
if ( policeEXSkins[getElementModel(thePlayer)] ) then 
 
    if getElementType(thePlayer) == "player" then
    if isPedInVehicle(thePlayer)==true then return end
      --   if isElement( veh ) then destroyElement( veh ) end --(Funçao Desativada) = Nao Ativar
     local x,y,z = getElementPosition(thePlayer)
         veh = createVehicle(525, x,y,z) --- ID Del CARRO
		 setVehicleRotation(veh, 0, 0, 90) ---Rotacion
		 setElementHealth (veh, 1000) ---Daño Del Carro
         warpPedIntoVehicle(thePlayer, veh)
else
end
else
 outputChatBox ("(ERROR) Necesitas tener el skin para entrar a este vehículo",thePlayer,255, 0, 0) --- CHAT
end
end
end
addEventHandler("onMarkerHit", markerEX, vehicle)


-------DESTRUIR CARRO -------

local destroyEX = createMarker (1034.2463378906, -1017.7520751953, 32.096347808838 -1, "cylinder", 4, 255, 0, 0, 100) ---MARKER DE DESTRUIR CARRO
function destruirEX ( hitElement, mDim )
    local elementType = getElementType( hitElement )
		if elementType == "vehicle" then do
		if ( policeEX[getElementModel(hitElement)] ) then
		destroyElement(hitElement)
end
end
end
end
addEventHandler ("onMarkerHit", destroyEX, destruirEX)