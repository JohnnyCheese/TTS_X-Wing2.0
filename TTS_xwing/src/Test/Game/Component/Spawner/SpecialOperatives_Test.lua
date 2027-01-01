-- Run from TTS_xwing/src with Lua 5.3. Stub only the TTS host and external libraries.
local function noop() end
local host = setmetatable({}, { __index = _G })
host._G = host
host.self = { clearButtons = noop, createButton = noop }
host.Player = { Red = { steam_name = 'Test' } }
host.Color, host.vector, host.Vector = noop, noop, noop
host.printToAll, host.print = error, noop
host.table = setmetatable({}, {__index = table})
function host.table.find(items, value)
    for i, item in ipairs(items) do if item == value then return i end end
end
function host.table.deepcopy(item)
    if type(item) ~= 'table' then return item end
    local copy = {}
    for k, v in pairs(item) do copy[k] = host.table.deepcopy(v) end
    return copy
end
function host.table.join_sparse(a, b)
    local out = {}
    for k,v in pairs(a) do out[k]=v end
    for k,v in pairs(b) do out[k]=v end
    return out
end
function host.require(name)
    if not name:match('^Game%.Component%.Spawner%.') or name:match('Legacy') then return {} end
    return assert(loadfile(name:gsub('%.','/')..'.lua','t',host))()
end
host.require('Game.Component.Spawner.DataPad')
local _ENV = host
loadPoints, spawnOptions = noop, noop
for _, selectRules in ipairs({amgPoints, x2poPoints}) do
    xwaPoints()
    for id in pairs(xwaShipDB) do assert(masterShipDB[id]) end
    selectRules()
    for id in pairs(xwaShipDB) do assert(not masterShipDB[id]) end
    assert(not masterUpgradesDB['powerdiverted-specialoperatives'])
end
xwaPoints()
spawnNow = function(list) result = list end
initiate = noop
-- Minimal slot fixtures keep these tests offline and independent of points revisions.
local function fixture(id, slots)
    VERSION_DATA.pilots[id .. '-specialoperatives'] = { slots = slots, cost = 10, loadout = 20 }
end
fixture('runehaako', {'Crew','Tactical Relay','Title'})
fixture('nutegunray', {'Crew','Tactical Relay','Title'})
fixture('generalgrievous', {'Crew','Tactical Relay'})
fixture('kalani', {'Crew','Crew'})
for _,id in ipairs({'hunter','omega','hodo','jojo'}) do fixture(id, {'Crew','Crew'}) end
for id in pairs(masterUpgradesDB) do
    VERSION_DATA.upgrades[id] = {cost=1}
end
for _,id in ipairs({'sarnath-specialoperatives','kraken'}) do
    VERSION_DATA.upgrades[id].restrictions = {{solitary=true}}
end
VERSION_DATA.pilots.hansolo = {slots={'Crew','Crew'}, cost=14, loadout=20}
local suffix = '-specialoperatives'
local function spawn(id, upgrades)
    local pilot = masterPilotDB[id]
    result = nil
    xwsSpawn({faction=pilot.faction,version='50P-2.2',pilots={{id=id,upgrades={test=upgrades or {}}}}},'Red')
    local p = result.Pilots[1]
    assert(p.id==id and p.card and p.cardB and p.Data.textures[p.Data.texture])
    return p.Data
end
local n=0
for id,entry in pairs(xwaPilotDB) do
    if id:find(suffix,1,true) then
        n=n+1
        local data=spawn(id)
        assert(result.Pilots[1].card:find('/pilots/'..id..'.png',1,true))
        if entry.ship_type=='sheathipedeiclassshuttle' then
            assert(data.mesh:match('/sheathipedeiclassshuttle/sheathipedeiclassshuttle%.obj$'))
            assert(data.textures[data.texture]:match('/sheathipedeiclassshuttle/Textures/standard%.jpg$'))
        end
        if entry.ship_type=='resistanceracer' then
            assert(data.mesh:match('/resistanceracer/'..data.texture..'%.obj$'))
            for key in pairs(data.textures) do assert(key==data.texture) end
            assert(id:find(data.texture..suffix,1,true))
            assert(data.textures[data.texture]:match('/resistanceracer/Textures/'..data.texture..'%.jpg$'))
            assert((table.find(data.actSet,'B')~=nil)==(entry.name~='Bo Keevil'))
        end
    end
end
assert(n==23)
local upgrades=0
for k in pairs(xwaUpgradesDB) do
    if k:find(suffix,1,true) or k=='maneuverassistmgk300' or k=='targetassistmgk300' then
        upgrades=upgrades+1
        spawn('hodo'..suffix,{k})
        assert(result.Upgrades[1][1].cardB and result.Upgrades[1][1].card:find('/upgrades/'..k..'.png',1,true))
    end
end
assert(upgrades==20)
for _,pilot in ipairs({'disruptor'..suffix,'hansolo'..suffix,'lyttandree'}) do
    for _,mod in ipairs({'targetassistmgk300','maneuverassistmgk300','defenseassistmgk300'..suffix}) do
        local d=spawn(pilot,{mod})
        assert(table.concat(d.actSet):gsub('[^C]','')=='C')
        for _,m in ipairs({'bl3','s3','br3'}) do
            assert(table.find(d.moveSet,(mod=='maneuverassistmgk300' and 'b' or 'w')..m))
        end
        assert(table.find(d.moveSet,'rtl3t') and table.find(d.moveSet,'rtr3'))
    end
    assert(table.find(spawn(pilot).moveSet,'ws3'))
end
local bo=spawn('bokeevil'..suffix)
for _,m in ipairs(bo.moveSet) do
    if m:match('^.t[lr]%d$') then assert(bo.executeOptions[m][2]==m..'z')
    else assert(not bo.executeOptions[m]) end
end
local function add(id)
    local p=masterPilotDB[id]
    availableShips={p.ship_type}
    selectModelGeneric(1)
    for i,x in ipairs(availablePilots) do
        if x.id==id then setPilotGeneric(i);selectShipGeneric(#partList.Pilots);return end
    end
    error(id)
end
local function start(id)
    builderStart()
    partList.Faction=masterPilotDB[id].faction
    add(id)
end
local function slot(name)
    for i,s in ipairs(slot_buttons) do if not s.upgrade and s.slot_name==name then return i end end
end
local function option(name,id)
    selectShipGeneric(shipIndex)
    local s=slot(name)
    if not s then return end
    selectSlotGeneric(s)
    for i,x in ipairs(availableUps) do if x.id==id then return i end end
end
local function equip(name,id)
    local i=option(name,id)
    assert(i,id)
    selectUpGeneric(i)
end
start('runehaako'..suffix)
assert(slot('Relay') and not option('Crew','pogglethelesser'..suffix))
equip('Title','lapizcutter'..suffix)
assert(not slot('Relay'))
equip('Crew','pogglethelesser'..suffix)
assert(not slot('Crew'))
start('kalani'..suffix)
equip('Crew','admiraltrench'..suffix)
assert(not slot('Crew'))
start('runehaako'..suffix)
equip('Relay','sarnath'..suffix)
assert(not option('Title','lapizcutter'..suffix))
add('nutegunray'..suffix)
assert(not option('Relay','kraken'))
selectShipGeneric(1);removeShip();add('runehaako'..suffix)
assert(option('Relay','sarnath'..suffix))
start('hodo'..suffix)
assert(not option('Crew','echo'..suffix))
start('hunter'..suffix)
assert(option('Crew','echo'..suffix) and option('Crew','gonky'..suffix))
start('runehaako'..suffix)
equip('Title','lapizcutter'..suffix)
equip('Crew','pogglethelesser'..suffix)
for i,s in ipairs(slot_buttons) do
 if s.slot_name=='Title' then selectSlotGeneric(i);selectUpNone();break end
end
local ok,msg=pcall(builderSpawn)
assert(not ok and msg:find('Crew'),tostring(msg))
start('hodo'..suffix)
add('jojo'..suffix)
assert(not option('Crew','gonky'..suffix))
start('omega'..suffix)
assert(option('Crew','echo'..suffix))
start('hunter'..suffix)
equip('Crew','gonky'..suffix)
builderSpawn()
assert(result.Pilots[1].name=='Hunter')
start('generalgrievous'..suffix)
equip('Relay','kraken')
add('runehaako'..suffix)
assert(not option('Relay','sarnath'..suffix))
start('hodo'..suffix)
assert(not option('Crew','omega'..suffix))
start('hansolo')
add('omega'..suffix)
selectShipGeneric(1)
assert(option('Crew','gonky'..suffix))
equip('Crew','gonky'..suffix)
shipIndex=2
removeShip()
local eligible,why=pcall(builderSpawn)
assert(not eligible and why:find('qualifying pilot'),tostring(why))
spawn('jojo'..suffix,{'powerdiverted'..suffix})
assert(result.Upgrades[1][1].cardB:find('powerdiverted%-specialoperatives%-sideb%.png$'))

self.clearInputs, pChecker = function() end, function() end
for _,name in ipairs({'Power Diverted', 'Power Diverted: Turrets', 'Power Diverted: Ordnance',
    'Power Diverted: Turrets / Power Diverted: Ordnance', 'power diverted: turrets/power diverted: ordnance'}) do
    lista = 'Jojo + '..name..' / Hodo'
    finalList = {Faction='rebelalliance', Pilots={}, Upgrades={}, Aux={}, AuxU={}}
    parseList()
    assert(finalList.Pilots[1]=='jojo'..suffix and finalList.Pilots[2]=='hodo'..suffix)
    assert(finalList.Upgrades[1][1]=='powerdiverted'..suffix)
end
