# Godot GBA Exporter

An experimental Godot editor add-on that introduces a **Game Boy Advance** platform in the Export dialog.

## Requirements

- Godot 4.4 or later. The custom export-platform API used by this add-on is not available in Godot 4.3 and earlier.
- devkitPro with devkitARM and libgba installed.
- `DEVKITPRO` set in the environment used to launch Godot.
- GNU Make available as `make` on `PATH`.

## Install

1. Copy the `addons/godot_gba` folder into your Godot project's `addons` folder.
2. Open **Project > Project Settings > Plugins**.
3. Enable **Godot GBA Exporter**.
4. Open **Project > Export** and add the **Game Boy Advance** preset.

## Current prototype behavior

The Export dialog integration is real, and the platform can invoke the devkitARM build pipeline and write a `.gba` file to the selected destination.

**Important:** the current export output is only the built-in colour-gradient smoke-test ROM. It does not yet convert the open Godot project, scenes, nodes, textures, tilemaps, or GDScript into GBA code. The export log displays this limitation when exporting.

The separate **Project > Tools > Build GBA ROM (experimental)** command remains available for building the same smoke-test ROM.

## Next development milestones

1. Validate the add-on in supported Godot 4.4+ versions.
2. Add a project analyser and clear compatibility errors.
3. Convert supported textures and sprites into GBA assets.
4. Generate native runtime code from a deliberately limited 2D scene subset.
5. Add input, movement, collision, animation, and audio support incrementally.

This is not a port of the Godot engine to GBA and does not promise compatibility with arbitrary Godot projects.
