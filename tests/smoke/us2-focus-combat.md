# Smoke Result: US2 Focus Combat

Status: Pending Godot runtime execution

Environment note: Godot was not available on PATH during implementation, so this
smoke check still needs to be run in the editor or exported Windows build.

Manual steps to run:

1. Load or create a character.
2. Start `25`, `40`, and `60` focus modes individually.
3. Confirm the timer counts down and combat text/enemy HP changes.
4. Start `Unlimited` focus.
5. Confirm the timer counts up and the `End` action stops the session.
6. Confirm defeated enemies grant XP and level-ups are saved.

Expected result: PASS when focus combat advances automatically and earned XP
persists after ending/completing focus.

