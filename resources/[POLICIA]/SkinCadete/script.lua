-- Generated using GM2MC ( GTA:SA Models To MTA:SA Converter )

addEventHandler('onClientResourceStart',getResourceRootElement(getThisResource()),function () 
txd = engineLoadTXD ( 'Policia.txd' ) 
engineImportTXD ( txd, 287 ) 
dff = engineLoadDFF('Policia.dff', 287) 
engineReplaceModel ( dff, 287 )
end)
