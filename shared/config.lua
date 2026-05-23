Config = {}

Config.DrawDistance = 25.0
Config.InteractDistance = 2.0
Config.MarkerType = 2
Config.MarkerScale = vector3(0.35, 0.35, 0.35)
Config.MarkerColor = { r = 80, g = 140, b = 255, a = 180 }

Config.Payment = {
    method = 'cash',
    useD4TCoreMoney = true
}

Config.Security = {
    maxActionDistance = 8.0,
    actionCooldown = 650,
    finishCooldown = 1500
}

Config.Tables = {
    stats = 'd4t_job_stats',
    history = 'd4t_job_history'
}

Config.Bus = {
    vehicleModel = 'bus',
    stopRadius = 8.0,
    waitTime = 3500,
    paymentPerStop = 22
}
