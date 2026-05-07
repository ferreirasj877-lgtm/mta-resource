createBlipinfopickups = {
-- {x, y, z, interior, dimension, "text", color1, color2, color3},
{1715.6684570313, -1933.8033447266, 13.659042205811, 0, 0, outputChatBox "Bem-vindo ao trabalho do maquinista! Conosco, você pode ganhar uma fortuna dirigindo uma máquina grande. Para cada ponto de passagem, você receberá 1000 R$",thePlayer,color1,color2,color3} --"Bem-vindo ao trabalho do maquinista! Conosco, você pode ganhar uma fortuna dirigindo uma máquina grande. Para cada ponto de passagem, você receberá 1000 R$", 255, 0, 0},}

addEventHandler("onResourceStart",getRootElement(),
function () -- when the ressource start
    for index, value in pairs(createBlipinfopickups) do -- loop throught that table
        local x, y, z, interior, dimension, text, color1, color2, color3 = value[1], value[2], value[3], value[4], value[5], value[6], value[7], value[8], value[9] -- take the data we need
        local pickup = createPickup(x, y, z, 3, 1239, 0) -- create the pickup
        
        setElementInterior(pickup, interior)
        setElementDimension(pickup, dimension)
        setElementData(pickup, "text", text) -- set the text
        setElementData(pickup,"color1",color1) -- set the color 1
        setElementData(pickup,"color2",color2) -- set the color 2
        setElementData(pickup,"color3",color3) -- set the color 3
        setElementData(pickup, "isItInfoPickup", 1) -- Set's if it is really a pickup.. we don't want other pickups to show messages right?
    end
    --outputDebugString ( "Informacje Demic." ) -- You won't delete it, right?
end
)

function matchDimensionInterior(object1, object2) -- This function checks if 2 objects are in the same interior and dimension
    if (object1) and (object2) then
        local interior1 = getElementInterior(object1)
        local interior2 = getElementInterior(object2)
        local dimension1 = getElementDimension(object1)
        local dimension2 = getElementDimension(object2)
        if (interior1 == interior2) and (dimension1 == dimension2) then
            return true
        end
    end
end

function outputSpace(thePlayer) -- This function outputs some space in the Chat Box

end

addEventHandler("onPickupHit",getRootElement(),
function (thePlayer)
    if (matchDimensionInterior(thePlayer, source)) then -- if the pickup and the player are in the same dimension, so you can make in different dimensions
        if (getElementData(source,"isItInfoPickup")  == 1) then -- if the pickup it's really a pickup
            local text = getElementData(source,"text")
            local color1 = getElementData(source,"color1")
            local color2 = getElementData(source,"color2")
            local color3 = getElementData(source,"color3")
            outputSpace(thePlayer)
            outputChatBox("````````````````````````````````````|ELITE MAQUINITAS|````````````````````````````````````",thePlayer,color1,color2,color3)
            outputChatBox(text,thePlayer,color1,color2,color3)
            outputChatBox("````````````````````````````````````|ELITE MAQUINITAS|````````````````````````````````````",thePlayer,color1,color2,color3)
            outputSpace(thePlayer)
        end
        cancelEvent()
    end
end
)