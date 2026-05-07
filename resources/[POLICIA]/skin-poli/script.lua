-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter ) by SoRa

addEventHandler('onClientResourceStart',resourceRoot,function () 
txd = engineLoadTXD( 'policia-domi.txd' ) 
engineImportTXD( txd, 280 ) 
dff = engineLoadDFF('policia-domi.dff', 280) 
engineReplaceModel( dff, 280 )
end)
