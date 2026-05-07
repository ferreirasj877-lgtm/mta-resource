--== Script feito por:
--== ● Caio ●
--== Discord: Caio#8888
--===================================================
--== Qualquer problema procure pelo meu discord.
--===================================================

local discordWebhookURL = ""

function sendDiscordMessage(message)
sendOptions = {
    queueName = "dcq",
    connectionAttempts = 3,
    connectTimeout = 5000,
    formFields = {
        content="```"..message.."```"
    },
}
fetchRemote ( discordWebhookURL, sendOptions, callback )
end

function callback()
end 

local onibus = createVehicle(tonumber(config.position.onibus[5]), tonumber(config.position.onibus[1]), tonumber(config.position.onibus[2]), tonumber(config.position.onibus[3]), 0, 0, tonumber(config.position.onibus[4]))
setElementFrozen(onibus, true)
setVehicleDamageProof(onibus, true)

setTimer(function()
    setElementHealth(onibus, 1000)
end, 60000, 1)

PrisionHacked = false

local marker = {}
local fianca = {}
local timer  = {}
local timerc = {}

local portao = createObject(988, -544.099609375, -487.2001953125, 25.39999961853, 0, 0, -90)
local markerM = createMarker(tonumber(config.position.hackear[1]), tonumber(config.position.hackear[2]), tonumber(config.position.hackear[3]) - 1, 'cylinder', 1.5, 161, 41, 255, 90)

local shape = createColCircle(-551.88, -514.91, 90)

addEventHandler('onColShapeLeave', shape,
    function (player)
        if (getElementType(player) == 'player') then
            local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(player))), - 1)
            if (#dado ~= 0) and (type(dado) == 'table') then
                setElementPosition(player, tonumber(config.position.preso[1]), tonumber(config.position.preso[2]), tonumber(config.position.preso[3]))
                setElementInterior(player, tonumber(config.position.preso[4]))
                setElementDimension(player, tonumber(config.position.preso[5]))
                setElementRotation(player, 0, 0, tonumber(config.position.preso[6]))
            end
        end
    end
)

addEventHandler('onMarkerHit', markerM,
    function (player)
        if (getElementType(player) == 'player') then
            if PrisionHacked == false then
                triggerClientEvent(player, 'Caio.onOpenPainelHackear', player)
            else
                message(player, 'A prisão está sendo hackeada já!', 'info')
            end
        end
    end
)

addEventHandler('onMarkerLeave', markerM,
    function (player)
        if (getElementType(player) == 'player') then
            triggerClientEvent(player, 'Caio.onOpenRemoveHackear', player)
        end
    end
)

addEvent('Caio.onBuscarPrice', true)
addEventHandler('Caio.onBuscarPrice', root,
    function (player, passaporte)
        if (passaporte) then
            local receiver = getPlayerFromID(tonumber(passaporte))
            if isElement(receiver) then
                local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(receiver))), - 1)
                if (#dado ~= 0) and (type(dado) == 'table') then
                    local minutes = (dado[1]['tempo'] / 60000)
                    triggerClientEvent(player, 'Caio.onSetPassaporteAndPrice', player, passaporte, (minutes * 30000))
                else
                    message(player, 'Este jogador não está preso', 'warning')
                end
            else
                message(player, 'Este jogador não está online', 'warning')
            end
        else
            message(player, 'Insira o ID', 'error')
        end
    end
)

addEvent('Caio.onAddProgressBarServer', true)
addEventHandler('Caio.onAddProgressBarServer', root,
    function (player)
        PrisionHacked = true
        triggerClientEvent(player, 'Caio.onAddProgressBar', player)
        setElementFrozen(player, true)
        setPedAnimation(player, 'rifle', 'rifle_load', -1)
        setTimer(function(player)
            if isElement(player) then
                local Wanted = (getElementData(player, 'Mandatos') or 0)
                setPedAnimation(player, nil)
                setElementData(player, "Mandatos", Wanted+6)
            end
        end, 30000, 1, player)
    end
)

addEvent('Caio.onHackearPrisao', true)
addEventHandler('Caio.onHackearPrisao', root,
    function (player)
        if isElement(portao) then
            setElementFrozen(player, false)
            moveObject(portao, 10000, -544.099609375, -487.2001953125, 15.39999961853)
            colHackear = createColRectangle(-497.698, -562.27, 15, 15)
			for _, pp in ipairs(getElementsByType('player')) do
				if isObjectInACLGroup('user.'..getAccountName(getPlayerAccount(pp)), aclGetGroup('Policial')) then
					outputChatBox('#A129FF[Arena Community] #FFFFFFA PRISÃO FOI HACKEADA, E OS PORTÕES FORAM ABERTOS!!!', pp, 255, 255, 255, true)
				end
			end
            for i, v in ipairs(getElementsByType('player')) do
                local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(player))), - 1)
                if (#dado ~= 0) and (type(dado) == 'table') then
                    outputChatBox('#A129FF[Arena Community] #FFFFFFA PRISÃO FOI HACKEADA, E OS PORTÕES FORAM ABERTOS!!!', v, 255, 255, 255, true)
                end
            end
            setTimer(function()
                if isElement(portao) then
                    moveObject(portao, 8000, -544.099609375, -487.2001953125, 25.39999961853)
                    if isElement(colHackear) then
                        destroyElement(colHackear)
                    end
                    setTimer(function()
                        PrisionHacked = false
                    end, 10 * 60 * 60000, 1)
                end
            end, 30 * 1000, 1)
            addEventHandler('onColShapeHit', colHackear,
                function (player)
                    if (getElementType(player) == 'player') then
                        local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(player))), - 1)
                        if (#dado ~= 0) and (type(dado) == 'table') then
                            setElementModel(player, dado[1]['skin'])
                            dbExec(connection, 'delete from presos where conta = ?', getAccountName(getPlayerAccount(player)))
                            if isElement(timer[player]) then
                                killPed(timer[player])
                            end
                            setElementData(player, 'c.preso', false)
                            triggerClientEvent(player, 'Caio.onTimerPreso', player)
                        end
                    end
                end
            )
        end
    end
)

function getPlayerFromID (id)
    if (id) then
        for i, v in ipairs(getElementsByType('player')) do
            if (v) and not (isGuestAccount(getPlayerAccount(v))) then
                if (getElementData(v, 'ID')) and (getElementData(v, 'ID') == tonumber(id)) then
                    return v
                end
            end
        end
    end
    return false
end

function isPlayerPolicial (player)
    for i, v in ipairs(config.pm) do
        if isObjectInACLGroup('user.'..getAccountName(getPlayerAccount(player)), aclGetGroup(v)) then
            return true
        end
    end
    return false
end

function isPlayerVip (player)
    for i, v in ipairs(config.vip[2]) do
        if isObjectInACLGroup('user.'..getAccountName(getPlayerAccount(player)), aclGetGroup(v)) then
            return true
        end
    end
    return false
end

function isTimerPreso (player)
    if isElement(player) then
        if getElementType(player) ~= 'player' then return end
        local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(player))), - 1)
        if (#dado ~= 0) and (type(dado) == 'table') then
            if (dado[1]['tempo'] > 0) then
                dbExec(connection, 'update presos set tempo = ? where conta = ?', (dado[1]['tempo'] - 1000), getAccountName(getPlayerAccount(player)))
            else
                setElementPosition(player, tonumber(config.position.liberado[1]), tonumber(config.position.liberado[2]), tonumber(config.position.liberado[3]))
                setElementInterior(player, tonumber(config.position.liberado[4]))
                setElementDimension(player, tonumber(config.position.liberado[5]))
                setElementRotation(player, 0, 0, tonumber(config.position.liberado[6]))
                setElementModel(player, tonumber(dado[1]['skin']))
                dbExec(connection, 'delete from presos where conta = ?', getAccountName(getPlayerAccount(player)))
                if isElement(timer[player]) then
                    killPed(timer[player])
                end
                setElementData(player, 'c.preso', false)
            end
        end
    end
end

for i, v in ipairs(config.position.painelprender) do
    local m = createMarker(v[1], v[2], v[3], 'cylinder', 1.5, 139, 0, 255, 90)
    if v[4] == true then
        createBlipAttachedTo(m, v[5], _, _, _, _, _, _, 100)
    end
    table.insert(marker, m)
end

for i, v in ipairs(config.position.painelfianca) do
    local m = createMarker(v[1], v[2], v[3], 'cylinder', 1.5, 139, 0, 255, 90)
    if v[4] == true then
        createBlipAttachedTo(m, v[5], _, _, _, _, _, _, 100)
    end
    table.insert(fianca, m)
end

addEventHandler('onPlayerMarkerHit', root,
    function (hitMarker, md)
        if (md) then
            if not isPedInVehicle(source) then
                if not isGuestAccount(getPlayerAccount(source)) then
                    for i=1, #marker do
                        if (hitMarker == marker[i]) then
                            if isPlayerPolicial(source) then
                                triggerClientEvent(source, 'Caio.onPanelPM', source)
                            end
                        end
                    end
                end
            end
        end
    end
)

addEventHandler('onPlayerMarkerHit', root,
    function (hitMarker, md)
        if (md) then
            if not isPedInVehicle(source) then
                if not isGuestAccount(getPlayerAccount(source)) then
                    for i=1, #fianca do
                        if (hitMarker == fianca[i]) then
                            for _, acl in ipairs(config.advogado) do
                                if isObjectInACLGroup('user.'..getAccountName(getPlayerAccount(source)), aclGetGroup(acl)) then
                                    triggerClientEvent(source, 'Caio.onPanelFianca', source)
                                    break
                                end
                            end
                        end
                    end
                end
            end
        end
    end
)

addEventHandler('onVehicleStartEnter', root,
    function (player, seat)
        if (source == onibus) then
            if (seat ~= 0) then
                local pos = {getElementPosition(source)}
                local posp = {getElementPosition(player)}
                if getDistanceBetweenPoints3D(pos[1], pos[2], pos[3], posp[1], posp[2], posp[3]) < 8 then
                    message(player, 'Digite /ir para fazer uma viagem para los santos.', 'info')
                else
                    cancelEvent()
                end
            else
                cancelEvent()
            end
        end
    end
)

addCommandHandler('ir',
    function (player)
        if isElement(onibus) then 
            if (getPedOccupiedVehicle(player) == onibus) then
                if getPlayerMoney(player) >= 300 then
                    fadeCamera(player, false)
                    setTimer(function(player)
                        if isElement(player) then
                            removePedFromVehicle(player)
                            setTimer(function(player)
                                if isElement(player) then
                                    setElementPosition(player, tonumber(config.position.poschegada[1]), tonumber(config.position.poschegada[2]), tonumber(config.position.poschegada[3]))
                                    fadeCamera(player, true)
                                end
                            end, 1000, 1, player)
                        end
                    end, 8000, 1, player)
                    message(player, 'Você está viajando.', 'info')
                else
                    message(player, 'Você não possui dinheiro suficiente para pagar a passagem.', 'warning')
                end
            end
        end   
    end
)

addEventHandler('onResourceStart', getResourceRootElement(getThisResource()),
    function ()
        connection = dbConnect('sqlite', 'dados.sqlite')
        dbExec(connection, 'create table if not exists presos (conta, skin, tempo)')
        dbExec(connection, 'create table if not exists dadosPresos (conta, motivo, tempo)')
        setTimer(function()
            for i, v in ipairs(getElementsByType('player')) do
                if not isGuestAccount(getPlayerAccount(v)) then
                    local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(v))), - 1)
                    if (#dado ~= 0) and (type(dado) == 'table') then
                        setElementPosition(v, tonumber(config.position.preso[1]), tonumber(config.position.preso[2]), tonumber(config.position.preso[3]))
                        setElementInterior(v, tonumber(config.position.preso[4]))
                        setElementDimension(v, tonumber(config.position.preso[5]))
                        setElementRotation(v, 0, 0, tonumber(config.position.preso[6]))
                        setElementModel(v, tonumber(config.position.preso[7]))
                        triggerClientEvent(v, 'Caio.onTimerPreso', v, dado[1]['tempo'])
                        timer[v] = setTimer(isTimerPreso, 1000, 0, v)
                        setElementData(v, 'c.preso', true)
                    end
                end
            end
        end, 500, 1)
    end
)

addEventHandler('onPlayerLogin', root,
    function (_, acc)
        local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(acc)), - 1)
        if (#dado ~= 0) and (type(dado) == 'table') then
            setElementPosition(source, tonumber(config.position.preso[1]), tonumber(config.position.preso[2]), tonumber(config.position.preso[3]))
            setElementInterior(source, tonumber(config.position.preso[4]))
            setElementDimension(source, tonumber(config.position.preso[5]))
            setElementRotation(source, 0, 0, tonumber(config.position.preso[6]))
            setElementModel(source, tonumber(config.position.preso[7]))
            triggerClientEvent(source, 'Caio.onTimerPreso', source, dado[1]['tempo'])
            timer[source] = setTimer(isTimerPreso, 1000, 0, source)
            setElementData(source, 'c.preso', true)
        end
    end
)

addEvent('Pedro.spawnPlayerPreso', true)
addEventHandler('Pedro.spawnPlayerPreso', root, 
    function (player)
        local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(player))), - 1)
        if (#dado ~= 0) and (type(dado) == 'table') then
            setElementPosition(player, tonumber(config.position.preso[1]), tonumber(config.position.preso[2]), tonumber(config.position.preso[3]))
            setElementInterior(player, tonumber(config.position.preso[4]))
            setElementDimension(player, tonumber(config.position.preso[5]))
            setElementRotation(player, 0, 0, tonumber(config.position.preso[6]))
            setElementModel(player, tonumber(config.position.preso[7]))
        end
    end
)

addEventHandler('onPlayerQuit', root,
    function ()
        if isTimer(timer[source]) then
            killTimer(timer[source])
        end
    end
)

addEvent('Caio.onBuscarFichaCriminal', true)
addEventHandler('Caio.onBuscarFichaCriminal', root,
    function (player, receiver)
        local dado = dbPoll(dbQuery(connection, 'select * from dadosPresos where conta = ?', getAccountName(getPlayerAccount(receiver))), - 1)
        if (#dado ~= 0) then
            for i, v in ipairs(dado) do
                triggerClientEvent(player, 'Caio.onInsertTableFichaCriminal', player, v['motivo'], v['tempo'])
            end
        end
    end
)

addEvent('Caio.onPrenderPlayer', true)
addEventHandler('Caio.onPrenderPlayer', root,
    function (player, id, tempo, motivo)
        if (id) and (tempo) and (motivo) and tonumber(tempo) then
            local receiver = getPlayerFromID(tonumber(id))
            if isElement(receiver) then
                local x, y, z    = getElementPosition(player)
                local xx, yy, zz = getElementPosition(receiver)
                if (getDistanceBetweenPoints3D(x, y, z, xx, yy, zz) < 5) then
                    if tonumber(tempo) <= 80 then
                        local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(receiver))), - 1)
                        if (#dado == 0) then
                            local final = tonumber(tempo) * 60000
                            message(player, 'Você prendeu o jogador por '..tempo..' minutos pelo motivo: '..motivo..'.', 'success')
                            message(receiver, 'Você foi preso por '..tempo..' pelo motivo: '..motivo..'.', 'info')
                            if config.vip[1] == true then
                                if isPlayerVip(receiver) then
                                    final = (tonumber(final) / 2)
                                    message(receiver, 'Você possui vip então sua pena foi reduzida 50%.', 'success')
                                end
                            end
                            dbExec(connection, 'insert into dadosPresos (conta, motivo, tempo) values(?, ?, ?)', getAccountName(getPlayerAccount(receiver)), motivo, tempo)
                            dbExec(connection, 'insert into presos (conta, skin, tempo) values(?, ?, ?)', getAccountName(getPlayerAccount(receiver)), getElementModel(receiver), tonumber(final))
                            setElementPosition(receiver, tonumber(config.position.preso[1]), tonumber(config.position.preso[2]), tonumber(config.position.preso[3]))
                            setElementInterior(receiver, tonumber(config.position.preso[4]))
                            setElementDimension(receiver, tonumber(config.position.preso[5]))
                            setElementRotation(receiver, 0, 0, tonumber(config.position.preso[6]))
                            setElementModel(receiver, tonumber(config.position.preso[7]))
                            triggerClientEvent(receiver, 'Caio.onTimerPreso', receiver, final)
                            setElementData(receiver, 'c.preso', true)
                            Estrelas_Preso = getElementData(receiver, 'Mandatos') or 0
                            timer[receiver] = setTimer(isTimerPreso, 1000, 0, receiver)
                            sendDiscordMessage('O policial '..getPlayerName(player)..' prendeu o jogador '..getPlayerName(receiver)..' por '..tempo..' minutos pelo motivo: '..motivo..'.', 'https://discord.com/api/webhooks/838557071020261376/hLeqs83dKasVxaSWIKOxREUAFwWJjPJoSpA8pVjtZ5Ega8oolUmXJtl9WQlyoz7fMgPs')
                            outputChatBox ( "#58ACFAO policial #ffffff"..getPlayerName(player).."#ffffff("..getElementData(player, 'ID')..") #58ACFAprendeu o jogador #ffffff"..getPlayerName(receiver).."#ffffff("..getElementData(receiver, 'ID')..")!", root, 255, 255, 255, true )
                            outputChatBox ( "#58ACFAPelo tempo de "..tempo.." mês(es)!", root, 255, 255, 255, true )
                            local valor = Estrelas_Preso*500
                            givePlayerMoney(source, math.floor(valor))
                            outputChatBox ( "#58ACFAVocê acabou de receber R$ "..math.floor(valor).." por prender "..getPlayerName(receiver).."#ffffff("..getElementData(receiver, 'ID')..")!", source, 255, 255, 255, true)
                            setElementData (receiver, 'Mandatos', 0)
                        else
                            message(player, 'Este jogador já está preso.', 'error')
                        end
                    else
                        message(player, 'Você so pode prender até 80min.', 'error')
                    end
                else
                    message(player, 'Este jogador está longe de você.', 'warning')
                end
            end
        end
    end
)

addEvent('Caio.onLiberarFianca', true)
addEventHandler('Caio.onLiberarFianca', root,
    function (player, price, id)
        if (id) then
            if getPlayerMoney(player) >= tonumber(price) then
                local receiver = getPlayerFromID(tonumber(id))
                if isElement(receiver) then
                    local dado = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(receiver))), - 1)
                    if (#dado ~= 0) and (type(dado) == 'table') then
                        setElementPosition(receiver, tonumber(config.position.liberado[1]), tonumber(config.position.liberado[2]), tonumber(config.position.liberado[3]))
                        setElementInterior(receiver, tonumber(config.position.liberado[4]))
                        setElementDimension(receiver, tonumber(config.position.liberado[5]))
                        setElementRotation(receiver, 0, 0, tonumber(config.position.liberado[6]))
                        setElementModel(receiver, tonumber(dado[1]['skin']))
                        dbExec(connection, 'delete from presos where conta = ?', getAccountName(getPlayerAccount(receiver)))
                        if isElement(timer[receiver]) then
                            killPed(timer[receiver])
                        end
                        setElementData(receiver, 'c.preso', false)
                        triggerClientEvent(receiver, 'Caio.onTimerPreso', receiver)
                        message(player, 'Você pagou a fiança do jogador.', 'success')
                        message(receiver, 'Algum advogado retirou vc da prisão.', 'info')
                        takePlayerMoney(player, tonumber(price))
                    else
                        message(player, 'Este jogador não está preso.', 'warning')
                    end
                else
                    message(player, 'Este ID não existe.', 'warning')
                end
            else
                message(player, 'Você não possui dinheiro suficiente.', 'info')
            end
        end
    end
)

marker2 = {}
caixa   = {}
bliptrampo = {}

trabalho = createMarker(-587.599, -530.519, 24.523, 'cylinder', 1.3, 139, 0, 255, 90)

addEventHandler('onMarkerHit', trabalho,
    function (player)
        if (getElementType(player) == 'player') then
            if not isPedInVehicle(player) then
                if not isGuestAccount(getPlayerAccount(player)) then
                    local data = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(player))), - 1)
                    if (#data ~= 0) and (type(data) == 'table') then
                        if (data[1]['tempo'] > 300000) then
                            setPedAnimation(player, 'CARRY', 'liftup', 1, false)
                            setTimer(function(player)
                                if isElement(player) then
                                    if isElement(caixa[player]) then return end
                                    local pos = {getElementPosition(player)}
									caixa[player] =  createObject(1271, pos[1], pos[2], pos[3], 90, 0, -30)
                                    local random = math.random(#config.position.trabalho)
                                    marker2[player] = createMarker(config.position.trabalho[random][1], config.position.trabalho[random][2], config.position.trabalho[random][3] - 1, 'cylinder', 1.2, 139, 0, 255, 90, player)
                                    bliptrampo[player] = createBlipAttachedTo(marker2[player], 0, _, _, _, _, _, _, _, player)
									exports['bone_attach']:attachElementToBone(caixa[player], player, 4, 0, 0.4, - 0.6, -90, 0, 0 )
                                    message(player, 'Leve a caixa até o local marcado em seu minimap.', 'info')
                                    setPedAnimation(player)
                                    setPedAnimation(player, 'CARRY', 'crry_prtial', 4.1, true, true, true)
                                    toggleControl(player, 'jump', false)
                                    toggleControl(player, 'fire', false)
                                    toggleControl(player, 'sprint', false)
                                    toggleControl(player, 'aim_weapon', false)
                                    toggleControl(player, 'next_weapon', false)
                                    toggleControl(player, 'previous_weapon', false)
                                    toggleControl(player, 'enter_exit', false)
                                    toggleControl(player, 'enter_passenger', false)
                                    addEventHandler('onMarkerHit', marker2[player],
                                        function(player)
                                            if (getElementType(player) == 'player') then
                                                if not isPedInVehicle(player) then
                                                    if not isGuestAccount(getPlayerAccount(player)) then
                                                        setPedAnimation(player, 'CARRY', 'liftup', 1000, false)
                                                        setTimer(function(player)
                                                            if isElement(player) then
                                                                if not isElement(caixa[player]) then return end
                                                                local data = dbPoll(dbQuery(connection, 'select * from presos where conta = ?', getAccountName(getPlayerAccount(player))), - 1)
                                                                if (#data ~= 0) and (type(data) == 'table') then
                                                                    local final_tirar = (data[1]['tempo'] / 100) * 5
                                                                    triggerClientEvent(player, 'Caio.onTimerPreso', player, (data[1]['tempo'] - final_tirar))
                                                                    dbExec(connection, 'update presos set tempo = ? where conta = ?', (data[1]['tempo'] - final_tirar), getAccountName(getPlayerAccount(player)))
                                                                    message(player, 'Você entregou a caixa.', 'info')
                                                                end
                                                                setPedAnimation(player, nil)
                                                                if isElement(caixa[player]) then
                                                                    destroyElement(caixa[player])
                                                                end
                                                                if isElement(bliptrampo[player]) then
                                                                    destroyElement(bliptrampo[player])
                                                                end
                                                                if isElement(marker2[player]) then
                                                                    destroyElement(marker2[player])
                                                                end
                                                            end
                                                        end, 1000, 1, player)
                                                        toggleControl(player, 'jump', true)
                                                        toggleControl(player, 'fire', true)
                                                        toggleControl(player, 'sprint', true)
                                                        toggleControl(player, 'aim_weapon', true)
                                                        toggleControl(player, 'next_weapon', true)
                                                        toggleControl(player, 'previous_weapon', true)
                                                        toggleControl(player, 'enter_exit', true)
                                                        toggleControl(player, 'enter_passenger', true)
                                                    end
                                                end
                                            end
                                        end
                                    )
                                end
                            end, 1000, 1, player)
                        end
                    end
                end
            end
        end
    end
)

function message (player, message, tipo)
    exports['FR_DxMessages']:addBox(player, message, tipo)
end

addCommandHandler('setarmandatos',
	function (player, _, id, level)
		exports.FR_DxMessages:addBox(player, "Você não tem permissão", "error")
		if isObjectInACLGroup('user.'..getAccountName(getPlayerAccount(player)), aclGetGroup('Console')) then
			if (id) and (level) and tonumber(level) then
				local receiver = getPlayerFromID(tonumber(id))
				if isElement(receiver) then
					setElementData(receiver, 'Mandatos', tonumber(getElementData(receiver, 'Mandatos') or 0) + tonumber(level))
					exports.FR_DxMessages:addBox(player, "Você setou "..level.." mandato"..(tonumber(level) > 0 and 's').." para o jogador!", "success")
					exports.FR_DxMessages:addBox(receiver, "Você recebeu "..level.." mandato"..(tonumber(level) > 0 and 's').."!", "info")
				else
					exports.FR_DxMessages:addBox(player, "Esse passaporte não está online", "warning")
				end
			else
				outputChatBox('[Arena Community - AVISO] Utilize /setarmandatos [ID] [Level]', player, 255, 255, 255, true)
			end
		end
	end
)

addEventHandler('onPlayerLogin', root,
	function ()
		local wanted = getAccountData(getPlayerAccount(source), 'Mandatos') or 0
		setElementData(source, 'Mandatos', tonumber(wanted))
	end
)

addEventHandler('onPlayerQuit', root,
	function ()
		local wanted = getElementData(source, 'Mandatos') or 0
		setAccountData(getPlayerAccount(source), 'Mandatos', tonumber(wanted))
	end
)

function Nivel_de_Procurado(source, int)
	local wl = getElementData(source, 'Mandatos') or 0
	setElementData(source, 'Mandatos', (getElementData(source, 'Mandatos') or 0) + wl)
end
addEvent("Nivel_de_Procurado", true)
addEventHandler("Nivel_de_Procurado", getRootElement(), Nivel_de_Procurado )