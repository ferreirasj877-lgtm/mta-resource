function replaceModel()
TXD = engineLoadTXD ( "data/billbrd01_lan.txd" )
engineImportTXD ( TXD, 4230 )
TXD = engineLoadTXD ( "data/lanbloke.txd" )
engineImportTXD ( TXD, 3975, 3976 )
-- www.Mods-br-MTA.blogspot.com.br

end
addEventHandler ( "onClientResourceStart", getResourceRootElement(getThisResource()), replaceModel)
addCommandHandler ( "reloadmod", replaceModel )
