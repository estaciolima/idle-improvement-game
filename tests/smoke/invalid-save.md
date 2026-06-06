# Smoke Result: Invalid Save

Status: Pending Godot runtime execution

Environment note: Godot was not available on PATH during implementation, so this
smoke check still needs to be run in the editor or exported Windows build.

Manual steps to run:

1. Create a valid profile once.
2. Replace `user://save_profile.json` with invalid JSON or remove required
   character fields.
3. Launch the game.

Expected result: PASS when the initial screen does not crash and allows starting
a new character.

