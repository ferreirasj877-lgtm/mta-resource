

local ped_id = 290
local px, py, pz = 246.796875, 1431.697265625, 10.5859375	
local ped_rotation = 270

local texto = "Transportador de Petróleo"
local texto_alcanze =  15 				
local R, G, B = 185, 181, 26 			
local Text_Opacidad = 255 				
local fuente = "sans" 					
local size = 2 							

local rootElement = getRootElement() 
local NPC = createPed(ped_id, px, py, pz, ped_rotation)
local screenWidth, screenHeight = guiGetScreenSize()

function NPCnametag()
    local pedX,pedY,pedZ = getElementPosition(NPC)
    local sx,sy = getScreenFromWorldPosition (pedX,pedY,pedZ)
    local cameraX,cameraY,cameraZ = getCameraMatrix()
    if sx then 
        if getDistanceBetweenPoints3D(cameraX,cameraY,cameraZ,pedX,pedY,pedZ) <= texto_alcanze then 
            dxDrawText(texto,sx,sy,screenWidth, screenHeight,tocolor ( R, G, B, Text_Opacidad ), size,fuente)
        end
    end
end
 
function HandleTheRendering()
    addEventHandler("onClientRender",rootElement, NPCnametag)
end
addEventHandler("onClientResourceStart",rootElement, HandleTheRendering)
