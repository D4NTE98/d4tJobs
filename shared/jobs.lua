Jobs = {
    warehouse = {
        label = 'Warehouse Worker',
        description = 'Carry packages from the pickup zone to the delivery zone.',
        npc = {
            model = 's_m_m_dockwork_01',
            coords = vector4(78.82, -3092.31, 5.9, 90.0)
        },
        start = vector3(78.82, -3092.31, 5.9),
        pickup = vector3(88.58, -3099.25, 5.9),
        dropoff = vector3(116.42, -3093.46, 5.9),
        payment = 5,
        itemLabel = 'Package'
    },

    potatoes = {
        label = 'Potato Picker',
        description = 'Collect potatoes from the field and return them to the foreman.',
        npc = {
            model = 'a_m_m_farmer_01',
            coords = vector4(2016.91, 4987.72, 41.1, 132.0)
        },
        start = vector3(2016.91, 4987.72, 41.1),
        payment = 4,
        field = {
            vector3(2032.4, 4978.8, 41.2),
            vector3(2041.2, 4986.1, 41.1),
            vector3(2051.7, 4993.3, 41.1),
            vector3(2061.9, 5000.7, 41.0),
            vector3(2072.4, 5008.4, 41.0)
        }
    },

    bus = {
        label = 'Bus Driver',
        description = 'Drive the bus route and stop at every bus stop.',
        npc = {
            model = 's_m_m_gentransport',
            coords = vector4(435.58, -645.12, 28.74, 92.0)
        },
        start = vector3(435.58, -645.12, 28.74),
        spawn = vector4(462.11, -606.97, 28.5, 214.0),
        payment = 22,
        route = {
            vector3(307.64, -766.02, 29.24),
            vector3(115.42, -785.63, 31.34),
            vector3(-242.91, -887.27, 30.62),
            vector3(-513.74, -671.83, 33.08),
            vector3(-694.31, -670.11, 30.86),
            vector3(-820.88, -1081.22, 11.13),
            vector3(-602.39, -1222.71, 14.94),
            vector3(-248.84, -1005.58, 29.15),
            vector3(114.12, -1011.83, 29.32),
            vector3(429.91, -646.72, 28.5)
        }
    }
}
