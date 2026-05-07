-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart',resourceRoot,function () 
txd = engineLoadTXD( 'SpacerStore.txd' ) 
engineImportTXD( txd, 250 ) 
dff = engineLoadDFF('SpacerStore.dff', 250) 
engineReplaceModel( dff, 250 )
end)
