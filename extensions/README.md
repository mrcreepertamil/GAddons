# Extensions

This folder contains native extension projects that support GAddons.

## Current projects

- [C language extension](c_language/README.md) — initial GDExtension scaffold and implementation plan.
- [C++ language extension](cpp_language/README.md) — initial GDExtension scaffold and implementation plan.

These projects are separate from the installable Godot editor addon under `addons/`.

**Important:** Source scaffolding is not the same as a compiled extension. Godot cannot load an extension until its native library has been built for the editor's platform and architecture and a matching `.gdextension` manifest is provided.
