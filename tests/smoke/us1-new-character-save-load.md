# Smoke Result: US1 New Character And Save/Load

Status: Pending Godot runtime execution

Environment note: `godot --version` was attempted from this shell and Godot was
not available on PATH, so the editor/runtime portion could not be executed here.

Manual steps to run:

1. Open the project in Godot 4.
2. Run `scenes/boot/initial_screen.tscn`.
3. Confirm no-save state shows `New Character` enabled and `Load Character`
   disabled when no valid save exists.
4. Create a character with a name and customization choices.
5. Confirm `scenes/game/main_game.tscn` shows name, level, XP, HP, and mode.
6. Close and reopen the game.
7. Confirm `Load Character` restores the same profile.

Expected result: PASS when the created character survives close/reopen and
invalid/missing saves never block new character creation.

