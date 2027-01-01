-- ytg_favorites.lua
-- Alt+f        : aktuelle Datei zu den Favoriten hinzufügen (keine Duplikate)
-- alt+shift+f       : Favoritenliste als Auswahlmenue zeigen
-- ctrl+alt+f  : aktuelle Datei aus den Favoriten entfernen

local input = require "mp.input"

local function fav_path()
    return mp.command_native({ "expand-path", "~~home/favorites.m3u" })
end

local function read_lines(path)
    local lines, seen = {}, {}
    local f = io.open(path, "r")
    if not f then return lines, seen end
    for line in f:lines() do
        line = line:gsub("\r$", "")
        if line ~= "" and not seen[line] then
            seen[line] = true
            lines[#lines + 1] = line
        end
    end
    f:close()
    return lines, seen
end

local function basename(p)
    return p:match("([^/\\]+)$") or p
end

local function write_list(path, lines)
    local f, err = io.open(path, "w")
    if not f then
        mp.osd_message(err)
        return false
    end
    local ok = f:write(table.concat(lines, "\n"), "\n")
    local closed = f:close()
    return ok and closed
end

local function add_favorite()
    local p = mp.get_property("stream-open-filename") or mp.get_property("path")
    if not p then return end

    if p:find("[\r\n]") then
        mp.osd_message("Favorit: Oh oh, Pfad enthält Zeilenumbruch, abgelehnt, Stinker.")
        return
    end

    local path = mp.command_native({ "normalize-path", p })
    local list = fav_path()
    if not path or not list then return end

    local _, seen = read_lines(list)
    if seen[path] then
        mp.osd_message("Diese File ist schon in deinen Favoriten, Stinker.")
        return
    end

    local f, err = io.open(list, "a")
    if not f then
        mp.osd_message(err)
        return
    end
    local ok = f:write(path, "\n")
    local closed = f:close()
    mp.osd_message(ok and closed and "Zu Favoriten hinzugefügt, Stinker." or "Oh oh, Schreiben fehlgeschlagen, Stinker.")
end

local function show_favorites()
    local list = fav_path()
    local lines = read_lines(list)
    if #lines == 0 then
        mp.osd_message("Keine Favoriten vorhanden, Stinker.\nFüge eine Datei zu den Favoriten hinzu mit ALT+F.")
        return
    end

    local items = {}
    for i, p in ipairs(lines) do
        items[i] = basename(p)
    end

    input.select({
        prompt = "Your Favorites (" .. #lines .. "):",
        items = items,
        default_item = 1,
        submit = function(index)
            mp.commandv("loadfile", lines[index], "replace")
        end,
    })
end

local function remove_favorite()
    local p = mp.get_property("stream-open-filename") or mp.get_property("path")
    if not p then return end

    local path = mp.command_native({ "normalize-path", p })
    local list = fav_path()
    if not path or not list then return end

    local lines, seen = read_lines(list)
    if not seen[path] then
        mp.osd_message("Diese File ist nicht in deinen Favoriten, Stinker.")
        return
    end

    local kept = {}
    for _, l in ipairs(lines) do
        if l ~= path then kept[#kept + 1] = l end
    end

    if write_list(list, kept) then
        mp.osd_message("Aus Favoriten entfernt, Stinker (" .. #kept .. " Favoriten übrig).")
    end
end

mp.add_key_binding("Alt+f", "save-favorite", add_favorite)
mp.add_key_binding("alt+shift+f", "show-favorites", show_favorites)
mp.add_key_binding("ctrl+alt+f", "remove-favorite", remove_favorite)
