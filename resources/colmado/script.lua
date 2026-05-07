function replaceModel()
  txd = engineLoadTXD("colmado.txd", 3273 )
  engineImportTXD(txd, 3273)
  dff = engineLoadDFF("colmado.dff", 3273 )
  engineReplaceModel(dff, 3273)
  col= engineLoadCOL ( "colmado.col" )
  engineReplaceCOL ( col, 3273 )
end
addEventHandler ( "onClientResourceStart", getResourceRootElement(getThisResource()), replaceModel)
