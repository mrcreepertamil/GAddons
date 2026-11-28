# GBA smoke-test template

This folder contains the first native Game Boy Advance test program used to
verify the exporter's compilation pipeline.

## Requirements

- devkitPro with the devkitARM toolchain
- libgba
- GNU Make available on the system PATH

The Godot addon expects `DEVKITPRO` to be set. It uses `DEVKITARM` when set,
or falls back to `$DEVKITPRO/devkitARM`.

## Build

From this directory, run:

```sh
make
```

The expected output is `gba_smoke_test.gba` in this directory. Open it in an
emulator such as mGBA to verify that the ROM boots and displays a colour
gradient.

This is a toolchain test only. It does not yet convert Godot scenes or scripts.
