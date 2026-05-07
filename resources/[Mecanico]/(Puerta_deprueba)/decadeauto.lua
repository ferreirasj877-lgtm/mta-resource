local gate = createObject(980,  1055.4000244141, -1025.9000244141,33.900001525879,  0, 0, 0) 
local marker = createMarker( 1055.4000244141, -1025.9000244141,33.900001525879, "cylinder", 8, 0, 0, 0, 0) 
  
function moveGate(thePlayer) 
     if isObjectInACLGroup("user."..getAccountName(getPlayerAccount(thePlayer)) , aclGetGroup("Mecanico")) then 
          moveObject(gate, 3000, 1055.4000244141, -1025.9000244141, 28.39999961853) 
     end 
end 
addEventHandler("onMarkerHit", marker, moveGate) 
  
function move_back_gate() 
     moveObject(gate, 3000,  1055.4000244141, -1025.9000244141,33.900001525879) 
end 
addEventHandler("onMarkerLeave", marker, move_back_gate) 
