local ships = require("Game.Component.Spawner.ShipDb")
local xwaShipDB = {}
local assets = 'https://raw.githubusercontent.com/JohnnyCheese/TTS_X-Wing2.0/master/assets/ships-v2/'

local sheathAssets = assets .. 'small/sheathipedeiclassshuttle/'
xwaShipDB['sheathipedeiclassshuttle'] = {
    name = 'Sheathipede I-class Shuttle',
    hull = 4, shield = 1, agility = 2, size = 'small',
    factions = { separatistalliance = true },
    icon_url = sheathAssets .. 'Icon.png',
    mesh = sheathAssets .. 'sheathipedeiclassshuttle.obj',
    textures = {
        silver = sheathAssets .. 'Textures/silver.jpg',
        sand = sheathAssets .. 'Textures/sand.jpg',
        standard = sheathAssets .. 'Textures/standard.jpg',
    },
    arcs = ships.sheathipedeclassshuttle.arcs, move_set = ships.sheathipedeclassshuttle.move_set
}

local omicronAssets = assets .. 'large/omicronclassattackshuttle/'
xwaShipDB['omicronclassattackshuttle'] = {
    name = 'Omicron-class Attack Shuttle',
    hull = 6, shield = 4, agility = 1, size = 'large',
    factions = { galacticrepublic = true, scumandvillainy = true },
    icon_url = omicronAssets .. 'Icon.png',
    mesh = omicronAssets .. 'omicronclassattackshuttle.obj',
    textures = {
        standard = omicronAssets .. 'Textures/standard.jpg',
        white = omicronAssets .. 'Textures/white.jpg',
        teal = omicronAssets .. 'Textures/teal.jpg',
    },
    arcs = { fixed = { range = 3, type = { 'frontback' } } },
    move_set = { 'bbl1', 'bs1', 'bbr1', 'wtl2', 'wbl2', 'bs2', 'wbr2', 'wtr2',
        'rtl3', 'rbl3', 'ws3', 'rbr3', 'rtr3', 'rs4', 'rk4' }
}

local heavyAssets = assets .. 'medium/firstordertierbheavy/'
xwaShipDB['firstordertierbheavy'] = {
    name = 'First Order TIE/rb Heavy',
    hull = 6, shield = 2, agility = 1, size = 'medium',
    factions = { firstorder = true },
    icon_url = heavyAssets .. 'Icon.png',
    mesh = heavyAssets .. 'firstordertierbheavy.obj',
    textures = {
        firstorder = heavyAssets .. 'Textures/firstorder.jpg',
    },
    arcs = ships.tierbheavy.arcs, move_set = ships.tierbheavy.move_set, cannon_follow_turret = 'main',
    keywords = { 'TIE' }
}

local racerAssets = assets .. 'small/resistanceracer/'
xwaShipDB['resistanceracer'] = {
    name = 'Resistance Racer',
    hull = 6, shield = 0, agility = 2, size = 'small',
    factions = { resistance = true },
    icon_url = racerAssets .. 'Icon.png',
    mesh = racerAssets .. 'doza.obj',
    meshes = {
        halloran = racerAssets .. 'halloran.obj',
        keevil = racerAssets .. 'keevil.obj',
        doza = racerAssets .. 'doza.obj',
        fenris = racerAssets .. 'fenris.obj',
        fazon = racerAssets .. 'fazon.obj',
    },
    textures = {
        halloran = racerAssets .. 'Textures/halloran.jpg',
        keevil = racerAssets .. 'Textures/keevil.jpg',
        doza = racerAssets .. 'Textures/doza.jpg',
        fenris = racerAssets .. 'Textures/fenris.jpg',
        fazon = racerAssets .. 'Textures/fazon.jpg',
    },
    arcs = ships.fireball.arcs, move_set = ships.fireball.move_set
}

return xwaShipDB
