local gate = createObject(980,  1066.1999511719, -1025.6999511719,33.900001525879,  0, 0, 0) 
local marker = createMarker( 1066.1999511719, -1025.6999511719,33.900001525879, "cylinder", 8, 0, 0, 0, 0) 
  
function moveGate(thePlayer) 
     if isObjectInACLGroup("user."..getAccountName(getPlayerAccount(thePlayer)) , aclGetGroup("Mecanico")) then 
          moveObject(gate, 3000, 1066.1999511719, -1025.6999511719, 28.200000762939) 
     end 
end 
addEventHandler("onMarkerHit", marker, moveGate) 
  
function move_back_gate() 
     moveObject(gate, 3000,  1066.1999511719, -1025.6999511719,33.900001525879) 
end 
addEventHandler("onMarkerLeave", marker, move_back_gate) 
