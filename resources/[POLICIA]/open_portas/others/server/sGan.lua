Portas = {}
Portas2 = {}

portas =
{
 {1491, "Console", 3, 2493.5,-1666.4000244141,13.10000038147, 0, 0, 359.5, false},

 
}


function gerarobjcaixas()
    for i, v in ipairs (portas) do
    if v[10] == false then
    Portas[i] = createObject ( v[1], v[4], v[5], v[6], v[7], v[8], v[9])   
    setElementFrozen(Portas[i], true)
    else
    Portas2[i] = createObject ( v[1], v[4], v[5], v[6], v[7], v[8], v[9])   
    setElementData(Portas2[i], "GN:porta", "open")
    end

    end
end     
gerarobjcaixas ()

function eventportas(info)
    for i, v in ipairs (portas) do

local xr, yr, zr = getElementPosition(source)
local dis = getDistanceBetweenPoints3D( v[4], v[5], v[6], xr, yr, zr )

if dis <= v[3] then  
 if isObjectInACLGroup("user."..getAccountName(getPlayerAccount(source)), aclGetGroup(v[2]))then
  if v[10] == false then
   if isElementFrozen(Portas[i]) then
       setElementFrozen(Portas[i], false)
else
       setElementFrozen(Portas[i], true) 
    end 
else
                if getElementData(Portas2[i], "GN:porta") == "open" then
                    moveObject(Portas2[i], 2500, v[4], v[5], v[6]+5)
                    setElementData(Portas2[i], "GN:porta", "close")
               elseif getElementData(Portas2[i], "GN:porta") == "close" then
                   moveObject(Portas2[i], 2500, v[4], v[5], v[6])
                   setElementData(Portas2[i], "GN:porta", "open")
               end
            end
         end
      end
   end
end
addEvent("AbrirPortas", true)
addEventHandler("AbrirPortas", root, eventportas)