local width, height, h_height, r_height, s_width = 500, 520, 60, 40, 15
local renderTarget = dxCreateRenderTarget( width, height, true )
local font = dxCreateFont( "font.ttf", 18 )
local posX = ( screenW - width ) / 2
local isScrollActive, scrollCache, scrollColor = _, 0, 0
local fontSize = 0.53
local g_players					-- We will keep a cache of the conected player list


--[[
* createPlayerCache
Generates a new player cache.
--]]
local function createPlayerCache ( ignorePlayer )
	-- Optimize the function in case of not having to ignore a player
	if ignorePlayer then
		-- Clear the gloal table
		g_players = {}
		
		-- Get the list of connected players
		local players = getElementsByType ( "player" )
	
		-- Dump them to the global table
		for k, player in ipairs(players) do
			if ignorePlayer ~= player then
				table.insert ( g_players, player )
			end
		end
	else
		g_players = getElementsByType ( "player" )
	end
	
	--[[ Uncomment to test with dummies ]]--
	--[[
	for k,v in ipairs(getElementsByType("playerDummy")) do
		table.insert(g_players, v)
	end
	--]]
	
	-- Sort the player list by their ID, giving priority to the local player
	table.sort ( g_players, function ( a, b )
		local idA = getElementData ( a, "playerid" ) or 0
		local idB = getElementData ( b, "playerid" ) or 0

		-- Perform the checks to always set the local player at the beggining
		if a == g_localPlayer then
			idA = -1
		elseif b == g_localPlayer then
			idB = -1
		end
		
		return tonumber(idA) < tonumber(idB)
	end )
end

--[[
* onClientResourceStart
Handles the resource start event to create the initial player cache
--]]
addEventHandler ( "onClientResourceStart", getResourceRootElement(getThisResource()), function ()
	createPlayerCache ()
end, false )

--[[
* onClientElementDataChange
Handles the element data changes event to update the player cache
if the playerid was changed.
--]]
addEventHandler ( "onClientElementDataChange", root, function ( dataName, dataValue )
	if dataName == "playerid" then
		createPlayerCache ()
	end
end )

--[[
* onClientPlayerQuit
Handles the player quit event to update the player cache.
--]]
addEventHandler ( "onClientPlayerQuit", root, function ()
	createPlayerCache ( source )
end )

addEventHandler( "onClientPreRender", root,
	function( )
		if not g_players then return end
		if (getElementData(localPlayer, "account:loggedin") == true and getKeyState( "tab" ) ) then
		
			local c_height = #g_players * r_height
			local posY = ( screenH - ( math.min( c_height, height ) + h_height ) ) / 2
			--dxDrawRectangle( posX, posY, width, h_height, tocolor( 0, 0, 0, 210 ), true )
		   --  dxDrawImage ( posX, posY, width, h_height, 'logo.png', 0, 0, 0)
			local skin = getElementModel(getLocalPlayer())
			--dxDrawImage( posX + 10, posY + ( h_height - 64 ), 64, 64, ":account/img/" .. ("%03d"):format(skin) .. ".png", 0, 0, 0, tocolor( 255, 255, 255, 255 ), true )
			--dxDrawText( #g_players .. "/100", posX, posY, posX + width - 10, posY + h_height, tocolor( 255, 255, 255, 255 ), 1, font, "right", "center", false, false, true )
        --    dxDrawText( "MTA.KICK.LV lomuspēle", posX, posY, posX + width -260, posY + h_height, tocolor( 255, 255, 255, 255 ), 0.9, font, "right", "center", false, false, true )
			local headerX, headerY = posX + 85, posY + 7
			--dxDrawImageSection( headerX, headerY, 16, 16, 16, 0, 16, 16, "files/icons.png", 0, 0, 0, tocolor( 255, 255, 255, 255 ), true )
			--dxDrawText( getPlayerName( localPlayer ):gsub( "_", " " ).." ("..getElementData ( localPlayer, "playerid" ) ..")", headerX + 20, headerY, headerX + 20, headerY + 16, tocolor( 255, 255, 255, 255 ), 0.55, font, "left", "center", false, false, true )
		--	dxDrawImageSection( headerX, headerY + 20, 16, 16, 32, 0, 16, 16, "files/icons.png", 0, 0, 0, tocolor( 255, 255, 255, 255 ), true )
		--	local money = getElementData(localPlayer, "money") or 0
			--dxDrawText( exports.global:formatMoney(money).. "$", headerX + 20, headerY + 20, headerX + 20, headerY + 36, tocolor( 255, 255, 255, 255 ), 0.55, font, "left", "center", false, false, true )
			--dxDrawImageSection( headerX, headerY + 40, 16, 16, 0, 0, 16, 16, "files/icons.png", 0, 0, 0, tocolor( 255, 255, 255, 255 ), true )
		
					
			local offsetY = 0
			local _width = c_height > height and width - s_width - 5 or width
			
			dxSetRenderTarget( renderTarget, true )
			if (exports.global:isStaffOnDuty(localPlayer)) then
				seeUsername = 1
			else
				seeUsername = 0
			end

			local summejums = 0
			local summejums = 0
			local data = {
	       1

                }
				for i = 1, #data do
					local posY = offsetY - scrollCache
					dxDrawRectangle( 0, posY, width, r_height, tocolor( 0, 0, 0, 240 ) )
					dxDrawText( "ID", 0, posY, 50, posY + r_height, tocolor( 255, 255, 255, 255 ), fontSize, font, "center", "center" )
					dxDrawText( "Vārds_Uzvārds", 60, posY, 160, posY + r_height, tocolor( 255, 255, 255, 255 ), fontSize, font, "left", "center" )
					dxDrawText( "Nospēlēts", _width	-140, posY, 160, posY + r_height, tocolor( 255, 255, 255, 255 ), 0.6, font, "left", "center" )
					dxDrawText("Pings", _width - 70, posY, _width, posY + r_height, tocolor( 255, 255, 255, 255 ), fontSize, font, "center", "center" )
					offsetY = offsetY + r_height
					summejums = summejums + 45
					
				
			end
				
				for i = 1, #g_players do
					local playerUsername = ""
					
					if seeUsername == 1 then
						local uname = getElementData( g_players[ i ], 'account:username' )
						playerUsername = uname and (" ("..uname..")") or ""
					end
					local r, g, b = getPlayerNametagColor( g_players[ i ] )
					local posY = offsetY - scrollCache

					dxDrawRectangle( 0, posY, width, r_height, tocolor( 0, 0, 0, 200 ) )
					local playerID = getElementData ( g_players[ i ], "playerid" ) or 0
					playerID = tostring ( playerID )
					dxDrawText( playerID, 0, posY, 50, posY + r_height, tocolor( r, g, b, 255 ), fontSize, font, "center", "center" )
					
					local playerName = exports.global:getPlayerName( g_players[ i ] )..playerUsername
					if getElementData	(g_players[i],"loggedin") == 1 then
						 playerName = exports.global:getPlayerName( g_players[ i ] )..playerUsername
						else
							playerName = "Spēlētājs nav ielogojies"
						end
					dxDrawText( playerName, 60, posY, 160, posY + r_height, tocolor( r, g, b, 255 ), fontSize, font, "left", "center" )
					dxDrawText( (getElementData( g_players[ i ], "hoursplayed" ) or 0 ).."h", _width	-140, posY, 160, posY + r_height, tocolor( r, g, b, 255 ), 0.6, font, "left", "center" )
					dxDrawText( getPlayerPing( g_players[ i ] ), _width - 70, posY, _width, posY + r_height, tocolor( r, g, b, 255 ), fontSize, font, "center", "center" )
					offsetY = offsetY + r_height
					summejums = summejums + 45
					
				--end
			end
				
				if ( width ~= _width ) then
				
					local vRatio = height / c_height
					local s_height = height * vRatio
					local scrollY = ( vRatio * scrollCache ) + 5
					local isHover = isCursorOnElement( posX + _width, posY + scrollY + h_height, s_width, s_height - 10 )
					local r, g, b = interpolateBetween( 42, 93, 132, 22, 73, 112, scrollColor, "Linear" )
					scrollColor = math.min( math.max( isScrollActive and scrollColor + 0.1 or scrollColor - 0.1, 0 ), 1 )
					--_dxDrawRectangle( _width, 5, s_width, height - 10, 10, tocolor( 0, 0, 0, 210 ) )
				--	_dxDrawRectangle( _width, scrollY, s_width, s_height - 10, 10, tocolor( r, g, b, 255 ) )
					
					if ( isHover and getKeyState( "mouse1" ) ) then isScrollActive = not isScrollActive and cursorY( ) - scrollY + 5 or isScrollActive elseif ( not getKeyState( "mouse1" ) ) then isScrollActive = nil end
					
					if ( isScrollActive ) then
						
						scrollCache = math.min( math.max( ( cursorY( ) - isScrollActive ) / vRatio, 0 ), c_height - height )
						
					end
					
				end
				
			dxSetRenderTarget( )
			dxDrawImage( posX, posY + h_height, width, height, renderTarget, 0, 0, 0, tocolor( 255, 255, 255, 255 ), true )
			dxDrawImage(posX, posY, width, h_height, "KICK.png", 0, 0, 0, tocolor( 255, 255, 255, 255 ), true )
			dxDrawText( #g_players .. "/100", posX, posY, posX + width - 10, posY + h_height, tocolor( 255, 255, 255, 255 ), 1, font, "right", "center", false, false, true )
			
		end
		--showCursor( getKeyState( "mouse2" ) )
	end
)

addEventHandler( "onClientKey", root,
	function( key )
		local c_height = #g_players * r_height
		if ( getKeyState( "TAB" ) and ( c_height > height ) ) then
			if ( key == "mouse_wheel_up" ) then
				scrollCache = math.max( scrollCache - r_height, 0 )
			elseif ( key == "mouse_wheel_down" ) then
				scrollCache = math.min( scrollCache + r_height, c_height - height )
			end
		end
	end
)

function disableWepSwitchOnTab( prevSlot, newSlot )
	if (getElementData(localPlayer, "account:loggedin") == true and getKeyState( "tab" )) then
		cancelEvent()
	end
end
addEventHandler ( "onClientPlayerWeaponSwitch", getRootElement(), disableWepSwitchOnTab )

function isVisible ()
	if getKeyState( "tab" ) then
		 g_isShowing = true
	else 
		 g_isShowing = false
	end
	return g_isShowing
end