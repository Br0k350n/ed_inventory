 return {
	General = {
		name = 'Shop',
		blip = {
			id = 59, colour = 69, scale = 0.8
		}, inventory = {
			{ name = 'burger', price = 250 },
			{ name = 'water', price = 75 },
			{ name = 'ecola', price = 100 },
		}, locations = {
			vec3(25.7, -1347.3, 29.49),
			vec3(-3038.71, 585.9, 7.9),
			vec3(-3241.47, 1001.14, 12.83),
			vec3(1728.66, 6414.16, 35.03),
			vec3(1697.99, 4924.4, 42.06),
			vec3(1961.48, 3739.96, 32.34),
			vec3(547.79, 2671.79, 42.15),
			vec3(2679.25, 3280.12, 55.24),
			vec3(2557.94, 382.05, 108.62),
			vec3(373.55, 325.56, 103.56),
		}, targets = {
			{ loc = vec3(24.404470443726,-1347.4686279297,29.497045516968),  length = 0.9, width = 0.8, heading = 0.0, minZ = 29.5, maxZ = 29.9, distance = 3.0 },
			{ loc = vec3(-3038.8520507812,584.50695800781,7.9089326858521),  length = 0.9, width = 0.8, heading = 15.0, minZ = 7.91, maxZ = 8.31, distance = 3.0 },
			{ loc = vec3(-3242.2836914062,999.92767333984,12.830716133118),  length = 0.9, width = 0.8, heading = 175.0, minZ = 12.83, maxZ = 13.23, distance = 3.0 },
			{ loc = vec3(1727.6480712891,6414.8471679688, 35.03), 			 length = 0.9, width = 0.8, heading = 65.0, minZ = 35.04, maxZ = 35.44, distance = 3.0 },
			{ loc = vec3(1698.0328369141,4922.8530273438,42.063625335693),   length = 0.9, width = 0.8, heading = 235.0, minZ = 42.06, maxZ = 42.46, distance = 3.0 },
			{ loc = vec3(1959.8098144531,3739.9448242188,32.343730926514),   length = 0.9, width = 0.8, heading = 120.0, minZ = 32.34, maxZ = 32.74, distance = 3.0 },
			{ loc = vec3(549.04553222656,2671.5649414062,42.156478881836),   length = 0.9, width = 0.8, heading = 10.0, minZ = 42.16, maxZ = 42.56,  distance = 3.0 },
			{ loc = vec3(2678.1499023438,3279.2724609375,55.241111755371),   length = 0.9, width = 0.8, heading = 330.0, minZ = 55.24, maxZ = 55.64, distance = 3.0 },
			{ loc = vec3(2557.1782226562,380.76174926758,108.62292480469),   length = 0.9, width = 0.8, heading = 0.0, minZ = 108.62, maxZ = 109.02, distance = 3.0 },
			{ loc = vec3(372.544921875,326.61099243164,103.56636047363),     length = 0.9, width = 0.8, heading = 345.0, minZ = 103.57, maxZ = 103.97, distance = 3.0 },
			{ loc = vec3(-47.652774810791,-1759.0969238281,29.420993804932), length = 0.9, width = 0.8, heading = 67.4551, minZ = 103.57, maxZ = 103.97, distance = 3.0 }, 
		}
	},
	Tech = {
		name = 'Life Invader',
		blip = {
			id = 521, colour = 69, scale = 1.0
		}, inventory = {
			{ name = 'phone',  price = 600 },
			{ name = 'tablet', price = 3500 },
			{ name = 'radio',  price = 350 },
		}, locations = {
			vec3(-1083.2585, -246.6387, 38.6591),

		}, targets = {
			{ loc = vec3(-1083.6259, -246.0333, 37.7632), length = 0.8, width = 0.75, heading = 193.0983, minZ = 29.5, maxZ = 29.9, distance = 2.5 },
		}
	},
	-- Weapons = {
    -- 	name = 'Weapons',
    -- 	blip = {
    -- 	    id = 93, colour = 69, scale = 0.8
    -- 	}, inventory = {
    -- 	    { name = 'WEAPON_PUMPSHOTGUN', price = 0 },
    -- 	    { name = 'ammo-shotgun', price = 0 },
    -- 	    { name = 'weapon_precisionrifle', price = 0 },
    -- 	    { name = 'ammo-sniper', price = 0 },
    -- 	    { name = 'WEAPON_ASSAULTRIFLE', price = 0 },
	-- 		{ name = 'WEAPON_PISTOL50', price = 0 },
    -- 	    { name = 'ammo-rifle', price = 0 },
	-- 		{ name = 'ammo-50', price = 0 },
	-- 		{ name = 'armour', price = 0 },
    -- 	}, locations = { 
    -- 	    vec3(933.00, -3207.30, 5.90),
    -- 	    vec3(-1595.0365, -1044.1892, 13.0182),
	-- 		vec3(198.9288, -928.3444, 30.6920), 
    -- 	}, targets = {
    -- 	    { loc = vec3(933.00, -3207.30, 5.90), length = 0.5, width = 0.5, heading = 156.5212, minZ = 5.9, maxZ = 6.3, distance = 1.5 },
    -- 	    { loc = vec3(-1595.0365, -1044.1892, 13.0182), length = 0.5, width = 0.5, heading = 299.4611, minZ = 13.0, maxZ = 13.4, distance = 1.5 },
    -- 		{ loc = vec3(198.9288, -928.3444, 30.6920), length = 0.5, width = 0.5, heading = 176.9601, minZ = 13.0, maxZ = 13.4, distance = 1.5 },
	-- 	}
	-- },
	Liquor = {
		name = 'Liquor Store',
		blip = {
			id = 93, colour = 69, scale = 0.8
		}, inventory = {
			{ name = 'water', price = 75 },
			{ name = 'cola', price = 100 },
			{ name = 'burger', price = 250 },
		}, locations = {
			vec3(1135.808, -982.281, 46.415),
			vec3(-1222.915, -906.983, 12.326),
			vec3(-1487.553, -379.107, 40.163),
			vec3(-2968.243, 390.910, 15.043),
			vec3(1166.024, 2708.930, 38.157),
			vec3(1392.562, 3604.684, 34.980),
			vec3(-1393.409, -606.624, 30.319)
		}, targets = {
			{ loc = vec3(1134.9, -982.34, 46.41), length = 0.5, width = 0.5, heading = 96.0, minZ = 46.4, maxZ = 46.8, distance = 1.5 },
			{ loc = vec3(-1222.33, -907.82, 12.43), length = 0.6, width = 0.5, heading = 32.7, minZ = 12.3, maxZ = 12.7, distance = 1.5 },
			{ loc = vec3(-1486.67, -378.46, 40.26), length = 0.6, width = 0.5, heading = 133.77, minZ = 40.1, maxZ = 40.5, distance = 1.5 },
			{ loc = vec3(-2967.0, 390.9, 15.14), length = 0.7, width = 0.5, heading = 85.23, minZ = 15.0, maxZ = 15.4, distance = 1.5 },
			{ loc = vec3(1165.95, 2710.20, 38.26), length = 0.6, width = 0.5, heading = 178.84, minZ = 38.1, maxZ = 38.5, distance = 1.5 },
			{ loc = vec3(1393.0, 3605.95, 35.11), length = 0.6, width = 0.6, heading = 200.0, minZ = 35.0, maxZ = 35.4, distance = 1.5 }
		}
	},

	YouTool = {
		name = 'YouTool',
		blip = {
			id = 402, colour = 69, scale = 0.8
		}, inventory = {
			{ name = 'lockpick', price = 150 }
		}, locations = {
			vec3(2748.0, 3473.0, 55.67),
			vec3(342.99, -1298.26, 32.51)
		}, targets = {
			{ loc = vec3(2746.8, 3473.13, 55.67), length = 0.6, width = 3.0, heading = 65.0, minZ = 55.0, maxZ = 56.8, distance = 3.0 },
			{ loc = vec3(46.9884, -1750.0048, 28.6047), length = 0.6, width = 3.0, heading = 46.8394, minZ = 55.0, maxZ = 56.8, distance = 3.0 }
		}
	},

	Ammunation = {
		name = 'Ammunation',
		blip = {
			id = 110, colour = 69, scale = 0.8
		}, inventory = {
			{ name = 'ammo-9', price = 500, },
			{ name = 'WEAPON_KNIFE', price = 200 },
			{ name = 'WEAPON_BAT', price = 100 },
			{ name = 'WEAPON_PISTOL', price = 25000, metadata = { registered = true }, license = 'weapon' }
		}, locations = {
			vec3(-662.180, -934.961, 21.829),
			vec3(810.25, -2157.60, 29.62),
			vec3(1693.44, 3760.16, 34.71),
			vec3(-330.24, 6083.88, 31.45),
			vec3(252.63, -50.00, 69.94),
			vec3(22.56, -1109.89, 29.80),
			vec3(2567.69, 294.38, 108.73),
			vec3(-1117.58, 2698.61, 18.55),
			vec3(842.44, -1033.42, 28.19)
		}, targets = {
			{ loc = vec3(-660.92, -934.10, 21.94), length = 0.6, width = 0.5, heading = 180.0, minZ = 21.8, maxZ = 22.2, distance = 2.0 },
			{ loc = vec3(808.86, -2158.50, 29.73), length = 0.6, width = 0.5, heading = 360.0, minZ = 29.6, maxZ = 30.0, distance = 2.0 },
			{ loc = vec3(1693.57, 3761.60, 34.82), length = 0.6, width = 0.5, heading = 227.39, minZ = 34.7, maxZ = 35.1, distance = 2.0 },
			{ loc = vec3(-330.29, 6085.54, 31.57), length = 0.6, width = 0.5, heading = 225.0, minZ = 31.4, maxZ = 31.8, distance = 2.0 },
			{ loc = vec3(252.85, -51.62, 70.0), length = 0.6, width = 0.5, heading = 70.0, minZ = 69.9, maxZ = 70.3, distance = 2.0 },
			{ loc = vec3(23.68, -1106.46, 29.91), length = 0.6, width = 0.5, heading = 160.0, minZ = 29.8, maxZ = 30.2, distance = 2.0 },
			{ loc = vec3(2566.59, 293.13, 108.85), length = 0.6, width = 0.5, heading = 360.0, minZ = 108.7, maxZ = 109.1, distance = 2.0 },
			{ loc = vec3(-1117.61, 2700.26, 18.67), length = 0.6, width = 0.5, heading = 221.82, minZ = 18.5, maxZ = 18.9, distance = 2.0 },
			{ loc = vec3(841.05, -1034.76, 28.31), length = 0.6, width = 0.5, heading = 360.0, minZ = 28.2, maxZ = 28.6, distance = 2.0 }
		}
	},

	-- PoliceArmoury = {
	-- 	name = 'Police Armoury',
	-- 	groups = shared.police,
	-- 	blip = {
	-- 		id = 110, colour = 84, scale = 0.8
	-- 	}, inventory = {
	-- 		{ name = 'ammo-9', price = 100, },
	-- 		{ name = 'ammo-rifle', price = 200, },
	-- 		{ name = 'WEAPON_FLASHLIGHT', price = 200 },
	-- 		{ name = 'WEAPON_NIGHTSTICK', price = 100 },
	-- 		{ name = 'WEAPON_PISTOL', price = 500, metadata = { registered = true, serial = 'POL' }, license = 'weapon' },
	-- 		{ name = 'WEAPON_CARBINERIFLE', price = 1000, metadata = { registered = true, serial = 'POL' }, license = 'weapon', grade = 3 },
	-- 		{ name = 'WEAPON_STUNGUN', price = 500, metadata = { registered = true, serial = 'POL'} }
	-- 	}, locations = {
	-- 		vec3(451.51, -979.44, 30.68)
	-- 	}, targets = {
	-- 		{ loc = vec3(453.21, -980.03, 30.68), length = 0.5, width = 3.0, heading = 270.0, minZ = 30.5, maxZ = 32.0, distance = 6 }
	-- 	}
	-- },

	Medicine = {
		name = 'Pharmacy',
		blip = {
			id = 403, colour = 69, scale = 0.8
		}, inventory = {
			{ name = 'bandage', price = 350 }
		}, locations = { 
			vec3(370.0458, -566.2013, 28.8416)
		}, targets = { 
			{ loc = vec3(370.0458, -566.2013, 28.8416), length = 0.5, width = 3.0, heading = 158.3921, minZ = 30.5, maxZ = 32.0, distance = 6 },
		}
	},

	BlackMarketArms = {
		name = 'Black Market (Arms)',
		inventory = {
			{ name = 'WEAPON_DAGGER', price = 5000, metadata = { registered = false	}, currency = 'black_money' },
			{ name = 'WEAPON_CERAMICPISTOL', price = 50000, metadata = { registered = false }, currency = 'black_money' },
			{ name = 'at_suppressor_light', price = 50000, currency = 'black_money' },
			{ name = 'ammo-rifle', price = 1000, currency = 'black_money' },
			{ name = 'ammo-rifle2', price = 1000, currency = 'black_money' }
		}, locations = {
			vec3(309.09, -913.75, 56.46)
		}, targets = {

		}
	},

	-- VendingMachineDrinks = {
	-- 	name = 'Vending Machine',
	-- 	inventory = {
	-- 		{ name = 'water', price = 50 },
	-- 		{ name = 'cola', price = 75 },
	-- 	},
	-- 	model = {
	-- 		`prop_vend_soda_02`, `prop_vend_fridge01`, `prop_vend_water_01`, `prop_vend_soda_01`
	-- 	}
	-- }
}
