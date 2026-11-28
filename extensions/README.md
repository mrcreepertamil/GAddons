# Extensions

This folder contains native extension projects that support GAddons.

## Shared dependency

The C and C++ extension projects share the official
[godot-cpp](https://github.com/godotengine/godot-cpp) GDExtension bindings.

- Local path: `extensions/godot-cpp/`
- Pinned release: `10.0.0-stable`
- Pinned commit: `507ed9d840c01a3c5b2a39af8bb4000bfac30bf5`
- Target API: Godot 4.7

After cloning this repository, initialize the dependency:

```sh
git submodule update --init --recursive
```

To clone the repository and its dependency in one step:

```sh
git clone --recurse-submodules https://github.com/mrcreepertamil/GAddons.git
```

The dependency is pinned to an exact commit so builds do not silently change
when upstream releases new versions. Both extension projects should use this
shared checkout rather than maintaining separate copies.

## Current projects

- [C language extension](c_language/README.md) — initial GDExtension scaffold and implementation plan.
- [C++ language extension](cpp_language/README.md) — initial GDExtension scaffold and implementation plan.

These projects are separate from the installable Godot editor addon under `addons/`.

**Important:** Source scaffolding is not the same as a compiled extension. Godot cannot load an extension until its native library has been built for the editor's platform and architecture and a matching `.gdextension` manifest is provided. The dependency setup does not yet make either language integration loadable.
