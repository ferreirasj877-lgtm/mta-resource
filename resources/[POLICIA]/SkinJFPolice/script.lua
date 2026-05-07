-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart',resourceRoot,function () 
txd = engineLoadTXD( 'ByBetinho.txd' ) 
engineImportTXD( txd, 286 ) 
dff = engineLoadDFF('ByBetinho.dff', 286) 
engineReplaceModel( dff, 286 )
end)
