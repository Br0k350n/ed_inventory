return {
    ['testburger'] = {
        label = 'Test Burger',
        weight = 220,
        degrade = 60,
        client = {
            image = 'burger_chicken.png',
            status = { hunger = 200000 },
            anim = 'eating',
            prop = 'burger',
            usetime = 2500,
            export = 'ox_inventory_examples.testburger'
        },
        server = {
            export = 'ox_inventory_examples.testburger',
            test = 'what an amazingly delicious burger, amirite?'
        },
        buttons = {
            {
                label = 'Lick it',
                action = function(slot)
                    print('You licked the burger')
                end
            },
            {
                label = 'Squeeze it',
                action = function(slot)
                    print('You squeezed the burger :(')
                end
            },
            {
                label = 'What do you call a vegan burger?',
                group = 'Hamburger Puns',
                action = function(slot)
                    print('A misteak.')
                end
            },
            {
                label = 'What do frogs like to eat with their hamburgers?',
                group = 'Hamburger Puns',
                action = function(slot)
                    print('French flies.')
                end
            },
            {
                label = 'Why were the burger and fries running?',
                group = 'Hamburger Puns',
                action = function(slot)
                    print('Because they\'re fast food.')
                end
            }
        },
        consume = 0.3
    },

    ['bandage'] = {
        label = 'Bandage',
        weight = 115,
    },

    ['burger'] = {
        label = 'Burger',
        weight = 220,
        client = {
            status = { hunger = 200000 },
            anim = 'eating',
            prop = 'burger',
            usetime = 2500,
            notification = 'You ate a delicious burger'
        },
    },

    ['sprunk'] = {
        label = 'Sprunk',
        weight = 350,
        client = {
            status = { thirst = 200000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = `prop_ld_can_01`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
            usetime = 2500,
            notification = 'You quenched your thirst with a sprunk'
        }
    },

    ['parachute'] = {
        label = 'Parachute',
        weight = 8000,
        stack = false,
        client = {
            anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
            usetime = 1500
        }
    },

    ['garbage'] = {
        label = 'Garbage',
    },

    ['paperbag'] = {
        label = 'Paper Bag',
        weight = 1,
        stack = false,
        close = false,
        consume = 0
    },

    ['panties'] = {
        label = 'Knickers',
        weight = 10,
        consume = 0,
        client = {
            status = { thirst = -100000, stress = -25000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = `prop_cs_panties_02`, pos = vec3(0.03, 0.0, 0.02), rot = vec3(0.0, -13.5, -1.5) },
            usetime = 2500,
        }
    },


    ['phone'] = {
        label = 'Phone',
        weight = 190,
        stack = false,
        consume = 0,
    },
    ["tablet"] = {
        label = "Tablet",
        weight = 840,
        stack = false,
        consume = 0,
        client = {
            event = "tablet:toggleOpen"
        }
    },

    ['mustard'] = {
        label = 'Mustard',
        weight = 500,
        client = {
            status = { hunger = 25000, thirst = 25000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
            usetime = 2500,
            notification = 'You... drank mustard'
        }
    },

    ['water'] = {
        label = 'Water',
        weight = 500,
        client = {
            status = { thirst = 200000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
            usetime = 2500,
            cancel = true,
            notification = 'You drank some refreshing water'
        }
    },

    ['armour'] = {
        label = 'Bulletproof Vest',
        weight = 3000,
        stack = false,
        client = {
            anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
            usetime = 3500
        }
    },

    ['clothing'] = {
        label = 'Clothing',
        consume = 0,
    },

    ['money'] = {
        label = 'Money',
    },

    ['black_money'] = {
        label = 'Dirty Money',
    },

    ['id_card'] = {
        label = 'Identification Card',
    },

    ['driver_license'] = {
        label = 'Drivers License',
    },

    ['weaponlicense'] = {
        label = 'Weapon License',
    },

    ['lawyerpass'] = {
        label = 'Lawyer Pass',
    },

    ['radio'] = {
        label = 'Radio',
        weight = 1000,
        allowArmed = true,
        consume = 0,
        client = {
            event = 'mm_radio:client:use'
        }
    },

    ['jammer'] = {
        label = 'Radio Jammer',
        weight = 10000,
        allowArmed = true,
        client = {
            event = 'mm_radio:client:usejammer'
        }
    },

    ['radiocell'] = {
        label = 'AAA Cells',
        weight = 1000,
        stack = true,
        allowArmed = true,
        client = {
            event = 'mm_radio:client:recharge'
        }
    },

    ['advancedlockpick'] = {
        label = 'Advanced Lockpick',
        weight = 500,
    },

    ['screwdriverset'] = {
        label = 'Screwdriver Set',
        weight = 500,
    },

    ['electronickit'] = {
        label = 'Electronic Kit',
        weight = 500,
    },

    ['cleaningkit'] = {
        label = 'Cleaning Kit',
        weight = 500,
    },

    ['repairkit'] = {
        label = 'Repair Kit',
        weight = 2500,
    },

    ['advancedrepairkit'] = {
        label = 'Advanced Repair Kit',
        weight = 4000,
    },

    ['diamond_ring'] = {
        label = 'Diamond',
        weight = 1500,
    },

    ['rolex'] = {
        label = 'Golden Watch',
        weight = 1500,
    },

    ['goldbar'] = {
        label = 'Gold Bar',
        weight = 1500,
    },

    ['goldchain'] = {
        label = 'Golden Chain',
        weight = 1500,
    },

    ['crack_baggy'] = {
        label = 'Crack Baggy',
        weight = 100,
    },

    ['cokebaggy'] = {
        label = 'Bag of Coke',
        weight = 100,
    },

    ['coke_brick'] = {
        label = 'Coke Brick',
        weight = 2000,
    },

    ['coke_small_brick'] = {
        label = 'Coke Package',
        weight = 1000,
    },

    ['xtcbaggy'] = {
        label = 'Bag of Ecstasy',
        weight = 100,
    },

    ['meth'] = {
        label = 'Methamphetamine',
        weight = 100,
    },

    ['oxy'] = {
        label = 'Oxycodone',
        weight = 100,
    },

    ['weed_ak47'] = {
        label = 'AK47 2g',
        client = {
            image = 'weed.png'
        },
        weight = 200,
    },

    ['weed_ak47_seed'] = {
        label = 'AK47 Seed',
        client = {
            image = 'weed_seed.png'
        },
        weight = 1,
    },

    ['weed_skunk'] = {
        label = 'Skunk 2g',
        client = {
            image = 'weed.png'
        },
        weight = 200,
    },

    ['weed_skunk_seed'] = {
        label = 'Skunk Seed',
        client = {
            image = 'weed_seed.png'
        },
        weight = 1,
    },

    ['weed_amnesia'] = {
        label = 'Amnesia 2g',
        client = {
            image = 'weed.png'
        },
        weight = 200,
    },

    ['weed_amnesia_seed'] = {
        label = 'Amnesia Seed',
        client = {
            image = 'weed_seed.png'
        },
        weight = 1,
    },

    ['weed_og-kush'] = {
        label = 'OGKush 2g',
        client = {
            image = 'weed.png'
        },
        weight = 200,
    },

    ['weed_og-kush_seed'] = {
        label = 'OGKush Seed',
        client = {
            image = 'weed_seed.png'
        },
        weight = 1,
    },

    ['weed_white-widow'] = {
        label = 'OGKush 2g',
        client = {
            image = 'weed.png'
        },
        weight = 200,
    },

    ['weed_white-widow_seed'] = {
        label = 'White Widow Seed',
        client = {
            image = 'weed_seed.png'
        },
        weight = 1,
    },

    ['weed_purple-haze'] = {
        label = 'Purple Haze 2g',
        client = {
            image = 'weed.png'
        },
        weight = 200,
    },

    ['weed_purple-haze_seed'] = {
        label = 'Purple Haze Seed',
        client = {
            image = 'weed_seed.png'
        },
        weight = 1,
    },

    ['weed_brick'] = {
        label = 'Weed Brick',
        weight = 2000,
    },

    ['weed_nutrition'] = {
        label = 'Plant Fertilizer',
        weight = 2000,
    },

    ['joint'] = {
        label = 'Joint',
        weight = 200,
    },

    ['rolling_paper'] = {
        label = 'Rolling Paper',
        weight = 0,
    },

    ['empty_weed_bag'] = {
        label = 'Empty Weed Bag',
        weight = 0,
    },

    ['firstaid'] = {
        label = 'First Aid',
        weight = 2500,
    },

    ['ifaks'] = {
        label = 'Individual First Aid Kit',
        weight = 2500,
    },

    ['painkillers'] = {
        label = 'Painkillers',
        weight = 400,
    },

    ['firework1'] = {
        label = '2Brothers',
        weight = 1000,
    },

    ['firework2'] = {
        label = 'Poppelers',
        weight = 1000,
    },

    ['firework3'] = {
        label = 'WipeOut',
        weight = 1000,
    },

    ['firework4'] = {
        label = 'Weeping Willow',
        weight = 1000,
    },

    ['metalscrap'] = {
        label = 'Metal Scrap',
        weight = 100,
    },

    ['iron'] = {
        label = 'Iron',
        weight = 100,
    },

    ['glass'] = {
        label = 'Glass',
        weight = 100,
    },

    ['gatecrack'] = {
        label = 'Gatecrack',
        weight = 1000,
    },

    ['cryptostick'] = {
        label = 'Crypto Stick',
        weight = 100,
    },

    ['trojan_usb'] = {
        label = 'Trojan USB',
        weight = 100,
    },

    ['toaster'] = {
        label = 'Toaster',
        weight = 5000,
    },

    ['small_tv'] = {
        label = 'Small TV',
        weight = 100,
    },

    ['security_card_01'] = {
        label = 'Security Card A',
        weight = 100,
    },

    ['security_card_02'] = {
        label = 'Security Card B',
        weight = 100,
    },

    ['drill'] = {
        label = 'Drill',
        weight = 5000,
    },

    ['thermite'] = {
        label = 'Thermite',
        weight = 1000,
    },

    ['diving_gear'] = {
        label = 'Diving Gear',
        weight = 30000,
    },

    ['diving_fill'] = {
        label = 'Diving Tube',
        weight = 3000,
    },

    ['antipatharia_coral'] = {
        label = 'Antipatharia',
        weight = 1000,
    },

    ['dendrogyra_coral'] = {
        label = 'Dendrogyra',
        weight = 1000,
    },

    ['jerry_can'] = {
        label = 'Jerrycan',
        weight = 3000,
    },

    ['nitrous'] = {
        label = 'Nitrous',
        weight = 1000,
    },

    ['wine'] = {
        label = 'Wine',
        weight = 500,
    },

    ['grape'] = {
        label = 'Grape',
        weight = 10,
    },

    ['grapejuice'] = {
        label = 'Grape Juice',
        weight = 200,
    },

    ['coffee'] = {
        label = 'Coffee',
        weight = 200,
    },

    ['vodka'] = {
        label = 'Vodka',
        weight = 500,
    },

    ['whiskey'] = {
        label = 'Whiskey',
        weight = 200,
    },

    ['beer'] = {
        label = 'Beer',
        weight = 200,
    },

    ['sandwich'] = {
        label = 'Sandwich',
        weight = 200,
    },

    ['walking_stick'] = {
        label = 'Walking Stick',
        weight = 1000,
    },

    ['lighter'] = {
        label = 'Lighter',
        weight = 200,
    },

    ['binoculars'] = {
        label = 'Binoculars',
        weight = 800,
    },

    ['stickynote'] = {
        label = 'Sticky Note',
        weight = 0,
    },

    ['empty_evidence_bag'] = {
        label = 'Empty Evidence Bag',
        weight = 200,
    },

    ['filled_evidence_bag'] = {
        label = 'Filled Evidence Bag',
        weight = 200,
    },

    ['harness'] = {
        label = 'Harness',
        weight = 200,
    },

    ['handcuffs'] = {
        label = 'Handcuffs',
        weight = 200,
    },

    -- .·:''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''':·.
    -- : :                                                                                             : :
    -- : :  __        __              _     _      _              _           _                        : :
    -- : :  \ \      / /_ _ ___  __ _| |__ (_)    / \   _ __ ___ | |__  _   _| | __ _ _ __   ___ ___   : :
    -- : :   \ \ /\ / / _` / __|/ _` | '_ \| |   / _ \ | '_ ` _ \| '_ \| | | | |/ _` | '_ \ / __/ _ \  : :
    -- : :    \ V  V / (_| \__ \ (_| | |_) | |  / ___ \| | | | | | |_) | |_| | | (_| | | | | (_|  __/  : :
    -- : :     \_/\_/ \__,_|___/\__,_|_.__/|_| /_/   \_\_| |_| |_|_.__/ \__,_|_|\__,_|_| |_|\___\___|  : :
    -- : :                                                                                             : :
    -- '·:.............................................................................................:·'

    ['medikit'] = { 
		label = 'Medikit',
		weight = 165,
		stack = true,
		close = true,
	},

	['medbag'] = {
		label = 'Medical Bag',
		weight = 165,
		stack = false,
		close = true,
	},

	['tweezers'] = {
		label = 'Tweezers',
		weight = 2,
		stack = true,
		close = true,
	},

	['suturekit'] = {
		label = 'Suture Kit',
		weight = 15,
		stack = true,
		close = true,
	},

	['icepack'] = {
		label = 'Ice Pack',
		weight = 29,
		stack = true,
		close = true,
	},

	['burncream'] = {
		label = 'Burn Cream',
		weight = 19,
		stack = true,
		close = true,
	},

	['defib'] = {
		label = 'Defibrillator',
		weight = 225,
		stack = false,
		close = true,
	},

	['sedative'] = {
		label = 'Sedative',
		weight = 15,
		stack = true,
		close = true,
	},

	['morphine30'] = {
		label = 'Morphine 30MG',
		weight = 2,
		stack = true,
		close = true,
	},

	['morphine15'] = {
		label = 'Morphine 15MG',
		weight = 2,
		stack = true,
		close = true,
	},

	['perc30'] = {
		label = 'Percocet 30MG',
		weight = 2,
		stack = true,
		close = true,
	},

	['perc10'] = {
		label = 'Percocet 10MG',
		weight = 2,
		stack = true,
		close = true,
	},

	['perc5'] = {
		label = 'Percocet 5MG',
		weight = 2,
		stack = true,
		close = true,
	},

	['vic10'] = {
		label = 'Vicodin 10MG',
		weight = 2,
		stack = true,
		close = true,
	},

	['vic5'] = {
		label = 'Vicodin 5MG',
		weight = 2,
		stack = true,
		close = true,
	},

	['recoveredbullet'] = {
		label = 'Recovered Bullet',
		weight = 1,
		stack = true,
		close = false,
	},

    -- Wasabi Crutch

    ['crutch'] = {
		label = 'Crutch',
		weight = 165,
		stack = false,
		close = true,
	},
	['wheelchair'] = {
		label = 'Wheelchair',
		weight = 540,
		stack = false,
		close = true,
	},

    -- .·:'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''':·.
    -- : :                                                                          : :
    -- : :  __        __                  _      _   ____         _  _              : :
    -- : :  \ \      / /__ _  ___   __ _ | |__  (_) |  _ \  ___  | |(_)  ___  ___   : :
    -- : :   \ \ /\ / // _` |/ __| / _` || '_ \ | | | |_) |/ _ \ | || | / __|/ _ \  : :
    -- : :    \ V  V /| (_| |\__ \| (_| || |_) || | |  __/| (_) || || || (__|  __/  : :
    -- : :     \_/\_/  \__,_||___/ \__,_||_.__/ |_| |_|    \___/ |_||_| \___|\___|  : :
    -- : :                                                                          : :
    -- '·:..........................................................................:·'

    ['bobby_pin'] = {
		label = 'Bobby Pin',
		weight = 2,
		stack = true,
		close = true,
	},

	['tracking_bracelet '] = {
		label = 'Tracking Bracelet',
		weight = 2,
		stack = true,
		close = true,
	},
    ['uvlight'] = {
	    label = 'UV Light',
	    weight = 95,
	    stack = false
    },
    ['bleachwipes'] = {
    	label = 'Bleach Wipes',
    	weight = 185,
    	stack = true
    },


    -- .·:'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''':·.
    -- : :                                                                                    : :
    -- : :   _____  _                      __  __              _                    _         : :
    -- : :  |_   _|/ |  __ _   ___  _ __  |  \/  |  ___   ___ | |__    __ _  _ __  (_)  ___   : :
    -- : :    | |  | | / _` | / _ \| '__| | |\/| | / _ \ / __|| '_ \  / _` || '_ \ | | / __|  : :
    -- : :    | |  | || (_| ||  __/| |    | |  | ||  __/| (__ | | | || (_| || | | || || (__   : :
    -- : :    |_|  |_| \__, | \___||_|    |_|  |_| \___| \___||_| |_| \__,_||_| |_||_| \___|  : :
    -- : :             |___/                                                                  : :
    -- : :                                                                                    : :
    -- '·:....................................................................................:·'

    ["t1ger_vehicledoor"] = {
        label = "Vehicle Door",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_vehiclehood"] = {
        label = "Vehicle Hood",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_vehicletrunk"] = {
        label = "Vehicle Trunk",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_vehiclewheel"] = {
        label = "Vehicle Wheel",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_vehiclewindow"] = {
        label = "Vehicle Window",
        weight = 1,
        stack = true,
        close = true
    },
    -- Core Parts
    ["t1ger_alternator"] = {
        label = "Alternator",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_brakes"] = {
        label = "Brakes",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_electricmotor"] = {
        label = "Electric Motor",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_evbattery"] = {
        label = "EV Battery",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_fuelinjector"] = {
        label = "Fuel Injector",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_powersteeringpump"] = {
        label = "Power Steering Pump",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_radiator"] = {
        label = "Radiator",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_transmission"] = {
        label = "Transmission",
        weight = 1,
        stack = true,
        close = true
    },
    -- Service Parts
    ["t1ger_airfilter"] = {
        label = "Air Filter",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_batterycoolant"] = {
        label = "Battery Coolant",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_brakefluid"] = {
        label = "Brake Fluid",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_brakepad"] = {
        label = "Brake Pads",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_coolant"] = {
        label = "Coolant",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_drivebelt"] = {
        label = "Drive Belt",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_fuelfilter"] = {
        label = "Fuel Filter",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_hvwiring"] = {
        label = "High Voltage Wiring",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_oilfilter"] = {
        label = "Oil Filter",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_sparkplugs"] = {
        label = "Spark Plugs",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_steeringfluid"] = {
        label = "Steering Fluid",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_tires"] = {
        label = "Tires",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_transmissionfluid"] = {
        label = "Transmission Fluid",
        weight = 1,
        stack = true,
        close = true
    },
    -- Kits
    ["t1ger_repairkit"] = {
        label = "Repair Kit",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_repairkit_adv"] = {
        label = "Advanced Repair Kit",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_carjack"] = {
        label = "Car Jack",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_patchkit"] = {
        label = "Patch Kit",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_fuelcan"] = {
        label = "Fuel Can",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_jumpstarter"] = {
        label = "Jump Starter",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_repairkit_tire"] = {
        label = "Tire Repair Kit",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_diagnostictool"] = {
        label = "Vehicle Diagnostic Tool",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_servicebook"] = {
        label = "Service Book",
        weight = 1,
        stack = true,
        close = true
    },
    -- Prop Emotes
    ["t1ger_roadcone"] = {
        label = "Road Cone",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_toolstrolley"] = {
        label = "Tools Trolley",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_toolbox"] = {
        label = "Tool Box",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_consign"] = {
        label = "Con Sign",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_roadbarrier"] = {
        label = "Road Barrier",
        weight = 1,
        stack = true,
        close = true
    },
    -- Materials
    ["scrap_metal"] = {
		label = "Scrap Metal",
		weight = 1,
		stack = true,
		close = true,
	},
	["steel"] = {
		label = "Steel",
		weight = 1,
		stack = true,
		close = true,
	},
	["aluminium"] = {
		label = "Aluminium",
		weight = 1,
		stack = true,
		close = true,
	},
	["plastic"] = {
		label = "Plastic",
		weight = 1,
		stack = true,
		close = true,
	},
	["rubber"] = {
		label = "Rubber",
		weight = 1,
		stack = true,
		close = true,
	},
	["electric_scrap"] = {
		label = "Electric Scrap",
		weight = 1,
		stack = true,
		close = true,
	},
	["glass"] = {
		label = "Glass",
		weight = 1,
		stack = true,
		close = true,
	},
	["copper"] = {
		label = "Copper",
		weight = 1,
		stack = true,
		close = true,
	},
	["carbon_fiber"] = {
		label = "Carbon Fiber",
		weight = 1,
		stack = true,
		close = true,
	},
	["brass"] = {
		label = "Brass",
		weight = 1,
		stack = true,
		close = true,
	},
	["synthetic_oil"] = {
		label = "Synthetic Oil",
		weight = 1,
		stack = true,
		close = true,
	},
	["acid"] = {
		label = "Synthetic Acid",
		weight = 1,
		stack = true,
		close = true,
	},

    -- .·:'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''':·.
    -- : :                                                                  : :
    -- : :   _____  _                      _____                            : :
    -- : :  |_   _|/ |  __ _   ___  _ __  |_   _|_   _  _ __    ___  _ __   : :
    -- : :    | |  | | / _` | / _ \| '__|   | | | | | || '_ \  / _ \| '__|  : :
    -- : :    | |  | || (_| ||  __/| |      | | | |_| || | | ||  __/| |     : :
    -- : :    |_|  |_| \__, | \___||_|      |_|  \__,_||_| |_| \___||_|     : :
    -- : :             |___/                                                : :
    -- : :                                                                  : :
    -- '·:..................................................................:·'

    ["tuner_tablet"] = {
        label = "Tuner Tablet",
        weight = 1,
        stack = true,
        close = true,
    },
    ["tuner_repairkit"] = {
        label = "Tuner Repair Kit",
        weight = 1,
        stack = true,
        close = true,
    },
    ["tuner_enghoist"] = {
        label = "Tuner Engine Hoist",
        weight = 1,
        stack = true,
        close = true,
    },
    ["nos_shots_bottle"] = {
        label = "NOS 10-Shots (1lb)",
        weight = 3,
        stack = true,
        close = true,
    },
    ["nos_empty_bottle"] = {
        label = "NOS Empty (1lb)",
        weight = 1,
        stack = true,
        close = true,
    },
    ["nos_purge_dye"] = {
        label = "NOS Purge Dye",
        weight = 1,
        stack = true,
        close = true,
    },
    -- Mods:
    ["mod_engine"] = {
        label = "Vehicle Engine",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_brakes"] = {
        label = "Vehicle Brake",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_transmission"] = {
        label = "Vehicle Transmission",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_suspension"] = {
        label = "Vehicle Suspension",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_armor"] = {
        label = "Vehicle Armor",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_turbo"] = {
        label = "Vehicle Turbo",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_exhaust"] = {
        label = "Vehicle Exhaust",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_extras"] = {
        label = "Vehicle Extras",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_exterior"] = {
        label = "Vehicle Exterior",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_interior"] = {
        label = "Vehicle Interior",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_fender"] = {
        label = "Vehicle Fender",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_frame"] = {
        label = "Vehicle Chassis",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_frontbumper"] = {
        label = "Vehicle Front Bumper",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_grille"] = {
        label = "Vehicle Grille",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_hood"] = {
        label = "Vehicle Hood",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_horn"] = {
        label = "Vehicle Horn",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_light"] = {
        label = "Vehicle Light",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_livery"] = {
        label = "Vehicle Livery",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_neon"] = {
        label = "Vehicle Neon",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_plate"] = {
        label = "Vehicle Plate",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_rearbumper"] = {
        label = "Vehicle Rear Bumper",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_respray"] = {
        label = "Vehicle Respray",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_rim"] = {
        label = "Vehicle Rim",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_roof"] = {
        label = "Vehicle Roof",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_sideskirt"] = {
        label = "Vehicle Side Skirt",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_spoiler"] = {
        label = "Vehicle Spoiler",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_tyresmoke"] = {
        label = "Vehicle Tyre Smoke",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_windowtint"] = {
        label = "Vehicle Window Tint",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_bullettires"] = {
        label = "Bulletproof Tires",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_drifttires"] = {
        label = "Drift Tires",
        weight = 1,
        stack = true,
        close = true,
    },
    ["mod_stocktires"] = {
        label = "Stock Tires",
        weight = 1,
        stack = true,
        close = true,
    },

    -- .·:''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''':·.
    -- : :                                                                               : :
    -- : :   __  __  _____   ____             _                                    _     : :
    -- : :  |  \/  ||_   _| |  _ \  ___  ___ | |_  __ _  _   _  _ __  __ _  _ __  | |_   : :
    -- : :  | |\/| |  | |   | |_) |/ _ \/ __|| __|/ _` || | | || '__|/ _` || '_ \ | __|  : :
    -- : :  | |  | |  | |   |  _ <|  __/\__ \| |_| (_| || |_| || |  | (_| || | | || |_   : :
    -- : :  |_|  |_|  |_|   |_| \_\\___||___/ \__|\__,_| \__,_||_|   \__,_||_| |_| \__|  : :
    -- : :                                                                               : :
    -- '·:...............................................................................:·'

    ["restaurant_food"] = {
        label = "Restaurant food",
        weight = 0,
        stack = true,
        close = true,
        client = {
            export = 'mt-restaurants.useFoodItem'
        }
    },
    ["restaurant_box"] = {
        label = "Restaurant box",
        weight = 0,
        stack = true,
        close = true,
        client = {
            export = 'mt-restaurants.useBoxItem'
        }
    },
    ["restaurant_menu"] = {
        label = "Restaurant menu",
        weight = 0,
        stack = true,
        close = true,
        client = {
            export = 'mt-restaurants.openMenu'
        }
    },
    ['meat'] = {
        label = 'Meat',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['fish'] = {
        label = 'Fish',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['onion'] = {
        label = 'Onion',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['carrot'] = {
        label = 'Carrot',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['lettuce'] = {
        label = 'Lettuce',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['cucumber'] = {
        label = 'Cucumber',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['potato'] = {
        label = 'Potato',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['tomato'] = {
        label = 'Tomato',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['coffee_beans'] = {
        label = 'Coffee Beans',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['wheat'] = {
        label = 'Wheat',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['corn'] = {
        label = 'Corn',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['strawberry'] = {
        label = 'Strawerry',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['watermelon'] = {
        label = 'Watermelon',
        weight = 5,
        stack = true,
        close = true,
        description = '',
    },
    ['soya'] = {
        label = 'Soya',
        weight = 8,
        stack = true,
        close = true,
        description = '',
    },
    ['pineapple'] = {
        label = 'Pineapple',
        weight = 10,
        stack = true,
        close = true,
        description = '',
    },
    
    ['apple'] = {
        label = 'Apple',
        weight = 12,
        stack = true,
        close = true,
        description = '',
    },
    ['pear'] = {
        label = 'Pear',
        weight = 12,
        stack = true,
        close = true,
        description = '',
    },
    ['lemon'] = {
        label = 'Lemon',
        weight = 12,
        stack = true,
        close = true,
        description = '',
    },	
    ['banana'] = {
        label = 'Banana',
        weight = 17,
        stack = true,
        close = true,
        description = '',
    },
    ['orange'] = {
        label = 'Orange',
        weight = 15,
        stack = true,
        close = true,
        description = '',
    },
    ['peach'] = {
        label = 'Peach',
        weight = 13,
        stack = true,
        close = true,
        description = '',
    },
    ['mango'] = {
        label = 'Mango',
        weight = 13,
        stack = true,
        close = true,
        description = '',
    },
    ['soy_sauce'] = {
        label = 'Soy Sauce',
        weight = 13,
        stack = true,
        close = true,
        description = '',
    },
    ['rice'] = {
        label = 'Rice',
        weight = 13,
        stack = true,
        close = true,
        description = '',
    },
    ['chicken'] = {
        label = 'Chicken',
        weight = 13,
        stack = true,
        close = true,
        description = '',
    },
    ['sesame_seed'] = {
        label = 'Sesame Seed',
        weight = 13,
        stack = true,
        close = true,
        description = '',
    },
    
    
    ['cut_chicken'] = {
        label = 'Chicken',
        weight = 13,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_meat'] = {
        label = 'Cut meat',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_fish'] = {
        label = 'Cut fish',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_onion'] = {
        label = 'Cut onion',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_carrot'] = {
        label = 'Cut carrot',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_lettuce'] = {
        label = 'Cut lettuce',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_cucumber'] = {
        label = 'Cut cucumber',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_potato'] = {
        label = 'Cut potato',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_tomato'] = {
        label = 'Cut tomato',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_coffee'] = {
        label = 'Coffee powder',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_wheat'] = {
        label = 'Flour',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_corn'] = {
        label = 'Corn flour',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_strawberry'] = {
        label = 'Cut strawberry',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_watermelon'] = {
        label = 'Cut watermelon',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_soya'] = {
        label = 'Cut tofu',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_pineapple'] = {
        label = 'Cut pineapple',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_apple'] = {
        label = 'Cut apple',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_pear'] = {
        label = 'Cut pear',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_lemon'] = {
        label = 'Cut lemon',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_banana'] = {
        label = 'Cut banana',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_peach'] = {
        label = 'Cut peach',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_mango'] = {
        label = 'Cut mango',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    ['cut_orange'] = {
        label = 'Cut orange',
        weight = 20,
        stack = true,
        close = true,
        description = '',
    },
    
    -- .·:''''''''''''''''''''''''''''''''':·.
    -- : :                                 : :
    -- : :   ____                          : :
    -- : :  |  _ \  ___  ___   _ __  ___   : :
    -- : :  | |_) |/ __|/ _ \ | '__|/ _ \  : :
    -- : :  |  _ <| (__| (_) || |  |  __/  : :
    -- : :  |_| \_\\___|\___/ |_|   \___|  : :
    -- : :                                 : :
    -- '·:.................................:·'
    
    ['sludgie'] = {
        name = 'sludgie',
        label = 'Sludgie',
        weight = 350,
        client = {
            status = { thirst = 200000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = 'prop_ld_can_01', pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
            usetime = 2500,
            notification = 'You quenched your thirst with a Coffee'
        }
    },
    ['ecola_light'] = {
        name = 'ecola_light',
        label = 'Ecola light',
        weight = 350,
        client = {
            status = { thirst = 200000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = 'prop_ld_can_01', pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
            usetime = 2500,
            notification = 'You quenched your thirst with a Coffee'
        }
    },
    ['ecola'] = {
        name = 'ecola',
        label = 'Ecola',
        weight = 350,
        client = {
            status = { thirst = 200000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = 'prop_ld_can_01', pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
            usetime = 2500,
            notification = 'You quenched your thirst with a Coffee'
        }
    },
    ['coffee'] = {
        name = 'coffee',
        label = 'Coffee',
        weight = 350,
        client = {
            status = { thirst = 200000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = 'prop_ld_can_01', pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
            usetime = 2500,
            notification = 'You quenched your thirst with a Coffee'
        }
    },
    ['fries'] = {
        name = 'fries',
        label = 'Fries',
        weight = 350,
        client = {
            status = { hunger = 200000 },
            anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
            prop = { model = 'prop_food_cb_chips', pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
            usetime = 2500,
            notification = 'You eat Fries'
        }
    },
    ['pizza_ham'] = {
        name = 'pizza_ham',
        label = 'Pizza Ham',
        weight = 350,
        client = {
            status = { hunger = 200000 },
            anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
            prop = { model = 'prop_food_cb_chips', pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
            usetime = 2500,
            notification = 'You eat Fries'
        }
    },
    ['chips'] = {
        name = 'chips',
        label = 'Chips',
        weight = 350,
        client = {
            status = { hunger = 200000 },
            anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
            prop = { model = 'prop_food_cb_chips', pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
            usetime = 2500,
            notification = 'You eat Chips'
        }
    },
    ['donut'] = {
        name = 'donut',
        label = 'Donut',
        weight = 350,
        client = {
            status = { hunger = 200000 },
            anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
            prop = { model = 'prop_amb_donut', pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
            usetime = 2500,
            notification = 'You eat Donut'
        }
    },
    ['wire_cutter'] = {
        name = 'wire_cutter',
        label = 'cutter',
        weight = 100,
        stack = true,
        consume = 0,
        close = true,
    },
    ['cigarrete'] = {
        name = 'cigarrete',
        label = 'Cigarrete',
        weight = 100,
        stack = true,
        consume = 0,
        close = true,
    },
    ['screwdriver'] = {
        name = 'screwdriver',
        label = 'Screw Driver',
        weight = 100,
        stack = true,
        consume = 0,
        close = true,
    },
    
    ['spray'] = {
    	label = 'Spray',
    	weight = 250,
    	close = true,
    	consume = 0,
    	client = {},
    	server = {
    		export = 'rcore_spray.spray',
    	},
    },
    ['spray_remover'] = {
    	label = 'Spray Remover',
    	weight = 250,
    	close = true,
    	consume = 0,
    	client = {},
    	server = {
    		export = 'rcore_spray.spray_remover',
    	},
    },
    
    -- .·:''''''''''''''''''''''''''':·.
    -- : :                           : :
    -- : :   ____    _   _    ____   : :
    -- : :  |  _ \  | | | |  / ___|  : :
    -- : :  | |_) | | | | | | |  _   : :
    -- : :  |  __/  | |_| | | |_| |  : :
    -- : :  |_|      \___/   \____|  : :
    -- : :                           : :
    -- '·:...........................:·'
    
    -------------
    -- Fishing --
    -------------
    
    ["largemouthbass"] = {
        label = "Largemouth Bass",
        weight = 3000,
        stack = true,
        close = true,
        description = "Fish for Fishing.",
        client = {
            image = "largemouthbass.png",
        },
        name = "largemouthbass",
        type = "item",
        image = "largemouthbass.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["item_bench"] = {
        label = "Workbench",
        weight = 15000,
        stack = false,
        close = true,
        description = "A workbench to craft items.",
        client = {
            image = "item_bench.png",
        },
        name = "item_bench",
        type = "item",
        image = "item_bench.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishingnet"] = {
        label = "Fish Net",
        weight = 5000,
        stack = false,
        close = true,
        description = "A net used for catching fish!",
        client = {
            image = "fishingnet.png",
        },
        name = "fishingnet",
        type = "item",
        image = "fishingnet.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["emerald"] = {
        label = "Emerald",
        weight = 3000,
        stack = true,
        close = true,
        description = "Emerald",
        client = {
            image = "emerald.png",
        },
        name = "emerald",
        type = "item",
        image = "emerald.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["chestkey"] = {
        label = "Key",
        weight = 1000,
        stack = true,
        close = true,
        description = "A gold key.",
        client = {
            image = "chestkey.png",
        },
        name = "chestkey",
        type = "item",
        image = "chestkey.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["rainbowtrout"] = {
        label = "Rainbowtrout",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for rainbowtrout",
        client = {
            image = "rainbowtrout.png",
        },
        name = "rainbowtrout",
        type = "item",
        image = "rainbowtrout.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["stripedbass"] = {
        label = "Stripedbass",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for stripedbass",
        client = {
            image = "stripedbass.png",
        },
        name = "stripedbass",
        type = "item",
        image = "stripedbass.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["catfish"] = {
        label = "Catfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for catfish",
        client = {
            image = "catfish.png",
        },
        name = "catfish",
        type = "item",
        image = "catfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["swordfish"] = {
        label = "Swordfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for swordfish",
        client = {
            image = "swordfish.png",
        },
        name = "swordfish",
        type = "item",
        image = "swordfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["cookedfish"] = {
        label = "Cookedfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for cookedfish",
        client = {
            image = "cookedfish.png",
        },
        name = "cookedfish",
        type = "item",
        image = "cookedfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishingrod3"] = {
        label = "Fishingrod3",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishingrod3",
        client = {
            image = "fishingrod3.png",
        },
        name = "fishingrod3",
        type = "item",
        image = "fishingrod3.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fish"] = {
        label = "Fish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for fish",
        client = {
            image = "fish.png",
        },
        name = "fish",
        type = "item",
        image = "fish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["treasuremap"] = {
        label = "Treasuremap",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for treasuremap",
        client = {
            image = "treasuremap.png",
        },
        name = "treasuremap",
        type = "item",
        image = "treasuremap.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["ruby"] = {
        label = "Ruby",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for ruby",
        client = {
            image = "ruby.png",
        },
        name = "ruby",
        type = "item",
        image = "ruby.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishingbait"] = {
        label = "Fishingbait",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for fishingbait",
        client = {
            image = "fishingbait.png",
        },
        name = "fishingbait",
        type = "item",
        image = "fishingbait.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["treasurechest"] = {
        label = "Treasurechest",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for treasurechest",
        client = {
            image = "treasurechest.png",
        },
        name = "treasurechest",
        type = "item",
        image = "treasurechest.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["attachment_bench"] = {
        label = "Attachment bench",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for attachment_bench",
        client = {
            image = "attachment_bench.png",
        },
        name = "attachment_bench",
        type = "item",
        image = "attachment_bench.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishinglure"] = {
        label = "Fishinglure",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishinglure",
        client = {
            image = "fishinglure.png",
        },
        name = "fishinglure",
        type = "item",
        image = "fishinglure.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["perfectlycookedfish"] = {
        label = "Perfectlycookedfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for perfectlycookedfish",
        client = {
            image = "perfectlycookedfish.png",
        },
        name = "perfectlycookedfish",
        type = "item",
        image = "perfectlycookedfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["salmon"] = {
        label = "Salmon",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for salmon",
        client = {
            image = "salmon.png",
        },
        name = "salmon",
        type = "item",
        image = "salmon.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["tunafish"] = {
        label = "Tunafish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for tunafish",
        client = {
            image = "tunafish.png",
        },
        name = "tunafish",
        type = "item",
        image = "tunafish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["tigershark"] = {
        label = "Tigershark",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for tigershark",
        client = {
            image = "tigershark.png",
        },
        name = "tigershark",
        type = "item",
        image = "tigershark.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishinglure2"] = {
        label = "Fishinglure2",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishinglure2",
        client = {
            image = "fishinglure2.png",
        },
        name = "fishinglure2",
        type = "item",
        image = "fishinglure2.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["codfish"] = {
        label = "Codfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for codfish",
        client = {
            image = "codfish.png",
        },
        name = "codfish",
        type = "item",
        image = "codfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["eelfish"] = {
        label = "Eelfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for eelfish",
        client = {
            image = "eelfish.png",
        },
        name = "eelfish",
        type = "item",
        image = "eelfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["skillreel"] = {
        label = "Skillreel",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for skillreel",
        client = {
            image = "skillreel.png",
        },
        name = "skillreel",
        type = "item",
        image = "skillreel.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishingfireplace"] = {
        label = "Fishingfireplace",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishingfireplace",
        client = {
            image = "fishingfireplace.png",
        },
        name = "fishingfireplace",
        type = "item",
        image = "fishingfireplace.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["yellowdiamond"] = {
        label = "Yellowdiamond",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for yellowdiamond",
        client = {
            image = "yellowdiamond.png",
        },
        name = "yellowdiamond",
        type = "item",
        image = "yellowdiamond.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishingshovel"] = {
        label = "Fishingshovel",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for fishingshovel",
        client = {
            image = "fishingshovel.png",
        },
        name = "fishingshovel",
        type = "item",
        image = "fishingshovel.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["proreel"] = {
        label = "Proreel",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for proreel",
        client = {
            image = "proreel.png",
        },
        name = "proreel",
        type = "item",
        image = "proreel.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["goldfish"] = {
        label = "Goldfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for goldfish",
        client = {
            image = "goldfish.png",
        },
        name = "goldfish",
        type = "item",
        image = "goldfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["redfish"] = {
        label = "Redfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for redfish",
        client = {
            image = "redfish.png",
        },
        name = "redfish",
        type = "item",
        image = "redfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["captainskull"] = {
        label = "Captainskull",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for captainskull",
        client = {
            image = "captainskull.png",
        },
        name = "captainskull",
        type = "item",
        image = "captainskull.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishingrod2"] = {
        label = "Fishingrod2",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishingrod2",
        client = {
            image = "fishingrod2.png",
        },
        name = "fishingrod2",
        type = "item",
        image = "fishingrod2.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["killerwhale"] = {
        label = "Killerwhale",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for killerwhale",
        client = {
            image = "killerwhale.png",
        },
        name = "killerwhale",
        type = "item",
        image = "killerwhale.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["sapphire"] = {
        label = "Sapphire",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for sapphire",
        client = {
            image = "sapphire.png",
        },
        name = "sapphire",
        type = "item",
        image = "sapphire.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["bottlemap"] = {
        label = "Bottlemap",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for bottlemap",
        client = {
            image = "bottlemap.png",
        },
        name = "bottlemap",
        type = "item",
        image = "bottlemap.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishingtrowl"] = {
        label = "Fishingtrowl",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishingtrowl",
        client = {
            image = "fishingtrowl.png",
        },
        name = "fishingtrowl",
        type = "item",
        image = "fishingtrowl.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["gholfish"] = {
        label = "Gholfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for gholfish",
        client = {
            image = "gholfish.png",
        },
        name = "gholfish",
        type = "item",
        image = "gholfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishingrod"] = {
        label = "Fishingrod",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishingrod",
        client = {
            image = "fishingrod.png",
        },
        name = "fishingrod",
        type = "item",
        image = "fishingrod.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["stingraymeat"] = {
        label = "Stingraymeat",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for stingraymeat",
        client = {
            image = "stingraymeat.png",
        },
        name = "stingraymeat",
        type = "item",
        image = "stingraymeat.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["bluefish"] = {
        label = "Bluefish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for bluefish",
        client = {
            image = "bluefish.png",
        },
        name = "bluefish",
        type = "item",
        image = "bluefish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishinganchor"] = {
        label = "Fishinganchor",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishinganchor",
        client = {
            image = "fishinganchor.png",
        },
        name = "fishinganchor",
        type = "item",
        image = "fishinganchor.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["sockeyesalmon"] = {
        label = "Sockeyesalmon",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for sockeyesalmon",
        client = {
            image = "sockeyesalmon.png",
        },
        name = "sockeyesalmon",
        type = "item",
        image = "sockeyesalmon.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["rockfish"] = {
        label = "Rockfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for rockfish",
        client = {
            image = "rockfish.png",
        },
        name = "rockfish",
        type = "item",
        image = "rockfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["flyfish"] = {
        label = "Flyfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for flyfish",
        client = {
            image = "flyfish.png",
        },
        name = "flyfish",
        type = "item",
        image = "flyfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["tarponfish"] = {
        label = "Tarponfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for tarponfish",
        client = {
            image = "tarponfish.png",
        },
        name = "tarponfish",
        type = "item",
        image = "tarponfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishinghalibut"] = {
        label = "Fishinghalibut",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for fishinghalibut",
        client = {
            image = "fishinghalibut.png",
        },
        name = "fishinghalibut",
        type = "item",
        image = "fishinghalibut.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["anglerfish"] = {
        label = "Anglerfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for anglerfish",
        client = {
            image = "anglerfish.png",
        },
        name = "anglerfish",
        type = "item",
        image = "anglerfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["kingsalmon"] = {
        label = "Kingsalmon",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for kingsalmon",
        client = {
            image = "kingsalmon.png",
        },
        name = "kingsalmon",
        type = "item",
        image = "kingsalmon.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["mahimahi"] = {
        label = "Mahimahi",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for mahimahi",
        client = {
            image = "mahimahi.png",
        },
        name = "mahimahi",
        type = "item",
        image = "mahimahi.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["crawfish"] = {
        label = "Crawfish",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for crawfish",
        client = {
            image = "crawfish.png",
        },
        name = "crawfish",
        type = "item",
        image = "crawfish.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["oceansturgeon"] = {
        label = "Oceansturgeon",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for oceansturgeon",
        client = {
            image = "oceansturgeon.png",
        },
        name = "oceansturgeon",
        type = "item",
        image = "oceansturgeon.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishinglog"] = {
        label = "Fishinglog",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishinglog",
        client = {
            image = "fishinglog.png",
        },
        name = "fishinglog",
        type = "item",
        image = "fishinglog.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["fishingcrabtrap"] = {
        label = "Fishingcrabtrap",
        weight = 1000,
        stack = false,
        close = true,
        description = "Description for fishingcrabtrap",
        client = {
            image = "fishingcrabtrap.png",
        },
        name = "fishingcrabtrap",
        type = "item",
        image = "fishingcrabtrap.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["bluecrab"] = {
        label = "Bluecrab",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for bluecrab",
        client = {
            image = "bluecrab.png",
        },
        name = "bluecrab",
        type = "item",
        image = "bluecrab.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["dungenesscrab"] = {
        label = "Dungenesscrab",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for dungenesscrab",
        client = {
            image = "dungenesscrab.png",
        },
        name = "dungenesscrab",
        type = "item",
        image = "dungenesscrab.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["rockcrab"] = {
        label = "Rockcrab",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for rockcrab",
        client = {
            image = "rockcrab.png",
        },
        name = "rockcrab",
        type = "item",
        image = "rockcrab.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["redcrab"] = {
        label = "Redcrab",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for redcrab",
        client = {
            image = "redcrab.png",
        },
        name = "redcrab",
        type = "item",
        image = "redcrab.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["snowcrab"] = {
        label = "Snowcrab",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for snowcrab",
        client = {
            image = "snowcrab.png",
        },
        name = "snowcrab",
        type = "item",
        image = "snowcrab.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    ["cookedcrab"] = {
        label = "Cookedcrab",
        weight = 1000,
        stack = true,
        close = true,
        description = "Description for cookedcrab",
        client = {
            image = "cookedcrab.png",
        },
        name = "cookedcrab",
        type = "item",
        image = "cookedcrab.png",
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
    },
    
    -- .·:''''''''''''''''''':·.
    -- : : :::====  :::====  : :
    -- : : :::  === :::  === : :
    -- : : ======== =======  : :
    -- : : ===  === ===      : :
    -- : : ===  === ===      : :
    -- '·:...................:·'
    
    
    -- AP Court
    
    ['lawyerid'] = {
        label = 'Bar License ID Card.',
        weight = 1,
        consume = 0,
        stack = false,
        close = true,
        description = nil
    },
    
    
    -- AP Documents
    
    ['document'] = {
        label = 'Document',
        weight = 1,
        consume = 0,
        stack = false,
        close = true,
        description = nil
    },
    
    ['emptydocuments'] = {
        label = 'Blank Documents',
        weight = 1,
        consume = 0,
        stack = true,
        close = true,
        description = nil
    },
    
    ['portablecopier'] = {
        label = 'Portable Document Copier',
        weight = 1,
        consume = 0,
        stack = true,
        close = false,
        description = nil
    },


-- .·:'''''''''''''''''''''''''''''''''''''''''''':·.
-- : :                                            : :
-- : :   ____       _     _                       : :
-- : :  |  _ \ ___ | |__ | |__   ___ _ __ _   _   : :
-- : :  | |_) / _ \| '_ \| '_ \ / _ \ '__| | | |  : :
-- : :  |  _ < (_) | |_) | |_) |  __/ |  | |_| |  : :
-- : :  |_| \_\___/|_.__/|_.__/ \___|_|   \__, |  : :
-- : :                                    |___/   : :
-- : :                                            : :
-- '·:............................................:·'


    ['thermal_charge'] = {
        label = 'Thermal charge',
        weight = 500,
        stack = true,
        close = true,
        description = 'Use to melt some doors'
    },

    ['gas_mask'] = {
        label = 'Gas mask',
        weight = 500,
        stack = true,
        close = true,
        description = 'Protects from lethal gas'
    },


-- .·:''''''''''''''''''''''''''''''''''''''''''''''''''''''':·.
-- : :                                                       : :
-- : :   ____  _   _  ____   ____                   _        : :
-- : :  |  _ \| | | |/ ___| |  _ \ ___  _   _  __ _| | ___   : :
-- : :  | |_) | | | | |  _  | |_) / _ \| | | |/ _` | |/ _ \  : :
-- : :  |  __/| |_| | |_| | |  _ < (_) | |_| | (_| | |  __/  : :
-- : :  |_|    \___/ \____| |_| \_\___/ \__, |\__,_|_|\___|  : :
-- : :                                  |___/                : :
-- : :                                                       : :
-- '·:.......................................................:·'


    ["uav_royale"] = {
      label = "UAV",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "spyplane.png",
      },
    },
    
    ["armor1_royale"] = {
      label = "Light armor",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "armor1.png",
      },
    },
    
    ["armor2_royale"] = {
      label = "Medium armor",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "armor2.png",
      },
    },
    
    ["armor3_royale"] = {
      label = "Heavy armor",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "armor3.png",
      },
    },
    
    ["bandage_royale"] = {
      label = "Bandage",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "bandage.png",
      },
    },
    
    ["jump_royale"] = {
      label = "Super Jump",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "jump.png",
      },
    },
    
    ["juice_royale"] = {
      label = "Juice",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "bs_softdrink.png",
      },
    },
    
    ["pug_vr"] = {
      label = "Vr Headset",
      weight = 2000,
      stack = true,
      close = true,
      description = "A simulation inside of a simulation.",
      client = {
        image = "pug_vr.png",
      },
    },
    
    ["rifle_ammo_royale"] = {
      label = "Rifle ammo",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "rifle_ammo.png",
      },
    },
    
    ["smg_ammo_royale"] = {
      label = "SMG ammo",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "smg_ammo.png",
      },
    },
    
    ["pistol_ammo_royale"] = {
      label = "Pistol ammo",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "pistol_ammo.png",
      },
    },
    
    ["shotgun_ammo_royale"] = {
      label = "Shotgun ammo",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "shotgun_ammo.png",
      },
    },
    
    ["mg_ammo_royale"] = {
      label = "MG ammo",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "mg_ammo.png",
      },
    },
    
    ["snp_ammo_royale"] = {
      label = "Sniper ammo",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "snp_ammo.png",
      },
    },
    
    ["armorroyale_royale"] = {
      label = "Armor",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "armor.png",
      },
    },
    
    ["healthroyale_royale"] = {
      label = "Health Kit",
      weight = 1000,
      stack = true,
      close = true,
      description = "USED IN ROYALE ONLY.",
      client = {
        image = "firstaid.png",
      },
    },

-- .·:'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''':·.
-- : :                                                              : :
-- : :    ___   ____    ____                                        : :
-- : :   / _ \ / ___|  / ___| __ _ _ __   __ ___      ____ _ _ __   : :
-- : :  | | | | |  _  | |  _ / _` | '_ \ / _` \ \ /\ / / _` | '__|  : :
-- : :  | |_| | |_| | | |_| | (_| | | | | (_| |\ V  V / (_| | |     : :
-- : :   \___/ \____|  \____|\__,_|_| |_|\__, | \_/\_/ \__,_|_|     : :
-- : :                                   |___/                      : :
-- : :                                                              : :
-- '·:..............................................................:·'

    ['gang_dogtag'] = {
        label = 'Gang Dogtag',
        weight = 100,
        stack = false, -- Each dogtag is unique
        close = true,
        description = 'A dogtag from a fallen rival gang member. Contains their information.',
        buttons = {
            {
                label = 'Inspect Tag',
                action = function(slot)
                    -- This allows players to view tag details
                    TriggerEvent('og-gangwar:client:inspectTag', slot)
                end
            }
        }
    },


    ['housekey'] = {
        label = 'House Key',
        weight = 0.250,
        stack = false,
        close = true,
        consume = false,
        description = 'Your house key, do not lose it.',
        server = {
            export = 'qs-housing.useHouseKey'
        },
        consume = 0
    },
    
    ["weed_white-widow"] = {
        label = "White Widow weed",
        weight = 150,
        stack = false,
    },
    
    ["weed_skunk"] = {
        label = "Skunk weed",
        weight = 150,
        stack = false,
    },
    
    ["weed_purple-haze"] = {
        label = "Purple Haze weed",
        weight = 150,
        stack = false,
    },
    
    ["weed_og-kush"] = {
        label = "OG Kush weed",
        weight = 150,
        stack = false,
    },
    
    ["weed_amnesia"] = {
        label = "Amnesia weed",
        weight = 150,
        stack = false,
    },
    
    ["weed_ak47"] = {
        label = "AK47 weed",
        weight = 150,
        stack = false,
    },
    
    ["weed_white-widow_seed"] = {
        label = "White Widow seed",
        weight = 50,
        stack = false,
    },
    
    ["weed_skunk_seed"] = {
        label = "Skunk seed",
        weight = 50,
        stack = false,
    },
    
    ["weed_purple-haze_seed"] = {
        label = "Purple Haze seed",
        weight = 50,
        stack = false,
    },
    
    ["weed_og-kush_seed"] = {
        label = "OG Kush seed",
        weight = 50,
        stack = false,
    },
    
    ["weed_amnesia_seed"] = {
        label = "Amnesia seed",
        weight = 50,
        stack = false,
    },
    
    ["weed_ak47_seed"] = {
        label = "AK47 seed",
        weight = 50,
        stack = false,
    },
    
    ["empty_weed_bag"] = {
        label = "Empty weed bag",
        weight = 50,
        stack = true,
    },
    
    ["weed_nutrition"] = {
        label = "Weed nutrition",
        weight = 500,
        stack = false,
    },
    
    ["lockpick"] = {
        label = "Lockpick",
        weight = 100,
        stack = true,
    },
    
    ["police_stormram"] = {
        label = "Police Storm Ram",
        weight = 800,
        stack = false,
    },


}



