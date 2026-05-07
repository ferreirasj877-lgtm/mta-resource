
function play() 
local sound = playSound3D("", 1722.033569, -1939.43469238, 17.0634384, true)
    setSoundMaxDistance (sound, 40)
    end
 addEventHandler ( "onClientResourceStart", getResourceRootElement ( getThisResource () ), play )

