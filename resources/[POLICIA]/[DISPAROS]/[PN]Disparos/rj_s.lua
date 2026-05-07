---███████████         █████
---░░███░░░░░███       ░░███ 
--- ░███    ░███        ░███ 
--- ░██████████         ░███ 
--- ░███░░░░░███        ░███ 
--- ░███    ░███  ███   ░███ 
--- █████   █████░░████████  
---░░░░░   ░░░░░  ░░░░░░░░   

fire = {}

addEventHandler ("onPlayerWeaponFire", root, 
   function (weapon)
    local x,y,z
    x,y,z = getElementPosition( source )
    local loc
    loc = getZoneName(x,y,z)
    local city = getZoneName(x,y,z, true)

for i, v in ipairs(fire) do    
    if v == loc then 
    cancelEvent(  ) 
    return
    end
end
table.insert(fire, loc)
setTimer(function ()

    for i, v in ipairs(fire) do
        if v == loc then 
            table.remove(fire, i)
        end
    end

end, Config.Tempo, 1) 

    
for _, players in ipairs(getElementsByType("player")) do

local accountname = getAccountName (getPlayerAccount(players))

if isObjectInACLGroup ( "user." .. accountname, aclGetGroup ( Config.ACL_Policial ) ) then
    triggerClientEvent( players, 'NotifyPush', players, Config.Notify_Tiro, "FOX POLICE", "10-71", loc, city )
    local myBlip = createBlip( x,y,z, Config.Blip, 0, 0, 0, 255 )
    setTimer(function ()
        destroyElement( myBlip )
    end, Config.Tempo_Blip, 1)
        end
    end
end)