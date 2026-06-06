# Quickstart: Pomodoro Idle RPG

## Prerequisites

- Windows desktop environment.
- Godot 4.x installed.
- Optional for art editing: Aseprite or another pixel-art editor.
- Any third-party free pixel assets must include license notes under
  `assets/licenses/`.

## Open The Project

1. Open Godot 4.
2. Import or open the repository root containing `project.godot`.
3. Run the main scene from the editor.

Expected result: the game opens to the Initial Screen.

Implementation note: Godot 4.6.3 was installed with winget and the project
loads successfully in headless validation. The game also launches as a visible
Windows debug window through the installed Godot executable.

## Smoke Test: New Character

1. Start with no valid save profile.
2. Launch the game.
3. Choose `New Character`.
4. Enter a name and change at least three visible customization choices.
5. Start the character.

Expected result: the Main Game screen appears with the customized character,
level 1, experience progress, and HP/status visible.

## Smoke Test: Save And Load

1. Create a character.
2. Close the game.
3. Launch the game again.
4. Choose `Load Character`.

Expected result: the saved name, customization, level, experience, and HP/status
are restored.

## Smoke Test: Timed Focus Combat

1. Load or create a character.
2. Start a 25-minute focus session.
3. Observe combat for long enough to defeat at least one enemy.
4. Confirm experience increases.

Expected result: the session shows focus mode, timer, character combat, enemy
state, HP/status, and experience progress.

## Smoke Test: Unlimited Focus

1. Load or create a character.
2. Start unlimited focus.
3. Let combat progress.
4. End the session manually.

Expected result: focus combat stops, earned experience remains, and relax becomes
available.

## Smoke Test: Relax Recovery

1. Enter a state where character HP/status is below maximum.
2. Start relax time.
3. Observe recovery for at least 10 seconds.

Expected result: combat is not active, recovery presentation is visible, and
HP/status increases up to the maximum.

## Smoke Test: Invalid Save

1. Replace the local save JSON with invalid JSON or remove required fields.
2. Launch the game.

Expected result: the game does not crash and allows starting a new character.

## Windows Export Check

1. Export the game for Windows desktop from Godot.
2. Run the exported executable on Windows.
3. Repeat the New Character and Save And Load smoke tests.

Expected result: the exported build launches without developer-only tooling and
preserves local save behavior.

Record the result in `tests/smoke/windows-export.md`.
