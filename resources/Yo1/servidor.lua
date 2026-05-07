local acls = {
    'Admin';
    'Ayudante';
    'Console';
}

function cambiarYo(player, cmd, ...)

    if ... then

        local yo = table.concat({...}, ' ')

        setElementData(player, 'yo', yo)
        outputChatBox('Tu /yo fue cambiado, recuerda que para quitartelo usa /ryo.', player, 100, 255, 100)
        
    else

        outputChatBox('SYNTAX: /'..cmd..' [descripcion de tu personaje]', player, 255, 100, 0)

    end

end

addCommandHandler('yo', cambiarYo)

function esStaff(player)

    local acc = getPlayerAccount(player)

    if not isGuestAccount(acc) then

        local accN = getAccountName(acc)

        for k, rango in ipairs(acls) do

            if isObjectInACLGroup('user.'..accN, aclGetGroup(rango) ) then

                return true

            end

        end

        return false

    else

        return false

    end

end

function getPlayerFromID(id)

    pl = false

    if id and tonumber(id) ~= false then

        for k,player in ipairs(getElementsByType('player')) do

            local idP = getElementData(player, 'ID')

            if idP and tonumber(idP) then

                if tonumber(idP) == tonumber(id) then

                    pl = player

                end

            end

        end

    else

        return false

    end

    return pl

end

function quitarYo(player)

    setElementData(player, 'yo', '')
    outputChatBox('Tu /yo fue reiniciado.', player, 100, 255, 100)

end
addCommandHandler('ryo', quitarYo)

function saveYo(player)

    local acc = getPlayerAccount(player)

    if not isGuestAccount(acc) then

        local dataYo = getElementData(player, 'yo')

        if dataYo then

            setAccountData(acc, 'yo', dataYo)

        end

    end

end

function loadYo(player)

    local acc = getPlayerAccount(player)

    if not isGuestAccount(acc) then

        local dataYo = getAccountData(acc, 'yo')

        if dataYo then

            setElementData(player, 'yo', dataYo)

        end
        
    end

end

function cambiarYo(player, cmd, id, ...)

    if esStaff(player) then

        if id and tonumber(id) ~= false and ... then

            local yoNuevo = table.concat({...}, ' ')

            local player = getPlayerFromID(id)

            if player and isElement(player) then

                setElementData(player, 'yo', yoNuevo)
                outputChatBox('Le cambiaste el /yo al jugador ID '..id..'', source, 100, 255, 100)
                outputChatBox('Un administrador te ha cambiado el /yo', player, 100, 255, 100)

            else

                outputChatBox('No se encontro ningun jugador con el ID', source, 255, 0, 0)

            end

        else

            outputChatBox('SYNTAX: /'..cmd..' [Id] [Nuevo Yo]', source, 255, 100, 0)

        end

    end

end
addCommandHandler('cambiaryo', cambiarYo)

addEventHandler('onPlayerQuit', root, function()

    saveYo(source)

end)

addEventHandler('onPlayerLogin', root, function()

    loadYo(source)

end)