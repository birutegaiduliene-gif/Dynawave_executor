-- Example for the DYNAWAVE private test executor.
local Controls = require("scripts.test_controls")

local ok, err = Controls.fly(true)
if not ok then print("Fly:", err) end

ok, err = Controls.noclip(true)
if not ok then print("Noclip:", err) end

ok, err = Controls.spectate(true)
if not ok then print("Spectate:", err) end

-- Free camera movement is controlled with the game's configured
-- movement/look input while Spectate is enabled.
Controls.setCameraSpeed(30)

-- To restore normal movement and camera:
-- Controls.disableAll()
