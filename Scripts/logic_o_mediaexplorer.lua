-- Logic O: toggle Media Explorer. On open, dock to RIGHT once.
local CMD_EXPLORER   = 50124
local CMD_DOCK_RIGHT = 41601

local was_visible = reaper.GetToggleCommandState(CMD_EXPLORER) == 1
reaper.Main_OnCommand(CMD_EXPLORER, 0)
if not was_visible then
  reaper.Main_OnCommand(CMD_DOCK_RIGHT, 0)
end
