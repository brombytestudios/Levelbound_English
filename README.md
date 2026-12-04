# Levelbound English

Small client fix for PoV Levelbound: its level display next to the Path of Valheiman panel uses hard-coded Portuguese labels, and this plugin replaces them with English ones.

## Features

- PoV Levelbound 1.1.4 writes "Nível: " and "Nível de ofício: " in its level display, regardless of the game language, and has no setting for it.
- A transpiler on `UpdateLevelDisplay` replaces exactly these two strings. Levelbound itself is not modified.
- The new labels default to the English terms used by Path of Valheiman ("Level: " and "Craft level: ") and can be changed in the config.
- Does nothing if PoV Levelbound is not loaded; logs a warning if its code looks different.

## Requirements

- Valheim with BepInEx.
- PoV Levelbound 1.1.4 by Dorn (soft dependency, patched at runtime).

Unofficial fix, not affiliated with or endorsed by the author of PoV Levelbound (Dorn). It ships no code or graphics of that mod and hooks into it at runtime.

## Installation

Put the DLL into `BepInEx/plugins/Levelbound_English/`.

Client only. Not needed on the server.

## Configuration

`BepInEx/config/senfdeckel.levelboundenglish.cfg` (descriptions in the file are in German):

| Section | Setting | Default | Meaning |
|---|---|---|---|
| Labels | Level | "Level: " | Label before the character level |
| Labels | Craft level | "Craft level: " | Label before the craft level |

## Building

C# 5, compiled with `csc` from .NET Framework 4 via `Build-LevelboundEnglish.ps1`. The script expects a local Valheim dedicated server with BepInEx next to the Tools folder; adjust the paths to build elsewhere.

## License

All rights reserved. The source is published for reading and reference; no permission is granted to copy, modify or redistribute it.
