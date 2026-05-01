-- REAPER startup script: applies Logic-like runtime settings.

-- Activate reapy distant API by invoking the Python ReaScript registered in reaper-kb.ini
local reapy_cmd = reaper.NamedCommandLookup("_RS52c36278e1a579d373cc7903d25e6008dc347a56")
if reapy_cmd ~= 0 then
  reaper.Main_OnCommand(reapy_cmd, 0)
end

-- Set ruler time unit to Measures.Beats only (Logic style)
if reaper.GetToggleCommandState(40367) == 0 then
  reaper.Main_OnCommand(40367, 0)
end

-- Set transport time unit to Measures.Beats
if reaper.GetToggleCommandState(40411) == 0 then
  reaper.Main_OnCommand(40411, 0)
end

-- Set record mode to normal (Logic default; cycle adds takes)
reaper.Main_OnCommand(40252, 0)

-- Ensure snap is on
if reaper.GetToggleCommandState(1157) == 0 then
  reaper.Main_OnCommand(1157, 0)
end

-- Continuous scrolling during playback (Logic-like smooth scroll)
if reaper.GetToggleCommandState(41817) == 0 then
  reaper.Main_OnCommand(41817, 0)
end

-- Loop recording adds takes (Logic Cycle)
if reaper.GetToggleCommandState(40114) == 0 then
  reaper.Main_OnCommand(40114, 0)
end
