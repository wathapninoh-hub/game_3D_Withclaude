# Luanti Android integration — NinohCraft

The repository tracks the upstream Luanti engine as a Git submodule at:

`ninohcraft/engine/luanti`

Upstream: https://github.com/luanti-org/luanti  
Pinned upstream revision: `b9f2853b39cef24b8c10b419a831c2819728486d`  
Upstream source license: GNU LGPL 2.1 or later. Bundled media has separate licenses; retain upstream notices and attribution.

## Build an Android APK with GitHub Actions

The workflow `.github/workflows/ninohcraft-android.yml` checks out the repository with its submodule and runs Luanti's official Android Gradle build:

`cd ninohcraft/engine/luanti/android && ./gradlew app:assembleDebug`

It uploads the generated debug APKs as the Actions artifact named `NinohCraft-Luanti-Android-debug`. The workflow can be started manually from the Actions tab using **Build NinohCraft Luanti Android APK**.

The APKs are debug builds for testing, not signed production releases. The build must complete successfully before an APK is available to download. Check the workflow run and its artifact; no APK is included in the Git repository.

## Current scope and next development steps

This first build packages the upstream Luanti Android application. It does not yet include a custom Madagascar game/world, Malagasy interface, NinohCraft branding, or custom game assets. Those need to be added and tested as a separate game package before calling this a finished NinohCraft Madagascar release.

Keep the existing Bus Simulator and Raylib prototype intact. Do not remove upstream license notices.
