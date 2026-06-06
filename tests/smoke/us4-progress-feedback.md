# Smoke Result: US4 Chibi RPG Progress Feedback

Status: Pending Godot runtime execution

Environment note: Godot was not available on PATH during implementation, so this
smoke check still needs to be run in the editor or exported Windows build.

Manual steps to run:

1. Create or load a character.
2. Start focus and confirm the encounter view shows character, enemy, combat
   action text, mode, HP, XP, level, and timer state.
3. Enter relax and confirm the encounter view switches away from enemy combat to
   recovery text.
4. Confirm enemy sprites and UI placeholder icons are visible where expected.

Expected result: PASS when the current mode and RPG progress are readable at a
glance.

