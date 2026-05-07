function ReplaceCar()
txd = engineLoadTXD('freight.txd', 537)
engineImportTXD(txd, 537)
dff = engineLoadDFF('freight.dff', 537)
engineReplaceModel(dff, 537)
end
addEventHandler( 'onClientResourceStart', getResourceRootElement(getThisResource()), ReplaceCar)