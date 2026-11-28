# C language support for Godot

This directory is the starting point for a native GDExtension intended to integrate C-language resources with the Godot editor and, eventually, the Script Editor.

## Status

<badge>Scaffold only — not loadable yet</badge>

The current source contains only the GDExtension entry point. It does **not** register a scripting language, create `.c` scripts in Godot's New Script dialog, provide a C editor, or compile C code.

A complete implementation needs to implement and register the relevant Godot scripting APIs (including `ScriptLanguageExtension` and a corresponding `ScriptExtension` implementation), plus editor integration for creating and editing C files.

## Why the entry point uses C++

Godot's GDExtension ABI is a C interface, but the official `godot-cpp` binding is C++. The extension can use C++ for the Godot-facing adapter while keeping the GBA runtime and user game code in C.

## Development requirements

- Godot 4.7 headers/API compatibility.
- A matching `godot-cpp` checkout built against the Godot 4.7 interface.
- SCons and a C++ compiler for each target platform.
- Separate native builds for Android ARM64 and desktop platforms.

Do not copy a library for another operating system or CPU architecture into this project. Android requires an Android-compatible shared library (normally `.so`).

## Planned milestones

1. Build and load the empty native extension on desktop.
2. Add a C resource type and basic `.c` / `.h` file workflow.
3. Add editor syntax highlighting and C compiler integration.
4. Implement the scripting-language and script interfaces.
5. Add Android ARM64 builds and test in the official Godot Android Editor.
6. Connect supported C game code to the GBA export pipeline.

## Build status

No compiled libraries or `.gdextension` manifest are included yet. The extension must not be described as installable until those artifacts exist and have been tested.
