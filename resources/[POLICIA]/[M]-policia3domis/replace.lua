addEventHandler('onClientResourceStart', resourceRoot,
function()
local txd = engineLoadTXD('2brokenTXD.txd',true)
engineImportTXD(txd, 3976)
local dff = engineLoadDFF('1brokenDFF.dff', 0)
engineReplaceModel(dff, 3976)
local col = engineLoadCOL('1brokenCOL.col')
engineReplaceCOL(col, 3976)
engineSetModelLODDistance(3976, 1000000)
end)

createObject(4006, 2742.85449, -1727.87488, 63.35398)

-- Sitemiz : https://sparrow-mta.blogspot.com/

-- Facebook : https://facebook.com/sparrowgta/
-- İnstagram : https://instagram.com/sparrowmta/
-- YouTube : https://youtube.com/c/SparroWMTA/

-- Discord : https://discord.gg/DzgEcvy