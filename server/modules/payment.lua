function PayPlayer(source, amount, reason)
    amount = tonumber(amount) or 0

    if amount <= 0 then
        return false
    end

    if Config.Payment.useD4TCoreMoney then
        local core = exports.d4tCore:AccessCore()

        if core and core.Player and core.Player.AddMoney then
            core.Player.AddMoney(source, Config.Payment.method, amount, reason or 'job_payment')
            return true
        end
    end

    TriggerClientEvent('d4tJobs:client:notify', source, ('You earned $%s'):format(amount))

    return true
end

function SaveJobHistory(source, jobId, amount, action)
    DB.Insert(('INSERT INTO %s (player, job, action, amount, created_at) VALUES (?, ?, ?, ?, NOW())'):format(Config.Tables.history), {
        tostring(source),
        jobId,
        action,
        amount
    })

    DB.Execute(('INSERT INTO %s (player, job, completed, earned, updated_at) VALUES (?, ?, 1, ?, NOW()) ON DUPLICATE KEY UPDATE completed = completed + 1, earned = earned + VALUES(earned), updated_at = NOW()'):format(Config.Tables.stats), {
        tostring(source),
        jobId,
        amount
    })
end
