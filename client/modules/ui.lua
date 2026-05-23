function OpenJobsUI()
    JobState.uiOpen = true
    SetNuiFocus(true, true)

    TriggerServerEvent('d4tJobs:server:requestStats')

    SendNUIMessage({
        action = 'open',
        jobs = Jobs,
        active = JobState.active,
        data = JobState.data
    })
end

function CloseJobsUI()
    JobState.uiOpen = false
    SetNuiFocus(false, false)

    SendNUIMessage({
        action = 'close'
    })
end

RegisterNUICallback('close', function(_, cb)
    CloseJobsUI()
    cb({ ok = true })
end)

RegisterNUICallback('startJob', function(data, cb)
    TriggerServerEvent('d4tJobs:server:startJob', data.job)
    cb({ ok = true })
end)

RegisterNUICallback('stopJob', function(_, cb)
    TriggerServerEvent('d4tJobs:server:stopJob')
    cb({ ok = true })
end)

RegisterNetEvent('d4tJobs:client:stats', function(stats)
    SendNUIMessage({
        action = 'stats',
        stats = stats
    })
end)

RegisterNetEvent('d4tJobs:client:updateJob', function(data)
    JobState.data = data

    SendNUIMessage({
        action = 'jobUpdate',
        active = JobState.active,
        data = JobState.data
    })
end)

RegisterNetEvent('d4tJobs:client:notify', function(message)
    SendNUIMessage({
        action = 'notify',
        message = message
    })
end)
