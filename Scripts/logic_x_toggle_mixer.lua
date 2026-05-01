-- Logic X: toggle the bottom docker visibility.
-- Mixer remains "visible" internally; docker visibility controls display.
-- Pressing X repeatedly cleanly hides/shows the docker (and the mixer with it).

local CMD_TOGGLE_DOCKER = 40279  -- View: Show docker (toggle)
local CMD_TOGGLE_MIXER  = 40078  -- View: Toggle mixer visible

-- Ensure mixer flag is "visible" so it appears when docker is shown
if reaper.GetToggleCommandState(CMD_TOGGLE_MIXER) == 0 then
  reaper.Main_OnCommand(CMD_TOGGLE_MIXER, 0)
end

-- Toggle the docker
reaper.Main_OnCommand(CMD_TOGGLE_DOCKER, 0)
