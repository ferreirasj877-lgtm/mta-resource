txd = engineLoadTXD( 'DarkStoreByASMR.txd', 11 )
engineImportTXD( txd, 11 )
dff = engineLoadDFF('DarkStoreByASMR.dff', 11 )
engineReplaceModel( dff, 11 )