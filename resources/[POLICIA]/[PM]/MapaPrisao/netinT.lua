local entrada = createMarker(-536.949, -537.578, 26, 'arrow', 1.0, 255, 165, 0, 255 )


function entrar( hitElement, matchingDimension )
    if getElementType( hitElement ) == "player" and not isPedInVehicle(hitElement)    
       then
        setElementPosition(hitElement, -541.697, -486.155, 25.523)
        end
end
addEventHandler( "onMarkerHit", entrada , entrar ) 
--------------------------------------------------
local saida = createMarker(-539.777, -487.428, 25.523, 'arrow', 1.0, 255, 0, 0, 255 )

function sair( hitElement, matchingDimension )
    if getElementType( hitElement ) == "player" and not isPedInVehicle(hitElement)    
       then
        setElementPosition(hitElement, -540.095, -539.111, 25.523)
        end
end
addEventHandler( "onMarkerHit", saida , sair ) 


--============================================================================================




