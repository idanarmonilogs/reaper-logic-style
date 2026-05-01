-- Logic-style "Insert Drum Track" — adds a new track named "Drums",
-- arms it with ReaSamplOmatic5000 sampler ready for drum samples.

local idx = reaper.CountTracks(0)
reaper.InsertTrackAtIndex(idx, true)
local tr = reaper.GetTrack(0, idx)
if tr == nil then return end

reaper.GetSetMediaTrackInfo_String(tr, "P_NAME", "Drums", true)

-- Add ReaSamplOmatic5000 (REAPER's stock sampler)
local fx = reaper.TrackFX_AddByName(tr, "ReaSamplOmatic5000", false, -1)
if fx >= 0 then
  reaper.TrackFX_Show(tr, fx, 3)  -- show floating window
end

-- Arm for record
reaper.SetMediaTrackInfo_Value(tr, "I_RECARM", 1)
-- MIDI input from any device
reaper.SetMediaTrackInfo_Value(tr, "I_RECINPUT", 4096 + (63 << 5) + 0)
-- Monitor on
reaper.SetMediaTrackInfo_Value(tr, "I_RECMON", 1)

reaper.UpdateArrange()
