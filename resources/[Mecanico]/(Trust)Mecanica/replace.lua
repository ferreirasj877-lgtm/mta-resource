addEventHandler('onClientResourceStart', resourceRoot,
function()
local txd = engineLoadTXD('2brokenTXD.txd',true)
engineImportTXD(txd, 5774)
local dff = engineLoadDFF('1brokenDFF.dff', 0)
engineReplaceModel(dff, 5774)
local col = engineLoadCOL('1brokenCOL.col')
engineReplaceCOL(col, 5774)
engineSetModelLODDistance(5774, 1000000)
end)

createObject(1000000000, 1065.535, -1031.255, 35.160)

-- Sitemiz : https://sparrow-mta.blogspot.com/

-- Facebook : https://facebook.com/sparrowgta/
-- İnstagram : https://instagram.com/sparrowmta/
-- YouTube : https://youtube.com/c/SparroWMTA/

-- Discord : https://discord.gg/DzgEcvy