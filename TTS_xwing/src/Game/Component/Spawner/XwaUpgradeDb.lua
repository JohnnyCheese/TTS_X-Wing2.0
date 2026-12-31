xwaUpgradeDb = {}

xwaUpgradeDb['captive-legendsandrelics'] = {
    name = "Captive",
    slot = 'Crew',
    limited = 1,
    charge = 1,
    extended_width = true,
    restriction = { faction = { ['galacticempire'] = true, ['firstorder'] = true, ['separatistalliance'] = true } }
}

xwaUpgradeDb['modifiedr4punit-legendsandrelics'] = {
    name = "Modified R4-P Unit",
    slot = 'Astromech',
    charge = 1,
    extended_width = true,
    restriction = { faction = { ['rebelalliance'] = true } }
}

xwaUpgradeDb['flightassistastromech-legendsandrelics'] = {
    name = "Flight-Assist Astromech",
    slot = 'Astromech',
    charge = 2,
    add_action = { '2B', '2BR' },
    extended_width = true,
    restriction = { size = { small = true } }
}

xwaUpgradeDb['unhingedastromech-legendsandrelics'] = {
    name = "Unhinged Astromech",
    slot = 'Astromech',
    extended_width = true,
}

xwaUpgradeDb['r7t1-legendsandrelics'] = {
    name = "R7-T1",
    slot = 'Astromech',
    limited = 1,
    add_action = { 'TL', 'B' },
    extended_width = true,
    restriction = {
        faction = { ['rebelalliance'] = true, ['resistance'] = true },
        size = { small = true }
    }
}

xwaUpgradeDb['precisiontunedcannons-legendsandrelics'] = {
    name = "Precision-Tuned Cannons",
    slot = 'Cannon',
    extended_width = true,
    arcs = { fixed = { name = 'precision-tuned cannons', range = 3, type = { 'front' } } }
}

xwaUpgradeDb['wingedreversal-legendsandrelics'] = {
    name = "Winged Reversal",
    slot = 'Configuration',
    charge = 2,
    execute_options = function(moves)
        return {
            btl1   = { [1] = 'btl1', [2] = 'wtl1t' },
            btl2   = { [1] = 'btl2', [2] = 'wtl2t' },
            btl3   = { [1] = 'btl3', [2] = 'wtl3t' },
            btr1   = { [1] = 'btr1', [2] = 'wtr1t' },
            btr2   = { [1] = 'btr2', [2] = 'wtr2t' },
            btr3   = { [1] = 'btr3', [2] = 'wtr3t' },
            wtl1   = { [1] = 'wtl1', [2] = 'rtl1t' },
            wtl2   = { [1] = 'wtl2', [2] = 'rtl2t' },
            wtl3   = { [1] = 'wtl3', [2] = 'rtl3t' },
            wtr1   = { [1] = 'wtr1', [2] = 'rtr1t' },
            wtr2   = { [1] = 'wtr2', [2] = 'rtr2t' },
            wtr3   = { [1] = 'wtr3', [2] = 'rtr3t' },
            rtl1   = { [1] = 'rtl1', [2] = 'rtl1t' },
            rtl2   = { [1] = 'rtl2', [2] = 'rtl2t' },
            rtl3   = { [1] = 'rtl3', [2] = 'rtl3t' },
            rtr1   = { [1] = 'rtr1', [2] = 'rtr1t' },
            rtr2   = { [1] = 'rtr2', [2] = 'rtr2t' },
            rtr3   = { [1] = 'rtr3', [2] = 'rtr3t' },
        }
    end,
    extended_width = true,
    restriction = { ship = { ['gauntletfighter'] = true, ['ut60duwing'] = true } }
}

xwaUpgradeDb['fennecshand-legendsandrelics'] = {
    name = "Fennec Shand",
    slot = 'Crew',
    limited = 1,
    charge = 2,
    extended_width = true,
    restriction = { faction = { ['scumandvillainy'] = true } }
}

xwaUpgradeDb['zoriibliss-legendsandrelics'] = {
    name = "Zorii Bliss",
    slot = 'Crew',
    limited = 1,
    charge = 1,
    extended_width = true,
    restriction = { faction = { ['resistance'] = true } }
}

xwaUpgradeDb['ahsokatano-legendsandrelics'] = {
    name = "Ahsoka Tano",
    slot = 'Crew',
    limited = 1,
    force = 1,
    extended_width = true,
    restriction = { faction = { ['rebelalliance'] = true } }
}

xwaUpgradeDb['thrawn-legendsandrelics'] = {
    name = "Thrawn",
    slot = 'Crew',
    limited = 1,
    charge = 2,
    extended_width = true,
    restriction = { faction = { ['galacticempire'] = true } }
}

xwaUpgradeDb['roilinganger-legendsandrelics'] = {
    name = "Roiling Anger",
    slot = 'Force Power',
    extended_width = true,
    restriction = { keywords = { 'Dark Side' } }
}

xwaUpgradeDb['wedgeantilles-legendsandrelics'] = {
    name = "Wedge Antilles",
    slot = 'Gunner',
    limited = 1,
    extended_width = true,
    restriction = { faction = { ['resistance'] = true } }
}

xwaUpgradeDb['retrofittedautothrusters-legendsandrelics'] = {
    name = "Retrofitted Autothrusters",
    slot = 'Modification',
    charge = 2,
    add_action = { 'BR' },
    extended_width = true,
    restriction = { size = { small = true } }
}

xwaUpgradeDb['partinggift-legendsandrelics'] = {
    name = "Parting Gift",
    slot = 'Talent',
    extended_width = true,
}

xwaUpgradeDb['automatedloaders-legendsandrelics'] = {
    name = "Automated Loaders",
    slot = 'Modification',
    charge = 1,
    extended_width = true,
}

xwaUpgradeDb['targetingmatrix-legendsandrelics'] = {
    name = "Targeting Matrix",
    slot = 'Modification',
    extended_width = true,
}

xwaUpgradeDb['blindspottargeter-legendsandrelics'] = {
    name = "Blindspot Targeter",
    slot = 'Sensor',
    extended_width = true,
}

xwaUpgradeDb['graviticwell-legendsandrelics'] = {
    name = "Gravitic Well",
    slot = 'Configuration',
    restriction = { ship = { ['nantexclassstarfighter'] = true } },
    extended_width = true,
}

xwaUpgradeDb['targetingrelay-legendsandrelics'] = {
    name = "Targeting Relay",
    slot = 'Tech',
    charge = 2,
    extended_width = true,
}

xwaUpgradeDb['tsj1atargetingcomputer-legendsandrelics'] = {
    name = "T-SJ1A Targeting Computer",
    slot = 'Tech',
    charge = 1,
    restriction = { faction = { ['firstorder'] = true } },
    extended_width = true,
}

xwaUpgradeDb['burstlaserturret-legendsandrelics'] = {
    name = "Burst Laser Turret",
    slot = 'Turret',
    charge = 2,
    arcs = { turret = { name = 'burst laser turret', range = 2, type = { 'singleturret' } } },
    extended_width = true,
}

xwaUpgradeDb['seekermissiles-legendsandrelics'] = {
    name = "Seeker Missiles",
    slot = 'Missile',
    charge = 4,
    extended_width = true,
}

-- Special Operatives Reinforcements Pack
local specialOps = 'https://raw.githubusercontent.com/JohnnyCheese/TTS_X-Wing2.0/master/assets/special-operatives/upgrades/'

xwaUpgradeDb['heavytwinlaserturret-specialoperatives'] = {
    name = 'Heavy Twin Laser Turret',
    slot = 'Modification',
    limited = 1,
    restriction = { ship = { btls8kwing = true } },
    extended_width = true,
    card = specialOps .. 'heavytwinlaserturret.jpg',
}

xwaUpgradeDb['gonky-specialoperatives'] = {
    name = 'Gonky',
    slot = 'Crew',
    limited = 1,
    charge = 2,
    extended_width = true,
    restriction = { squad_keyword = 'Bad Batch' },
    card = specialOps .. 'gonky.jpg',
}

xwaUpgradeDb['maneuverassistmgk300'] = {
    name = 'Maneuver-Assist MGK-300',
    slot = 'Configuration',
    restriction = { ship = { tierbheavy = true, firstordertierbheavy = true } },
    extended_width = true,
    add_action = { 'C' },
    maneuver_replacements = { wbl3 = 'bbl3', ws3 = 'bs3', wbr3 = 'bbr3' },
    card = specialOps .. 'maneuverassistmgk300.jpg',
}

xwaUpgradeDb['targetassistmgk300'] = {
    name = 'Target-Assist MGK-300',
    slot = 'Configuration',
    restriction = { ship = { tierbheavy = true, firstordertierbheavy = true } },
    extended_width = true,
    add_action = { 'C' },
    card = specialOps .. 'targetassistmgk300.jpg',
}

xwaUpgradeDb['lapizcutter-specialoperatives'] = {
    name = 'Lapiz Cutter',
    slot = 'Title',
    limited = 1,
    restriction = { faction = { separatistalliance = true }, ship = { sheathipedeiclassshuttle = true } },
    extended_width = true,
    add_slots = { 'Crew' },
    remove_slots = { 'Relay' },
    check_slots = true,
    card = specialOps .. 'lapizcutter.jpg',
}

xwaUpgradeDb['sarnath-specialoperatives'] = {
    name = 'Sarnath',
    slot = 'Relay',
    limited = 1,
    charge = 3,
    restriction = { faction = { separatistalliance = true } },
    extended_width = true,
    card = specialOps .. 'sarnath.jpg',
}

xwaUpgradeDb['pogglethelesser-specialoperatives'] = {
    name = 'Poggle the Lesser',
    slot = 'Crew',
    limited = 1,
    restriction = { faction = { separatistalliance = true } },
    extended_width = true,
    remove_slots = { 'Crew' },
    check_slots = true,
    card = specialOps .. 'pogglethelesser.jpg',
}

xwaUpgradeDb['admiraltrench-specialoperatives'] = {
    name = 'Admiral Trench',
    slot = 'Crew',
    limited = 1,
    charge = 2,
    restriction = { faction = { separatistalliance = true } },
    extended_width = true,
    remove_slots = { 'Crew' },
    check_slots = true,
    card = specialOps .. 'admiraltrench.jpg',
}

xwaUpgradeDb['wattambor-specialoperatives'] = {
    name = 'Wat Tambor',
    slot = 'Crew',
    limited = 1,
    charge = 2,
    restriction = { faction = { separatistalliance = true } },
    extended_width = true,
    card = specialOps .. 'wattambor.jpg',
}

xwaUpgradeDb['runehaako-specialoperatives'] = {
    name = 'Rune Haako',
    slot = 'Crew',
    limited = 1,
    restriction = { faction = { separatistalliance = true } },
    extended_width = true,
    card = specialOps .. 'runehaako.jpg',
}

xwaUpgradeDb['nutegunray-specialoperatives'] = {
    name = 'Nute Gunray',
    slot = 'Crew',
    limited = 1,
    restriction = { faction = { separatistalliance = true } },
    extended_width = true,
    card = specialOps .. 'nutegunray.jpg',
}

xwaUpgradeDb['echo-specialoperatives'] = {
    name = 'Echo',
    slot = 'Crew',
    limited = 1,
    charge = 2,
    extended_width = true,
    restriction = { squad_keyword = 'Bad Batch', exempt_faction = 'galacticrepublic' },
    card = specialOps .. 'echo.jpg',
}

xwaUpgradeDb['hunter-specialoperatives'] = {
    name = 'Hunter',
    slot = 'Crew',
    limited = 1,
    extended_width = true,
    restriction = { squad_keyword = 'Bad Batch', exempt_faction = 'galacticrepublic' },
    card = specialOps .. 'hunter.jpg',
}

xwaUpgradeDb['tech-specialoperatives'] = {
    name = 'Tech',
    slot = 'Crew',
    limited = 1,
    extended_width = true,
    restriction = { squad_keyword = 'Bad Batch', exempt_faction = 'galacticrepublic' },
    card = specialOps .. 'tech.jpg',
}

xwaUpgradeDb['omega-specialoperatives'] = {
    name = 'Omega',
    slot = 'Crew',
    limited = 1,
    charge = 2,
    extended_width = true,
    restriction = { squad_keyword = 'Bad Batch' },
    card = specialOps .. 'omega.jpg',
}

xwaUpgradeDb['wrecker-specialoperatives'] = {
    name = 'Wrecker',
    slot = 'Gunner',
    limited = 1,
    extended_width = true,
    restriction = { squad_keyword = 'Bad Batch', exempt_faction = 'galacticrepublic' },
    card = specialOps .. 'wrecker.jpg',
}

xwaUpgradeDb['crosshair-specialoperatives'] = {
    name = 'Crosshair',
    slot = 'Gunner',
    limited = 1,
    charge = 2,
    restriction = { faction = { galacticrepublic = true, galacticempire = true } },
    extended_width = true,
    card = specialOps .. 'crosshair.jpg',
}

xwaUpgradeDb['themarauder-specialoperatives'] = {
    name = 'The Marauder',
    slot = 'Title',
    limited = 1,
    restriction = { ship = { omicronclassattackshuttle = true } },
    extended_width = true,
    card = specialOps .. 'themarauder.jpg',
}

xwaUpgradeDb['defenseassistmgk300-specialoperatives'] = {
    name = 'Defense-Assist MGK-300',
    slot = 'Configuration',
    add_action = { 'C' },
    restriction = { ship = { tierbheavy = true, firstordertierbheavy = true } },
    extended_width = true,
    card = specialOps .. 'defenseassistmgk300.jpg',
}

xwaUpgradeDb['powerdivertedturretspowerdivertedordnance-specialoperatives'] = {
    name = 'Power Diverted: Turrets / Power Diverted: Ordnance',
    slot = 'Configuration',
    dual = true,
    card_back = specialOps .. 'powerdiverted-sideb.jpg',
    restriction = { ship = { btls8kwing = true } },
    extended_width = true,
    card = specialOps .. 'powerdiverted.jpg',
}

return xwaUpgradeDb
