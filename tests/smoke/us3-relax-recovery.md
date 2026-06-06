# Smoke Result: US3 Relax Recovery

Status: Pending Godot runtime execution

Environment note: Godot was not available on PATH during implementation, so this
smoke check still needs to be run in the editor or exported Windows build.

Manual steps to run:

1. Enter a focus session and allow HP to decrease.
2. Complete or end focus.
3. Press `Relax`.
4. Observe HP/status for at least 10 seconds.
5. Return to idle or start another focus session.

Expected result: PASS when relax mode visibly recovers HP up to max and the
recovered value persists.

