-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart',resourceRoot,function () 
txd = engineLoadTXD( 'swat.txd' ) 
engineImportTXD( txd, 288 ) 
dff = engineLoadDFF('swat.dff', 288) 
engineReplaceModel( dff, 288 )
end)
