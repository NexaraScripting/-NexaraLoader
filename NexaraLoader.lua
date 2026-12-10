-- NexaraLoader: keyless router for supported games.
-- Only routes with an existing non-Luarmor loader are included.

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local vdUrl = "https://api.polsec.net/loader/cc3efb83d15d1736/8957e6933445bb2f"
local tdxUrl = "https://api.polsec.net/loader/cc3efb83d15d1736/54ab7623e7d2ab8f"

local routes = {
    [6739698191] = { "Violence District", vdUrl },
    [93978595733734] = { "Violence District", vdUrl },
    [9245727061] = { "Violence District", vdUrl },

    [3541611379] = { "TowerDefenseX", tdxUrl },
    [9503261072] = { "TowerDefenseX", tdxUrl },
    [11739766412] = { "TowerDefenseX", tdxUrl },
}

local route = routes[game.PlaceId] or routes[game.GameId]
if not route then
    return
end

local genv = (typeof(getgenv) == "function" and getgenv()) or _G
genv.NexaraLoaderState = genv.NexaraLoaderState or { loaded = {} }
if genv.NexaraLoaderState.loaded[route[1]] then
    return
end
genv.NexaraLoaderState.loaded[route[1]] = true

local ok, src = pcall(game.HttpGet, game, route[2], true)
if ok and type(src) == "string" and src ~= "" and not src:match("^%s*<") then
    local fn = loadstring(src)
    if fn and pcall(fn) then
        return
    end
end

genv.NexaraLoaderState.loaded[route[1]] = nil
