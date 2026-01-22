# Questie Overrides

This is a small companion addon for [Questie](https://github.com/Questie/Questie).

It overrides colors and other visual settings that Questie does not expose in the in-game options.

## Purpose
- Change Questie colors manually
- Keep changes separate from the main Questie addon
- Avoid editing Questie core files directly

## How to use

1. Exit WoW completely.
2. Place the `QuestieOverrides` folder in one of the following folders, depending on which WoW version you play:
   - `World of Warcraft\_anniversary_\Interface\AddOns`
   - `World of Warcraft\_classic_\Interface\AddOns`
3. Start the relevant WoW version.
4. At the character select screen, click "AddOns".
5. Enable QuestieOverrides. If needed, check "Load out of date AddOns".
6. Log in, and you should see the popup.
7. To test again, type `/reload`.

## How it works
- Loads after Questie
- Overrides specific Questie database values in Lua
- Survives normal Questie updates unless Questie changes internal variable names

## Files
- `QuestieOverrides` - folder to copy/paste into Wow Addons folder
  - `QuestieColors.toc` - addon metadata
  - `questiecolors.lua` - override logic
- `README.txt` - documentation only

## Notes
- Updating Questie may require adjusting overrides if internal keys change
- Always reload the UI after making changes (`/reload`)

This addon is for personal use.
