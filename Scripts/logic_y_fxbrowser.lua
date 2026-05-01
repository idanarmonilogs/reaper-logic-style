-- Logic Y: toggle FX Browser. On open, dock to LEFT once.
local CMD_FXBROWSER = 40271
local CMD_DOCK_LEFT = 41599

local was_visible = reaper.GetToggleCommandState(CMD_FXBROWSER) == 1
reaper.Main_OnCommand(CMD_FXBROWSER, 0)
if not was_visible then
  reaper.Main_OnCommand(CMD_DOCK_LEFT, 0)
end
