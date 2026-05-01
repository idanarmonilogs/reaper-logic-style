-- Logic H: toggle hide.
-- If any track is hidden, show all. Otherwise, hide the selected tracks.

local has_hidden = false
local tcount = reaper.CountTracks(0)
for i = 0, tcount - 1 do
  local tr = reaper.GetTrack(0, i)
  if tr and reaper.GetMediaTrackInfo_Value(tr, "B_SHOWINTCP") == 0 then
    has_hidden = true
    break
  end
end

if has_hidden then
  reaper.Main_OnCommand(41594, 0)  -- Track: Make all tracks visible in TCP and mixer
else
  reaper.Main_OnCommand(41593, 0)  -- Track: Hide tracks in TCP and mixer
end
