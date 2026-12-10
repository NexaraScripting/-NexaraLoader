# NexaraLoader — keyless entrypoint

This version removes the Luarmor key window and local key validation. The loader routes only games that already have a non-Luarmor endpoint in the repository.

## Supported games

- Violence District: Place IDs `6739698191`, `93978595733734`, `9245727061`
- TowerDefenseX: Place IDs `3541611379`, `9503261072`, `11739766412`

AzureLatch is not included in this keyless entrypoint. The repository only contains its Luarmor loader URL, and no alternative keyless loader source is present.

## Run

Use a compatible Roblox executor and run:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/vityadolgih266-cmd/-NexaraLoader/main/NexaraLoader.lua", true))()
```

`NexaraLoader.lua` selects the route from `game.PlaceId` or `game.GameId`, then fetches and executes the matching payload from `api.polsec.net`. The payload is hosted remotely and is not included or reviewed by this repository; its content can change independently.
