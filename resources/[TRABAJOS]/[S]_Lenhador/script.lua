-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart',resourceRoot,function () 
txd = engineLoadTXD( '578.txd' ) 
engineImportTXD( txd, 455 ) 
dff = engineLoadDFF('578.dff', 455) 
engineReplaceModel( dff, 455 )
end)
