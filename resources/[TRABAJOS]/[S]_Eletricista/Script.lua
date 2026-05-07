function Loja ()
Lojatxd = engineLoadTXD ( "factory_door.txd" )
engineImportTXD ( Lojatxd, 2885 )

end
addEventHandler( "onClientResourceStart", getResourceRootElement(getThisResource()), Loja )

function Loja1 ()
Lojatxd = engineLoadTXD ( "sw_sheds.txd" )
engineImportTXD ( Lojatxd, 12943 )

end
addEventHandler( "onClientResourceStart", getResourceRootElement(getThisResource()), Loja1 )