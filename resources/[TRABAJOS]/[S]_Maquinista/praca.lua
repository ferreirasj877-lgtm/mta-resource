


local m1 = createMarker(1704.25390625,-1927.3819580078,12.600000000000, "cylinder", 1.0, 255, 245, 255)
local blip_trab = createBlipAttachedTo (m1, 42)
setElementVisibleTo (blip_trab, root, false)
vehs = {}


function removePreviousVehicles(plr)
    for i,v in ipairs(getElementsByType("vehicle", resourceRoot)) do
        local sby = getElementData(v, "zrespilGracz")
        if sby and sby == plr and getPedOccupiedVehicle(plr) ~= v then
            destroyElement(v)
        end
    end
end

addEvent("givePlayerMoney", true) 
addEventHandler("givePlayerMoney", resourceRoot, function(ile) 
givePlayerMoney (client, ile)
end)

function Maquinista2(source)
    local Encaminhamento = getElementData ( source, "Emprego" )
	if Encaminhamento == "Maquinista" then
    local x,y,z = getElementPosition(source)
    local bus = createVehicle(537,1693.6170654297, -1952.9197998047, 15.241115570068, 180, 0.0, 0.4)
    setElementData(bus, "zrespilGracz", el)
    setElementData(bus, "pojazd_paliwo", 50)
    setElementData(bus, "pojazd_przebieg", 100)
    setVehicleHandling(bus, "maxVelocity", 0.1)
    setVehicleHandling(bus, "engineAcceleration", 2 )
    setVehicleHandling(bus, "ABS", true )
    warpPedIntoVehicle(source, bus)
    removePreviousVehicles(source)
    triggerClientEvent(source, "StartPociag", resourceRoot, bus)
    --vehs[el] = bus
    --else
    --exports.emp_infobox:addNotification(source,"[ERROR] Você Precisa Ser Encaminhado Da Agencia De Empregos", "error")
    end
end
addEvent("onMarkerHit", true)
addEventHandler("onMarkerHit", m1, Maquinista2)


addEvent("STOPP", true)
addEventHandler("STOPP", resourceRoot, function()
    local pojazd = getPedOccupiedVehicle(localPlayer)
    if pojazd then
        destroyElement(pojazd)
    end
end)

addEvent("destroyVeh", true)
addEventHandler("destroyVeh", getRootElement(),
function()
     if vehs[source] then
          if isElement(vehs[source]) then destroyElement(vehs[source]) end
     end
end)

function infoJobs (source)
    local Encaminhamento = getElementData ( source, "Emprego" )
    if Encaminhamento == "Maquinista" then
        if isElementVisibleTo (blip_trab, source) then
            exports.YM_DxMessages:addBox(source, "Você desmarcou o seu Trabalho do GPS!", "info")
            setElementVisibleTo (blip_trab, source, false)
        else
            exports.YM_DxMessages:addBox(source, "Você marcou o seu Trabalho do GPS!", "success")
            setElementVisibleTo (blip_trab, source, true)
        end
    end
end
addCommandHandler("infos", infoJobs)