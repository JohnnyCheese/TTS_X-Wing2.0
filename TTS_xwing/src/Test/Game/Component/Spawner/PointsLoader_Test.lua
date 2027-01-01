-- Run from TTS_xwing/src with Lua 5.3. Simulate TTS callbacks out of order.
local pending = {}
local host = setmetatable({
    JSON = { decode = function(value) return value end },
    WebRequest = { get = function(url, cb) pending[url:match('[^/]+$')] = cb end }
}, { __index = _G })
local download = assert(loadfile('Game/Component/Spawner/PointsLoader.lua', 't', host))()
local function check(mode)
    pending = {}
    local result, errors, active = nil, 0, true
    download('XWA', function() return active end,
        function(files) assert(not result); result = files end,
        function() errors = errors + 1 end)
    local function reply(key, data)
        pending[key]({is_done = true, text = data})
    end
    if mode == 'denied' then
        pending['points-version.json']({is_error = true})
        assert(errors == 1 and not result)
        return
    end
    reply('points-version.json', {XWA = {location = 'versions'}})
    reply('versions', {current_revision = 'revision'})
    local files = {}
    for _, key in ipairs({'rebelalliance','galacticempire','scumandvillainy','resistance',
        'firstorder','galacticrepublic','separatistalliance','upgrades'}) do files[key] = key end
    reply('revision', {files = files})
    for key in pairs(files) do
        if key ~= 'upgrades' then reply(key, {pilot = true}) end
    end
    assert(not result)
    active = mode ~= 'switched'
    reply('upgrades', mode == 'empty' and {} or {upgrade = true})
    if mode == 'success' then
        assert(result.upgrades.upgrade and result.resistance.pilot and errors == 0)
    else
        assert(not result and errors == (active and 1 or 0))
    end
end
for _,mode in ipairs({'success','denied','empty','switched'}) do check(mode) end
