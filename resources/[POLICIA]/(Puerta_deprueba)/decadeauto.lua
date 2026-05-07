local gate = createObject(980,  1281.9000244141, -2056.3999023438,60.700000762939,  0, 0, 263.5) 
local marker = createMarker( 1281.9000244141, -2056.3999023438,60.700000762939, "cylinder", 8, 0, 0, 0, 0) 
  
function moveGate(thePlayer) 
     if isObjectInACLGroup("user."..getAccountName(getPlayerAccount(thePlayer)) , aclGetGroup("F")) then 
          moveObject(gate, 3000, 1281.9000244141, -2056.3999023438, 55.400001525879) 
     end 
end 
addEventHandler("onMarkerHit", marker, moveGate) 
  
function move_back_gate() 
     moveObject(gate, 3000,  1281.9000244141, -2056.3999023438,60.700000762939) 
end 
addEventHandler("onMarkerLeave", marker, move_back_gate) 
