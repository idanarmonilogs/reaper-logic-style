-- Logic Z: toggle between zoom-to-selection and zoom-out-full.
-- First press: zoom to time selection (or to selected items if no time sel).
-- Second press: zoom out to full project.

local _, mode = reaper.GetProjExtState(0, "logic_keymap", "z_state")

local startSel, endSel = reaper.GetSet_LoopTimeRange(false, false, 0, 0, false)
local has_time_sel = endSel > startSel

if mode == "in" then
  reaper.Main_OnCommand(40295, 0)  -- View: Zoom out project
  reaper.SetProjExtState(0, "logic_keymap", "z_state", "out")
else
  if has_time_sel then
    reaper.Main_OnCommand(40031, 0)  -- View: Zoom time selection
  else
    -- No time selection: zoom to selected items
    reaper.Main_OnCommand(41622, 0)  -- View: Zoom to selected items
  end
  reaper.SetProjExtState(0, "logic_keymap", "z_state", "in")
end
