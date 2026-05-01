# REAPER → Logic Pro Style

קונפיגורציה של REAPER להתנהגות ומראה דומים ל-Logic Pro.

## תוכן

- `reaper-kb.ini` — קייפמאפ עם כל קיצורי Logic (M, S, A, Z, X, Y, O, H, F, K, Q, E, V, N, C + Cmd-shortcuts + F1-F8 לscreensets + automation modes)
- `Scripts/__startup.lua` — מפעיל אוטומטית בעת פתיחת REAPER: ruler=Measures.Beats, transport=Bars.Beats, snap on, continuous-scroll on, loop-takes on
- `Scripts/logic_y_fxbrowser.lua` — Y פותח/סוגר FX Browser (Logic Library)
- `Scripts/logic_o_mediaexplorer.lua` — O פותח/סוגר Media Explorer (Logic Loops)
- `Scripts/logic_h_toggle_hide.lua` — H toggle בין הסתרת הנבחרים והחזרת כולם
- `Scripts/logic_z_zoom_toggle.lua` — Z toggle בין zoom-to-selection ו-zoom-out
- `Scripts/logic_x_toggle_mixer.lua` — לא פעיל (X מחובר ישירות ל-40078)
- `Scripts/logic_drum_track.lua` — Cmd+Opt+D יוצר track חדש עם ReaSamplOmatic5000

## התקנה

1. סגור את REAPER
2. גבה את הקבצים הקיימים שלך:
   ```bash
   cp ~/Library/Application\ Support/REAPER/reaper-kb.ini ~/reaper-kb.ini.bak
   ```
3. העתק:
   ```bash
   cp reaper-kb.ini ~/Library/Application\ Support/REAPER/
   cp Scripts/* ~/Library/Application\ Support/REAPER/Scripts/
   ```
4. פתח את REAPER מחדש

## מה לא נכלל

- `reaper.ini` (יותר מדי הגדרות אישיות — audio devices, license, וכו')
- ה-theme `iLogic V3 Big WC` (הורדה נפרדת מ-stash.reaper.fm)

## קיצורי Logic מרכזיים

| מקש | פעולה |
|---|---|
| Space | Play/Stop |
| R | Record |
| C | Cycle |
| M / S | Mute/Solo selected |
| A | Show all envelopes |
| Z | Zoom to selection (toggle) |
| X | Toggle Mixer |
| Y | FX Browser left |
| O | Media Explorer right |
| H | Hide/Show tracks |
| F | Fullscreen |
| K | Virtual MIDI Keyboard |
| Q | Quantize |
| E | MIDI Editor |
| Cmd+T | Insert track |
| Cmd+R | Repeat (Duplicate) |
| Cmd+J | Glue |
| Cmd+. | Stop |
| Cmd+Return / Home | Go to start |
| Cmd+G | Group items |
| Cmd+U | Set Locators |
| Cmd+B / Cmd+E | Render |
| Cmd+0 | Inspector (FX chain) |
| Cmd+1-3 | Mixer |
| Cmd+, | Preferences |
| Cmd+/ | Project Settings |
| Cmd+' | Insert marker |
| Cmd+Shift+T | Take Folders (Track Lanes) |
| Cmd+Opt+D | Insert Drum Track |
| Cmd+Opt+R/W | Automation Read/Write |
| F1-F8 | Load Screenset 1-8 |
| Cmd+F1-F8 | Save Screenset 1-8 |
