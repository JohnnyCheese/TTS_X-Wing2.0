-- Stage a complete revision before replacing the active points.
local root = 'https://raw.githubusercontent.com/eirikmun/xwing-points/main/'
local required = { 'rebelalliance', 'galacticempire', 'scumandvillainy', 'resistance',
    'firstorder', 'galacticrepublic', 'separatistalliance', 'upgrades' }

return function(ruleset, current, loaded, failed)
    local stopped = false
    local function fail()
        if not stopped and current() then failed() end
        stopped = true
    end

    local function fetch(path, callback)
        if type(path) ~= 'string' then return fail() end
        WebRequest.get(root .. path, function(request)
            if stopped or not current() then return end
            if request.is_error or not request.is_done then return fail() end
            local ok, data = pcall(JSON.decode, request.text)
            if not ok or type(data) ~= 'table' or not next(data) then return fail() end
            local success, err = pcall(callback, data)
            if not success then
                print(tostring(err))
                fail()
            end
        end)
    end

    local function download(revision)
        local files = revision.files
        if ruleset == 'XWA' then
            for _, name in ipairs(required) do
                if not files[name] then return fail() end
            end
        end
        local remaining, results = 0, {}
        for _ in pairs(files) do remaining = remaining + 1 end
        if remaining == 0 then return fail() end
        for name, path in pairs(files) do
            fetch(path, function(data)
                results[name] = data
                remaining = remaining - 1
                if remaining == 0 then loaded(results) end
            end)
        end
    end

    fetch('points-version.json', function(versions)
        fetch(versions[ruleset].location, function(revisions)
            fetch(revisions.current_revision, download)
        end)
    end)
end
