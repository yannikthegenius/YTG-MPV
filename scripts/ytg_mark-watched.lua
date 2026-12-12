local o = {
    min_percent = 95,
    name_only = true,
    file = ""
}
require "mp.options".read_options(o)

local db_path = o.file ~= "" and o.file
    or (mp.command_native({"expand-path", "~~/"}) .. "watched.txt")

local watched = {}
local f = io.open(db_path, "r")
if f then
    for line in f:lines() do watched[line] = true end
    f:close()
end

local function save()
    local out = io.open(db_path, "w")
    for k in pairs(watched) do out:write(k .. "\n") end
    out:close()
end

local current_key = nil

local function compute_key()
    if o.name_only then
        return mp.get_property("filename")
    end
    return mp.get_property("path")
end

local function mark(quiet)
    if current_key and not watched[current_key] then
        watched[current_key] = true
        save()
        if not quiet then
            mp.osd_message("✓ Als gesehen markiert.", 4)
        end
    end
end

local function auto_status()
    if current_key and watched[current_key] then
        mp.osd_message("✓ Hallo, Stinker. Du hast dieses Video bereits gesehen.", 7)
    end
end

local function query_status()
    if not current_key then return end
    if watched[current_key] then
        mp.osd_message("✓ Status: Video bereits gesehen.", 4)
    else
        mp.osd_message("○ Status: Video noch nicht gesehen.", 4)
    end
end

mp.register_event("file-loaded", function()
    current_key = compute_key()
    auto_status()
end)

mp.register_event("end-file", function(e)
    if e.reason == "eof" then mark(false) end
    current_key = nil
end)

-- 95%-Fallback: still markieren, kein OSD
mp.observe_property("percent-pos", "number", function(_, pos)
    if pos and pos >= o.min_percent then
        mark(true)
    end
end)

mp.add_key_binding("y", "show-watched-status", query_status)
