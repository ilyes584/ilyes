# Frontline Tactics

A small original 2D cartoon lane-battle strategy game inspired by the visual direction in the reference screenshots. It uses original procedural drawings and does not copy the source game's artwork or branding.

## Current prototype

- Cartoon battlefield with a sand-colored world and a grey combat lane.
- Friendly and enemy troop formations, decorative cactus/rocks/barrels and a simple creature.
- Battle progression, coins, gems and bronze-league stars.
- Automatic battle toggle, battle action, reward action and troop upgrades.
- One Godot project intended for Android and Windows.

This is an early playable foundation, not a finished online game. Multiplayer, accounts, cloud saves, a real ranked server, additional maps, sound, detailed unit animations and balancing still need to be developed.

## Open in Godot

1. Install Godot 4.3.
2. Clone this repository.
3. Import `project.godot` in Godot.
4. Press F6 or F5 to run the project.

## Android APK and Windows EXE

The GitHub Actions workflow builds both targets when run manually or when code is pushed to `main`.

1. Open the **Actions** tab in this repository.
2. Select **Build Android APK and Windows EXE**.
3. Choose **Run workflow**.
4. When the workflow completes, download the artifact named `FrontlineTactics-Android-Windows`.

The artifact contains:
- `FrontlineTactics.apk` for Android (ARM64).
- `FrontlineTactics.exe` for Windows 64-bit.

The Android export uses Godot's debug signing defaults. A production Play Store release needs a private release keystore and signing configuration.
