GUITruckPt = {
	memo = {},
	button = {},
	window = {},
}

local bInfos =
{
	{ vecPos = { 246.3, 1410, 22.5 }, sText = "", iColor = tocolor( 0, 0, 0, 255 ), fDistance = 20, fScale = 1.02, sFont = "default" };
};

function Render()
	for _, Data in pairs( bInfos ) do
		local fPosX, fPosY, fPosZ		= getElementPosition( localPlayer );
		local fDataX, fDataY, fDataZ 	= unpack( Data.vecPos );
		local fDistanceBetweenPoints	= getDistanceBetweenPoints3D ( fPosX, fPosY, fPosZ,fDataX, fDataY, fDataZ );
		local fInputDistance			= Data.fDistance or 20;
		if fDistanceBetweenPoints < fInputDistance then
			local fCameraX, fCameraY, fCameraZ 	= getCameraMatrix();
			local fWorldPosX, fWorldPosY 		= getScreenFromWorldPosition( fDataX, fDataY, fDataZ + 1, fInputDistance );
			local bHit  						= processLineOfSight( fCameraX, fCameraY, fCameraZ, fDataX, fDataY, fDataZ, true, false, false, true, false, false, false, false );
			if not bHit then
				if fWorldPosX and fWorldPosY then
					dxDrawText( 
						Data.sText,
						fWorldPosX,
						fWorldPosY,
						fWorldPosX,
						fWorldPosY,
						Data.iColor,
						Data.fScale,
						Data.sFont
					);
				end	
			end	
		end
	end
end
addEventHandler( "onClientRender", root, Render );

addEventHandler ("onClientResourceStart", resourceRoot, function()
	local x, y = guiGetScreenSize()
	GUITruckPt.window[1] = guiCreateWindow(x/2-250, y/2-110, 500, 220, "Transportador de Petróleo", false)
	guiWindowSetSizable(GUITruckPt.window[1], false)
	guiWindowSetMovable (GUITruckPt.window[1], false)
	guiSetVisible(GUITruckPt.window[1], false)
	
	GUITruckPt.memo[1] = guiCreateMemo(10, 20, 480, 150, "¡Se un transportista de petróleo y gana un buen sueldo! Para empezar, sólo entra en un Linerunner o Tanker, escribe /cargaon, y conduce hasta la carga de combustible marcada en el mapa, engancha la carga al camión y luego deje la carga en el puesto marcado en el mapa. Disfrute de su trabajo.", false, GUITruckPt.window[1])
	guiMemoSetReadOnly (GUITruckPt.memo[1], true)
	
	GUITruckPt.button[1] = guiCreateButton(10, 180, 120, 30, "Aceptar Empleo", false, GUITruckPt.window[1])
	addEventHandler("onClientGUIClick", GUITruckPt.button[1], showGUIbf, false)
	addEventHandler("onClientGUIClick", GUITruckPt.button[1], joinTeama, false)
	
	GUITruckPt.button[2] = guiCreateButton(420, 180, 70, 30, "Cancelar", false, GUITruckPt.window[1])
	guiSetProperty(GUITruckPt.button[2], "NormalTextColour", "FFAAAAAA") 
	addEventHandler("onClientGUIClick", GUITruckPt.button[2], showGUIbf, false)
end)

local joinPT = createMarker (249.0576171875, 1431.60546875, 9.699, "cylinder", 0.9, 100, 100, 100)


blipPetroil = createBlipAttachedTo (joinPT, 51, 2, 255, 0, 0, 255, 1, 500)

function showGUIbt(hitElement)
	if not (isPedInVehicle(hitElement)) then
		if getElementType(hitElement) == "player" and (hitElement == localPlayer) then
			guiSetVisible(GUITruckPt.window[1], true)
			showCursor( true )
		end
	end
end
addEventHandler("onClientMarkerHit", joinPT, showGUIbt)

function showGUIbf()
	guiSetVisible (GUITruckPt.window[1], false )
	showCursor ( false )
end

function joinTeama()
	triggerServerEvent("sTeamPetrol", localPlayer, "teamSet")
end

function dxDrawBorderedText(text, left, top, right, bottom, color, scale, font, alignX, alignY, clip, wordBreak,postGUI)
	for oX = -3, 3 do -- Border size is 3 
		for oY = -3, 3 do -- Border size is 3 
			dxDrawText(text, left + oX, top + oY, right + oX, bottom + oY, tocolor(0, 0, 0, 255), scale, font, alignX, alignY, clip, wordBreak,postGUI) 
		end 
	end 
	dxDrawText(text, left, top, right, bottom, color, scale, font, alignX, alignY, clip, wordBreak, postGUI) 
end

local tempo = {}
function playMusic ()
	local sound = playSound ("Mission Accomplished.mp3")
	local screenX, screenY = guiGetScreenSize()
	local screenX = screenX/2
	local screenY = screenY/2
	tempo[localPlayer] = 0
	function maxTaxistaA()
		dxDrawBorderedText ("Encargo cumplido!", screenX-351, screenY-71, 100, 100, tocolor (150, 100, 0, 255), 3, "pricedown")
		dxDrawBorderedText ("Dinero recibido: +", screenX-161, screenY, 100, 100, tocolor (255, 255, 255, 255), 3, "pricedown")
	end
	addEventHandler("onClientRender", getRootElement(), maxTaxistaA)
	setTimer (function()
		tempo[localPlayer] = tempo[localPlayer]+1
		if tempo[localPlayer] == 5 then
			removeEventHandler ("onClientRender", getRootElement(), maxTaxistaA)
		end
	end, 1000, 5)
end
addEvent("winPetroil", true)
addEventHandler("winPetroil", getRootElement(), playMusic)
addCommandHandler ("shit", playMusic)