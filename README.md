![PoV Levelbound English](https://cdn.hexium.gg/upload/3519/images/55b2edab79c86fe037b2b0dd.png)

# PoV Levelbound English

> **Unofficial sub mod** by Valheim_Senfdeckel. It is not part of Path of Valheiman and is not made, supported or endorsed by treextr or by the authors of the other mods it works with.

Small client fix for **PoV Levelbound** by Dorn: its level display next to the Path of Valheiman panel shows hard-coded Portuguese labels in every game language. This mod replaces them with English ones.

## What it does

- PoV Levelbound writes "Nível: " and "Nível de ofício: " in its level display and has no setting for it.
- A transpiler on `UpdateLevelDisplay` replaces exactly these two texts. PoV Levelbound itself is not changed.
- The new labels default to Path of Valheiman's own English terms ("Level: " and "Craft level: ") and can be changed in the config.
- Does nothing if PoV Levelbound is not loaded; writes a warning if its code looks different.

## Installation

Install with a mod manager (for example Gale), or put the DLL into `BepInEx/plugins/Valheim_Senfdeckel-PoV_Levelbound_English/`.

**Client only.** Not needed on the server.

## Configuration

`BepInEx/config/senfdeckel.levelboundenglish.cfg` (the descriptions in the file are in German for now):

| Section | Setting | Default |
|---|---|---|
| Labels | Level | `Level: ` |
| Labels | Craft level | `Craft level: ` |

## Compatibility

- Made for PoV Levelbound 1.1.4 and played with it. PoV Levelbound 1.2.0 still has the same Portuguese labels and the same method (checked in its DLL, not yet in game).

## Credits

- [PoV Levelbound](https://valheim.hexium.gg/mods/Dorn/PoVLevelbound) by Dorn and [Path of Valheiman](https://valheim.hexium.gg/mods/treextr/PathOfValheiman) by treextr. This is an **unofficial fix**, not affiliated with or endorsed by either author. It ships none of their code and hooks into PoV Levelbound at runtime.
- Icon rendered with the author's own tools.

## Download

Releases are on Hexium: https://valheim.hexium.gg/mods/Valheim_Senfdeckel/PoV_Levelbound_English

## Building

C# 5, compiled with `csc` from .NET Framework 4 by the `Build-*.ps1` script in this repository. The script expects a
local Valheim dedicated server with BepInEx (and Path of Valheiman where needed) in a `server` folder next to the
`Tools` folder this project came from; adjust the paths to build elsewhere. Offline tests, where present, are in `test/`.

## License

All rights reserved. The source is published for reading and reference; no permission is granted to copy, modify or
redistribute it. See `LICENSE`.
