local gate = createObject(980, 1605.5, -1704.8000488281, 15.300000190735, 0, 0, 0) 
local marker = createMarker(1605.5, -1704.8000488281, 15.300000190735, "cylinder", 8, 0, 0, 0, 0) 
  
function moveGate(thePlayer) 
     if isObjectInACLGroup("user."..getAccountName(getPlayerAccount(thePlayer)) , aclGetGroup("IncautarCarros")) then 
          moveObject(gate, 1000, 1605.5, -1704.8000488281, 9.8000001907349) 
     end 
end 
addEventHandler("onMarkerHit", marker, moveGate) 
  
function move_back_gate() 
     moveObject(gate, 1000, 1605.5, -1704.8000488281, 15.300000190735) 
end 
addEventHandler("onMarkerLeave", marker, move_back_gate) 
