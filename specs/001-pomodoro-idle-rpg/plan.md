# Implementation Plan: Pomodoro Idle RPG

**Branch**: `001-pomodoro-idle-rpg` | **Date**: 2026-06-05 | **Spec**: [spec.md](spec.md)

**Input**: Feature specification from `/specs/001-pomodoro-idle-rpg/spec.md`

## Summary

Build a Windows-first Godot 4 desktop game that combines a pomodoro timer with
an idle chibi RPG loop. The MVP lets a player create or load one local character,
customize a small set of visible character options, run focus sessions of 25,
40, 60, or unlimited minutes while the character fights enemies automatically,
and use relax time to recover HP. Progress and config are stored locally as JSON.

## Technical Context

**Language/Version**: Godot 4.x with GDScript

**Primary Dependencies**: Godot 4 editor/runtime; Aseprite for original pixel
art where available; free pixel assets with license notes for MVP placeholders

**Storage**: Local JSON files for MVP save profile and config

**Testing**: Godot editor/manual smoke tests on Windows; GDScript unit tests for
pure state logic if a Godot 4 test runner is added during implementation

**Target Platform**: Windows desktop

**Project Type**: Desktop game

**Performance Goals**: Maintain smooth 2D UI/combat presentation at 60 FPS on a
typical Windows laptop; keep startup to the initial screen under 5 seconds

**Constraints**: Offline-only play; single local save profile for MVP; no
accounts, network services, telemetry, cloud saves, or remote leaderboards;
save/load must tolerate missing or invalid JSON

**Scale/Scope**: MVP includes one player character, a small set of customization
choices, basic enemy encounters, focus/relax session states, and local save/config

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- Playable loop: PASS. Plan preserves start/load -> customize -> focus combat ->
  experience/level progress -> relax recovery -> repeat.
- Windows runtime: PASS. Godot 4 desktop export targets Windows, with Windows
  editor run and exported executable validation in quickstart.
- Local/offline: PASS. No network service, account, telemetry, cloud save, or
  leaderboard is planned.
- Save state: PASS. Character progress and config use local JSON; invalid or
  missing files fall back to new-character flow.
- Verification: PASS. Quickstart defines Windows manual smoke tests for launch,
  save/load, focus combat, unlimited focus, and relax recovery.

## Project Structure

### Documentation (this feature)

```text
specs/001-pomodoro-idle-rpg/
|-- plan.md
|-- research.md
|-- data-model.md
|-- quickstart.md
|-- contracts/
|   `-- ui-flow.md
`-- tasks.md
```

### Source Code (repository root)

```text
project.godot
scenes/
|-- boot/
|   `-- initial_screen.tscn
|-- character/
|   `-- character_customizer.tscn
|-- game/
|   |-- main_game.tscn
|   |-- focus_panel.tscn
|   `-- relax_panel.tscn
`-- combat/
    `-- encounter_view.tscn
scripts/
|-- autoload/
|   |-- game_state.gd
|   |-- save_service.gd
|   `-- config_service.gd
|-- models/
|   |-- character_profile.gd
|   |-- focus_session.gd
|   |-- relax_session.gd
|   `-- enemy.gd
|-- systems/
|   |-- timer_system.gd
|   |-- combat_system.gd
|   `-- progression_system.gd
`-- ui/
    |-- initial_screen.gd
    |-- character_customizer.gd
    `-- main_game.gd
assets/
|-- sprites/
|   |-- characters/
|   |-- enemies/
|   `-- ui/
|-- aseprite/
`-- licenses/
tests/
|-- unit/
`-- smoke/
```

**Structure Decision**: Use a single Godot 4 desktop project at the repository
root. Scenes own presentation, GDScript systems own timer/combat/progression
logic, autoload scripts own shared game state and JSON persistence, and assets
are separated by source/license so free pixel assets remain traceable.

## Complexity Tracking

No constitution violations.
