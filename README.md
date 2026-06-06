# Pomodoro Idle RPG

A Windows-first Godot 4 MVP that mixes a pomodoro timer with an idle chibi RPG
loop. During focus sessions, the character fights enemies automatically and
earns experience. During relax time, the character recovers HP.

## Run In Godot

1. Install Godot 4.x.
2. Open Godot and import this repository root.
3. Run the configured main scene.

The project starts at `scenes/boot/initial_screen.tscn`.

## Windows Export

1. Open the project in Godot 4.
2. Install Windows export templates if Godot prompts for them.
3. Use the `Windows Desktop` export preset.
4. Export to `exports/windows/PomodoroIdleRPG.exe`.

## Local Data

The MVP uses local JSON data under Godot's `user://` path:

- `save_profile.json`
- `config.json`

Missing or invalid save data should return the player to the new-character flow
instead of crashing.

## Verification

Smoke-check notes live in `tests/smoke/`. They should be rerun after any feature
change that touches launch, save/load, focus combat, relax recovery, or exported
Windows behavior.

