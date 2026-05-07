local alpha = 0
local r, g, b = 255, 0, 204
local size = 0
local typem = "cylinder"
local posx, posy, posz = -604.895, -2373.431, 27.774

local entrada2 = createMarker (posx, posy, posz, typem, size, r, g, b, alpha)

addEventHandler( "onClientRender", root, function (  )
       local x, y, z = getElementPosition( entrada2 )
       local Mx, My, Mz = getCameraMatrix(   )
        if ( getDistanceBetweenPoints3D( x, y, z, Mx, My, Mz ) <= 10 ) then
           local WorldPositionX, WorldPositionY = getScreenFromWorldPosition( x, y, z +1, 0.255 )
            if ( WorldPositionX and WorldPositionY ) then
			    dxDrawText("Trabalho de Tratorista", WorldPositionX + 1, WorldPositionY + 1, WorldPositionX + 1, WorldPositionY + 1, tocolor(255, 255, 0, 255), 0.5, "bankgothic", "center", "center", false, false, false, false, false)
			    
            end
      end
end 
)