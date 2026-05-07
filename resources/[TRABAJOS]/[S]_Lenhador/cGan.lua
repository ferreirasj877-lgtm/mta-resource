local alpha = 0
local r, g, b = 255, 0, 204
local size = 0
local typem = "cylinder"
local posx, posy, posz = -2007.0322265625, -2370.03125, 30.625
local entrada2 = createMarker (posx, posy, posz, typem, size, r, g, b, alpha)

addEventHandler( "onClientRender", root, function (  )
       local x, y, z = getElementPosition( entrada2 )
       local Mx, My, Mz = getCameraMatrix(   )
        if ( getDistanceBetweenPoints3D( x, y, z, Mx, My, Mz ) <= 10 ) then
           local WorldPositionX, WorldPositionY = getScreenFromWorldPosition( x, y, z +1, 0.255 )
            if ( WorldPositionX and WorldPositionY ) then
			    dxDrawText("Trabalho de lenhador", WorldPositionX + 1, WorldPositionY + 1, WorldPositionX + 1, WorldPositionY + 1, tocolor(255, 255, 255, 255), 0.5, "bankgothic", "center", "center", false, false, false, false, false)
			    
            end
      end
end 
)


function alarmetocarforal ()
alarmefora1l = playSound3D("alarme.mp3", -1932.7998046875, -2372.2001953125, 30.700000762939, true)
setSoundVolume(alarmefora1l,5)
setSoundMaxDistance(alarmefora1l, 20)
setTimer ( function()
stopSound (alarmefora1l)
	end, 30000, 1 )
end
addEvent("som", true)
addEventHandler("som", getRootElement(), alarmetocarforal)



function alarmetocarfora2l ()
alarmefora2l = playSound3D("alarme2.mp3", -1982.4000244141, -2392.1999511719, 31.299999237061, true)
setSoundVolume(alarmefora2l,5)
setSoundMaxDistance(alarmefora2l, 30)
setTimer ( function()
stopSound (alarmefora2l)
	end, 60000, 1 )
end
addEvent("som2", true)
addEventHandler("som2", getRootElement(), alarmetocarfora2l)
























