# C++ language support for Godot

This directory is the starting point for a native GDExtension intended to integrate C++ source resources with the Godot editor and, eventually, the Script Editor.

## Status

**Scaffold only — not loadable yet.**

The current source contains only the GDExtension entry point. It does **not** register a scripting language, create `.cpp` scripts in Godot's New Script dialog, provide a C++ editor, or compile C++ game code.

A complete implementation needs to implement and register the relevant Godot scripting APIs (including `ScriptLanguageExtension` and a corresponding `ScriptExtension` implementation), plus editor integration for creating and editing `.cpp` / `.h` files.

## Relationship to the C extension

C and C++ are separate languages and will have separate language integrations. They may share build infrastructure and editor utilities, but their parsers, compiler settings, and script/resource handling must account for their language differences.

The GBA runtime can be written in C or C++. Godot-facing extension glue may use C++ and the official `godot-cpp` bindings.

## Development requirements

- Godot 4.7 headers/API compatibility.
- A matching `godot-cpp` checkout built against the Godot 4.7 interface.
- SCons and a C++ compiler for each target platform.
- Separate native builds for Android ARM64 and desktop platforms.

Do not copy a library for another operating system or CPU architecture into this project. Android requires an Android-compatible shared library (normally `.so`).

## Planned milestones

1. Build and load the empty native extension on desktop.
2. Add C++ source/header file creation and editing support.
3. Add editor syntax highlighting and C++ compiler integration.
4. Implement the scripting-language and script interfaces.
5. Add Android ARM64 builds and test in the official Godot Android Editor.
6. Connect supported C++ game code to the GBA export pipeline.

## Build status

No compiled libraries or `.gdextension` manifest are included yet. The extension must not be described as installable until those artifacts exist and have been tested.
