# Luanti engine integration — NinohCraft

This repository now tracks the upstream Luanti engine as a Git submodule at:

`ninohcraft/engine/luanti`

Upstream: https://github.com/luanti-org/luanti  
Pinned upstream revision: `b9f2853b39cef24b8c10b419a831c2819728486d`  
Upstream source license: GNU LGPL 2.1 or later. Luanti's bundled media has separate licenses; retain upstream notices and attribution.

## Get the engine source

Clone this repository with submodules:

```sh
git clone --recurse-submodules https://github.com/wathapninoh-hub/game_3D_Withclaude.git
```

If the repository is already cloned:

```sh
git submodule update --init --recursive
```

## Important build status

This is the first integration step: it links the genuine Luanti source into the repository without copying thousands of upstream files or overwriting the existing Bus Simulator / Raylib prototype.

The current `ninohcraft/android` Gradle project still builds the existing Raylib prototype. It does **not** yet build Luanti. A separate Android integration is required: Luanti's native dependencies, Android application/activity layer, assets, permissions, ABI settings, and Gradle/CMake configuration must be connected and tested before an APK can be claimed as ready.

Do not remove the existing project while doing that port. Keep Luanti changes in this submodule or in a clearly tracked fork, and preserve upstream license notices.
