local function drawMarkerAt(coords)
    DrawMarker(
        Config.MarkerType,
        coords.x,
        coords.y,
        coords.z + 0.15,
        0.0,
        0.0,
        0.0,
        0.0,
        180.0,
        0.0,
        Config.MarkerScale.x,
        Config.MarkerScale.y,
        Config.MarkerScale.z,
        Config.MarkerColor.r,
        Config.MarkerColor.g,
        Config.MarkerColor.b,
        Config.MarkerColor.a,
        false,
        true,
        2,
        false,
        nil,
        nil,
        false
    )
end

CreateThread(function()
    while true do
        local sleep = 750
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)

        for id, job in pairs(Jobs) do
            local distance = #(coords - job.start)

            if distance < Config.DrawDistance then
                sleep = 0
                drawMarkerAt(job.start)

                if distance <= Config.InteractDistance then
                    BeginTextCommandDisplayHelp('STRING')
                    AddTextComponentSubstringPlayerName('Press ~INPUT_CONTEXT~ to open jobs')
                    EndTextCommandDisplayHelp(0, false, true, -1)

                    if IsControlJustPressed(0, 38) then
                        OpenJobsUI()
                    end
                end
            end
        end

        Wait(sleep)
    end
end)

RegisterNetEvent('d4tJobs:client:startJob', function(jobId, data)
    JobState.active = jobId
    JobState.data = data

    CloseJobsUI()

    if jobId == 'bus' then
        SpawnBusVehicle()
    end
end)

RegisterNetEvent('d4tJobs:client:stopJob', function()
    JobState.active = nil
    JobState.data = nil

    DeleteCarriedPackage()
    DeleteBusVehicle()
end)
