# WaveCore — DYNAWAVE test executor

A Lua-driven control panel for **authorized private DYNAWAVE test sessions**.

## Included starter controls

- Fly: request temporary flight in a private test session.
- Noclip: request collision bypass in a private test session.
- Spectate camera: detach the local camera and control its position and rotation.
- Camera speed: adjust free-camera movement speed.
- Every privileged movement request must be validated by the game server. Never trust a client-side Lua script to grant itself permissions.

## Lua API

The starter script in `scripts/test_controls.lua` expects a game-provided `DynaTest` bridge. This bridge is an integration contract, not an exploit or Roblox injection API. The DYNAWAVE client must implement it and the server must authorize each request.

## Security model

1. The user authenticates with the DYNAWAVE test server.
2. The server issues a short-lived test-session capability to approved testers.
3. The game validates Fly/Noclip permissions on the server.
4. Spectator camera movement is local-only and cannot affect other players.
5. All privileged toggles are logged by the server.

This repository does not inject into Roblox or bypass third-party game protections.
