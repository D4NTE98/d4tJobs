RegisterNetEvent('d4tJobs:server:startJob', function(jobId)
    local source = source
    local job = Jobs[jobId]

    if not job then
        return
    end

    if not IsNear(source, job.start, Config.Security.maxActionDistance) then
        return
    end

    PlayerJobs[source] = {
        id = jobId,
        progress = 0,
        earned = 0,
        carrying = false,
        routeIndex = 1
    }

    TriggerClientEvent('d4tJobs:client:startJob', source, jobId, PlayerJobs[source])
end)

RegisterNetEvent('d4tJobs:server:warehousePickup', function()
    local source = source
    local state = PlayerJobs[source]

    if not state or state.id ~= 'warehouse' or state.carrying then
        return
    end

    if not CanRunJobAction(source) or not IsNear(source, Jobs.warehouse.pickup) then
        return
    end

    state.carrying = true

    TriggerClientEvent('d4tJobs:client:warehouseCarrying', source, true)
end)

RegisterNetEvent('d4tJobs:server:warehouseDropoff', function()
    local source = source
    local state = PlayerJobs[source]

    if not state or state.id ~= 'warehouse' or not state.carrying then
        return
    end

    if not CanRunJobAction(source) or not IsNear(source, Jobs.warehouse.dropoff) then
        return
    end

    local amount = Jobs.warehouse.payment

    state.carrying = false
    state.progress = state.progress + 1
    state.earned = state.earned + amount

    PayPlayer(source, amount, 'warehouse_package')
    SaveJobHistory(source, 'warehouse', amount, 'package')

    TriggerClientEvent('d4tJobs:client:updateJob', source, state)
end)

RegisterNetEvent('d4tJobs:server:collectPotato', function(index)
    local source = source
    local state = PlayerJobs[source]

    if not state or state.id ~= 'potatoes' then
        return
    end

    local spot = Jobs.potatoes.field[tonumber(index)]

    if not spot or not CanRunJobAction(source) or not IsNear(source, spot) then
        return
    end

    local amount = Jobs.potatoes.payment

    state.progress = state.progress + 1
    state.earned = state.earned + amount

    PayPlayer(source, amount, 'potato_collection')
    SaveJobHistory(source, 'potatoes', amount, 'potato')

    TriggerClientEvent('d4tJobs:client:updateJob', source, state)
end)

RegisterNetEvent('d4tJobs:server:busStop', function(index)
    local source = source
    local state = PlayerJobs[source]

    if not state or state.id ~= 'bus' then
        return
    end

    index = tonumber(index)

    if index ~= state.routeIndex then
        return
    end

    local stop = Jobs.bus.route[index]

    if not stop or not CanRunJobAction(source) or not IsNear(source, stop, Config.Bus.stopRadius + 4.0) then
        return
    end

    local amount = Config.Bus.paymentPerStop

    state.routeIndex = state.routeIndex + 1
    state.progress = state.progress + 1
    state.earned = state.earned + amount

    if state.routeIndex > #Jobs.bus.route then
        state.routeIndex = 1
    end

    PayPlayer(source, amount, 'bus_stop')
    SaveJobHistory(source, 'bus', amount, 'stop')

    TriggerClientEvent('d4tJobs:client:updateJob', source, state)
end)

RegisterNetEvent('d4tJobs:server:stopJob', function()
    local source = source

    PlayerJobs[source] = nil

    TriggerClientEvent('d4tJobs:client:stopJob', source)
end)

RegisterNetEvent('d4tJobs:server:requestStats', function()
    local source = source
    local rows = DB.Query(('SELECT job, completed, earned FROM %s WHERE player = ?'):format(Config.Tables.stats), {
        tostring(source)
    })

    TriggerClientEvent('d4tJobs:client:stats', source, rows)
end)

AddEventHandler('playerDropped', function()
    PlayerJobs[source] = nil
    ActionCooldowns[source] = nil
end)
