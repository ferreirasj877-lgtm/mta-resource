-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart',resourceRoot,function () 
txd = engineLoadTXD( '50.txd' ) 
engineImportTXD( txd, 50 ) 
dff = engineLoadDFF('50.dff', 50) 
engineReplaceModel( dff, 50 )
end)
