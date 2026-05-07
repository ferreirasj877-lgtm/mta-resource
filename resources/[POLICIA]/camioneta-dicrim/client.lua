function replaceModel() 
  txd = engineLoadTXD("crv04.txd", 598 )
  engineImportTXD(txd, 598)
  dff = engineLoadDFF("crv04.dff", 598 )
  engineReplaceModel(dff, 598)
end
addEventHandler ( "onClientResourceStart", getResourceRootElement(getThisResource()), replaceModel)

addCommandHandler ( "reloadcar", replaceModel )