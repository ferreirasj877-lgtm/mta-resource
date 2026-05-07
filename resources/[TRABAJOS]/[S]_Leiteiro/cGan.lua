txd = engineLoadTXD ( "vaca.txd" )
engineImportTXD ( txd, 1347 )
col = engineLoadCOL ( "vaca.col" )
engineReplaceCOL ( col, 1347 )
dff = engineLoadDFF ( "vaca.dff", 0 )
engineReplaceModel ( dff, 1347 )


txd = engineLoadTXD ( "galinha.txd" )
engineImportTXD ( txd, 1343 )
col = engineLoadCOL ( "galinha.col" )
engineReplaceCOL ( col, 1343 )
dff = engineLoadDFF ( "galinha.dff", 0 )
engineReplaceModel ( dff, 1343 )


txd = engineLoadTXD ( "cavalo.txd" )
engineImportTXD ( txd, 1558 )
col = engineLoadCOL ( "cavalo.col" )
engineReplaceCOL ( col, 1558 )
dff = engineLoadDFF ( "cavalo.dff", 0 )
engineReplaceModel ( dff, 1558 )

local alpha = 0
local r, g, b = 255, 0, 204
local size = 0
local typem = "cylinder"
local posx, posy, posz = -1061.0712890625, -1195.4013671875, 129.71917724609

local entrada2 = createMarker (posx, posy, posz, typem, size, r, g, b, alpha)

addEventHandler( "onClientRender", root, function (  )
       local x, y, z = getElementPosition( entrada2 )
       local Mx, My, Mz = getCameraMatrix(   )
        if ( getDistanceBetweenPoints3D( x, y, z, Mx, My, Mz ) <= 10 ) then
           local WorldPositionX, WorldPositionY = getScreenFromWorldPosition( x, y, z +1, 0.255 )
            if ( WorldPositionX and WorldPositionY ) then
			    dxDrawText("Trabalho de leiteiro", WorldPositionX + 1, WorldPositionY + 1, WorldPositionX + 1, WorldPositionY + 1, tocolor(255, 255, 255, 255), 0.5, "bankgothic", "center", "center", false, false, false, false, false)
			    
            end
      end
end 
)



function vaca1som ()
vaca1som = playSound3D("vaca.mp3", -1125.10437, -1081.86169, 129.25536, true)
setSoundVolume(vaca1som,10)
setSoundMaxDistance(vaca1som, 50)
setTimer ( function()
stopSound (vaca1som)
	end, 30000, 1 )
end
addEvent("som", true)
addEventHandler("som", getRootElement(), vaca1som)























