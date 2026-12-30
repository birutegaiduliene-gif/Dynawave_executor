-- DYNAWAVE private-test controls
-- Requires the trusted DynaTest bridge implemented by the DYNAWAVE client.
-- Fly/Noclip are server-authorized test permissions. Spectator camera is local-only.

local Controls = {}
local cameraActive = false
local cameraSpeed = 18
local flyEnabled = false
local noclipEnabled = false

local function requireBridge()
    assert(DynaTest, "DynaTest bridge is not available in this session")
    return DynaTest
end

function Controls.fly(enabled)
    local bridge = requireBridge()
    local ok, reason = bridge.requestTestMovement("fly", enabled == true)
    if not ok then return false, reason or "Fly permission denied" end
    flyEnabled = enabled == true
    return true
end

function Controls.noclip(enabled)
    local bridge = requireBridge()
    local ok, reason = bridge.requestTestMovement("noclip", enabled == true)
    if not ok then return false, reason or "Noclip permission denied" end
    noclipEnabled = enabled == true
    return true
end

function Controls.spectate(enabled)
    local bridge = requireBridge()
    enabled = enabled == true
    if enabled == cameraActive then return true end

    if enabled then
        local ok, reason = bridge.camera.startFreeCamera()
        if not ok then return false, reason or "Could not start free camera" end
    else
        bridge.camera.stopFreeCamera()
    end

    cameraActive = enabled
    return true
end

function Controls.setCameraSpeed(speed)
    speed = tonumber(speed)
    if not speed then return false, "Speed must be a number" end
    cameraSpeed = math.max(1, math.min(speed, 100))
    requireBridge().camera.setFreeCameraSpeed(cameraSpeed)
    return true
end

function Controls.status()
    return {
        fly = flyEnabled,
        noclip = noclipEnabled,
        spectate = cameraActive,
        cameraSpeed = cameraSpeed
    }
end

function Controls.disableAll()
    Controls.fly(false)
    Controls.noclip(false)
    Controls.spectate(false)
end

-- Example commands:
-- Controls.fly(true)
-- Controls.noclip(true)
-- Controls.spectate(true)
-- Controls.setCameraSpeed(30)
-- Controls.spectate(false)

return Controls
