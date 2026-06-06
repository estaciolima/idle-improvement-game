# Tasks: Pomodoro Idle RPG

**Input**: Design documents from `/specs/001-pomodoro-idle-rpg/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/ui-flow.md, quickstart.md

**Tests**: Automated tests were not explicitly requested. This task list uses documented Windows smoke checks from quickstart.md as the MVP verification gate.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3, US4)
- Include exact file paths in descriptions

## Path Conventions

- **Godot project**: `project.godot`, `export_presets.cfg`
- **Scenes**: `scenes/`
- **Scripts**: `scripts/`
- **Assets**: `assets/`
- **Smoke checks**: `tests/smoke/`

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Initialize the Godot 4 project shell and repository layout.

- [X] T001 Create Godot 4 project configuration in `project.godot`
- [X] T002 Configure Windows desktop export preset in `export_presets.cfg`
- [X] T003 [P] Create scene directory placeholders in `scenes/boot/.gitkeep`, `scenes/character/.gitkeep`, `scenes/game/.gitkeep`, and `scenes/combat/.gitkeep`
- [X] T004 [P] Create script directory placeholders in `scripts/autoload/.gitkeep`, `scripts/models/.gitkeep`, `scripts/systems/.gitkeep`, and `scripts/ui/.gitkeep`
- [X] T005 [P] Create asset directory placeholders in `assets/sprites/characters/.gitkeep`, `assets/sprites/enemies/.gitkeep`, `assets/sprites/ui/.gitkeep`, `assets/aseprite/.gitkeep`, and `assets/licenses/.gitkeep`
- [X] T006 [P] Create smoke-check directory placeholder in `tests/smoke/.gitkeep`
- [X] T007 Document pixel asset license rules in `assets/licenses/README.md`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Build the shared state, persistence, and model layer required before any user story can be implemented.

**CRITICAL**: No user story work can begin until this phase is complete.

- [X] T008 Create global game-state autoload shell in `scripts/autoload/game_state.gd`
- [X] T009 [P] Create character customization model in `scripts/models/character_customization.gd`
- [X] T010 [P] Create character profile model with validation/clamping in `scripts/models/character_profile.gd`
- [X] T011 [P] Create save profile model in `scripts/models/save_profile.gd`
- [X] T012 [P] Create game config model with default values and volume clamping in `scripts/models/game_config.gd`
- [X] T013 Create JSON save service with missing/invalid save fallback in `scripts/autoload/save_service.gd`
- [X] T014 Create JSON config service with default config fallback in `scripts/autoload/config_service.gd`
- [X] T015 Register `GameState`, `SaveService`, and `ConfigService` as autoloads in `project.godot`
- [X] T016 Add MVP placeholder sprite manifest and license notes in `assets/licenses/mvp-placeholder-assets.md`

**Checkpoint**: Foundation ready. The project can store validated local character/config data and expose shared state to scenes.

---

## Phase 3: User Story 1 - Start Or Load A Character (Priority: P1) MVP

**Goal**: A player can launch the game, start a new customized character, save it, close the game, and load it again.

**Independent Test**: Launch the game with no save, create a customized character, close and reopen the game, then load the same character with name, customization, level, experience, and HP/status restored.

### Implementation for User Story 1

- [X] T017 [P] [US1] Create initial screen scene with title, new character action, load action, and no-save message in `scenes/boot/initial_screen.tscn`
- [X] T018 [US1] Implement initial screen load/new routing and invalid-save handling in `scripts/ui/initial_screen.gd`
- [X] T019 [P] [US1] Create character customization scene with name input, at least three choice controls, preview, start, and back actions in `scenes/character/character_customizer.tscn`
- [X] T020 [US1] Implement character customization validation and profile creation in `scripts/ui/character_customizer.gd`
- [X] T021 [P] [US1] Add MVP character placeholder sprites for body, hair, outfit, and palette previews in `assets/sprites/characters/`
- [X] T022 [US1] Create main game scene shell showing character preview, level, experience, HP/status, and mode in `scenes/game/main_game.tscn`
- [X] T023 [US1] Implement main game profile binding and save confirmation feedback in `scripts/ui/main_game.gd`
- [X] T024 [US1] Wire initial screen, customization screen, and main game scene transitions in `scripts/autoload/game_state.gd`
- [ ] T025 [US1] Verify new-character and save/load smoke steps and record results in `tests/smoke/us1-new-character-save-load.md`

**Checkpoint**: User Story 1 is independently functional and satisfies the MVP entry/load loop.

---

## Phase 4: User Story 2 - Focus To Battle And Gain Experience (Priority: P2)

**Goal**: A player can start 25, 40, 60, or unlimited focus sessions while automatic combat awards experience and levels.

**Independent Test**: Start each focus option from the main game screen, observe timer/combat progression, manually end unlimited focus, and confirm experience/level progress is saved.

### Implementation for User Story 2

- [X] T026 [P] [US2] Create focus session model with timed and unlimited modes in `scripts/models/focus_session.gd`
- [X] T027 [P] [US2] Create enemy model with defeat and reward validation in `scripts/models/enemy.gd`
- [X] T028 [P] [US2] Create focus panel scene with 25, 40, 60, unlimited, timer, and end controls in `scenes/game/focus_panel.tscn`
- [X] T029 [US2] Implement timer state transitions for timed completion and unlimited manual ending in `scripts/systems/timer_system.gd`
- [X] T030 [US2] Implement deterministic automatic combat ticks, enemy defeat, and HP interaction in `scripts/systems/combat_system.gd`
- [X] T031 [US2] Implement experience gain and level-up thresholds in `scripts/systems/progression_system.gd`
- [X] T032 [US2] Integrate focus controls and session status into main game UI in `scripts/ui/main_game.gd`
- [X] T033 [US2] Persist focus-earned experience, level, HP/status, and last focus mode through `scripts/autoload/save_service.gd`
- [ ] T034 [US2] Verify timed focus and unlimited focus smoke steps and record results in `tests/smoke/us2-focus-combat.md`

**Checkpoint**: User Story 2 adds the central focus combat loop without requiring relax functionality.

---

## Phase 5: User Story 3 - Relax To Recover Status (Priority: P3)

**Goal**: A player can enter relax time after or between focus sessions and recover HP/status before the next focus session.

**Independent Test**: Reduce HP/status during focus, enter relax time, observe recovery for at least 10 seconds, and start another focus session with recovered status.

### Implementation for User Story 3

- [X] T035 [P] [US3] Create relax session model with active/ended state and recovered HP tracking in `scripts/models/relax_session.gd`
- [X] T036 [P] [US3] Create relax panel scene with recovery feedback, start focus action, and return action in `scenes/game/relax_panel.tscn`
- [X] T037 [US3] Implement relax recovery ticks and max-HP clamping in `scripts/systems/timer_system.gd`
- [X] T038 [US3] Integrate relax availability after completed/ended focus sessions in `scripts/ui/main_game.gd`
- [X] T039 [US3] Persist recovered HP/status and relax summary through `scripts/autoload/save_service.gd`
- [ ] T040 [US3] Verify relax recovery smoke steps and record results in `tests/smoke/us3-relax-recovery.md`

**Checkpoint**: User Story 3 completes the pomodoro focus/relax cycle and keeps state saveable.

---

## Phase 6: User Story 4 - See Chibi RPG Progress Feedback (Priority: P4)

**Goal**: The game clearly communicates chibi RPG combat, recovery, status, level, experience, enemy state, and timer state.

**Independent Test**: Enter focus and relax sessions and confirm the player can identify current mode, character state, enemy state, timer, HP/status, level, and experience at a glance.

### Implementation for User Story 4

- [X] T041 [P] [US4] Create encounter view scene for character, enemy, and combat/recovery presentation in `scenes/combat/encounter_view.tscn`
- [X] T042 [US4] Implement encounter view state binding for focus combat and relax recovery in `scripts/ui/encounter_view.gd`
- [X] T043 [P] [US4] Add MVP enemy placeholder sprites and license notes in `assets/sprites/enemies/` and `assets/licenses/mvp-placeholder-assets.md`
- [X] T044 [P] [US4] Add MVP UI pixel icons and license notes in `assets/sprites/ui/` and `assets/licenses/mvp-placeholder-assets.md`
- [X] T045 [US4] Add visible mode, timer, HP/status, level, and experience indicators to `scenes/game/main_game.tscn`
- [X] T046 [US4] Implement UI refresh logic for mode, timer, HP/status, level, experience, and enemy state in `scripts/ui/main_game.gd`
- [ ] T047 [US4] Verify chibi RPG progress feedback smoke steps and record results in `tests/smoke/us4-progress-feedback.md`

**Checkpoint**: User Story 4 makes the MVP readable and visually aligned with the chibi RPG direction.

---

## Phase 7: Polish & Cross-Cutting Concerns

**Purpose**: Validate the full MVP, clean up rough edges, and prepare Windows launch behavior.

- [X] T048 Update quickstart validation notes with actual run/export details in `specs/001-pomodoro-idle-rpg/quickstart.md`
- [X] T049 Create Windows launch instructions for players in `README.md`
- [ ] T050 Verify invalid-save smoke steps and record results in `tests/smoke/invalid-save.md`
- [X] T051 Verify Windows editor launch smoke steps and record results in `tests/smoke/windows-editor-launch.md`
- [ ] T052 Verify Windows exported build smoke steps and record results in `tests/smoke/windows-export.md`
- [X] T053 Review all third-party art license entries in `assets/licenses/mvp-placeholder-assets.md`
- [X] T054 Clean unused placeholder files and confirm final project structure in `project.godot`

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies.
- **Foundational (Phase 2)**: Depends on Setup completion and blocks all user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational; this is the MVP.
- **User Story 2 (Phase 4)**: Depends on Foundational and benefits from US1 save/load integration.
- **User Story 3 (Phase 5)**: Depends on US2 focus completion and HP/status changes.
- **User Story 4 (Phase 6)**: Depends on the gameplay states from US2 and US3.
- **Polish (Phase 7)**: Depends on all desired user stories.

### User Story Dependencies

- **US1 - Start Or Load A Character**: Independent after foundation; required MVP.
- **US2 - Focus To Battle And Gain Experience**: Can be implemented after foundation, but save/load validation depends on US1.
- **US3 - Relax To Recover Status**: Requires focus/session state from US2.
- **US4 - See Chibi RPG Progress Feedback**: Requires visible states from US1, US2, and US3.

### Within Each User Story

- Models before systems.
- Systems before UI integration.
- Scenes and scripts for different screens can be worked on in parallel when they do not touch the same file.
- Smoke verification is last for each story.

### Parallel Opportunities

- Setup directory and asset/license tasks T003-T007 can run in parallel.
- Foundational model tasks T009-T012 can run in parallel before save/config services.
- US1 scene creation T017, T019, T021 can run in parallel.
- US2 model/scene tasks T026-T028 can run in parallel before systems.
- US3 model/scene tasks T035-T036 can run in parallel.
- US4 asset/view tasks T041, T043, T044 can run in parallel.

---

## Parallel Example: User Story 1

```text
Task: "T017 [P] [US1] Create initial screen scene with title, new character action, load action, and no-save message in scenes/boot/initial_screen.tscn"
Task: "T019 [P] [US1] Create character customization scene with name input, at least three choice controls, preview, start, and back actions in scenes/character/character_customizer.tscn"
Task: "T021 [P] [US1] Add MVP character placeholder sprites for body, hair, outfit, and palette previews in assets/sprites/characters/"
```

## Parallel Example: User Story 2

```text
Task: "T026 [P] [US2] Create focus session model with timed and unlimited modes in scripts/models/focus_session.gd"
Task: "T027 [P] [US2] Create enemy model with defeat and reward validation in scripts/models/enemy.gd"
Task: "T028 [P] [US2] Create focus panel scene with 25, 40, 60, unlimited, timer, and end controls in scenes/game/focus_panel.tscn"
```

## Parallel Example: User Story 3

```text
Task: "T035 [P] [US3] Create relax session model with active/ended state and recovered HP tracking in scripts/models/relax_session.gd"
Task: "T036 [P] [US3] Create relax panel scene with recovery feedback, start focus action, and return action in scenes/game/relax_panel.tscn"
```

## Parallel Example: User Story 4

```text
Task: "T041 [P] [US4] Create encounter view scene for character, enemy, and combat/recovery presentation in scenes/combat/encounter_view.tscn"
Task: "T043 [P] [US4] Add MVP enemy placeholder sprites and license notes in assets/sprites/enemies/ and assets/licenses/mvp-placeholder-assets.md"
Task: "T044 [P] [US4] Add MVP UI pixel icons and license notes in assets/sprites/ui/ and assets/licenses/mvp-placeholder-assets.md"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup.
2. Complete Phase 2: Foundational.
3. Complete Phase 3: User Story 1.
4. Stop and validate new character creation plus save/load from `tests/smoke/us1-new-character-save-load.md`.

### Incremental Delivery

1. Add US1 to establish launch, customization, save, and load.
2. Add US2 to make focus time generate combat and experience.
3. Add US3 to complete the focus/relax pomodoro cycle.
4. Add US4 to improve RPG readability and visual feedback.
5. Run Phase 7 smoke checks before treating the Windows MVP as complete.

### Team Strategy

1. One developer completes Setup and Foundational tasks.
2. Scene/UI work and model/system work can split once the foundation exists.
3. Keep each story checkpoint playable before starting the next story.

---

## Notes

- [P] tasks use different files or independent assets and can run in parallel.
- Story labels map to user stories in `specs/001-pomodoro-idle-rpg/spec.md`.
- Smoke verification results should be committed with the story they validate.
- Keep the game offline-only and Windows-first per the constitution.
