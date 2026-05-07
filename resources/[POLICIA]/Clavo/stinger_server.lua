function onCreateStinger(x, y, z, rx, ry, rz)
	stinger = createObject(2899, x, y, z+0.1, rx, ry, rz)
	setElementData(stinger, "isStinger", true)
	triggerClientEvent( "onCreateStinger", getRootElement(), x, y, z)
	stingerPlant(source)
end
addEvent( "onCreateStinger", true )
addEventHandler( "onCreateStinger", getRootElement(), onCreateStinger)

function stingerPlant(player)
	setPedAnimation(player, "BOMBER", "BOM_plant", 3000, false, false, false)
	setTimer(setPedAnimation, 2000, 1, player)
end
