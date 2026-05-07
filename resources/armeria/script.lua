-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart',resourceRoot,function () 
txd = engineLoadTXD( 'ammu_lan2.txd' ) 
engineImportTXD( txd, 4552 ) 
dff = engineLoadDFF('amubloksun1_lan.dff', 4552) 
engineReplaceModel( dff, 4552 )
end)
