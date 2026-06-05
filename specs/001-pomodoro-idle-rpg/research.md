# Research: Pomodoro Idle RPG

## Decision: Use Godot 4.x And GDScript For The MVP

**Rationale**: Godot 4 provides a lightweight 2D desktop game workflow, native
Windows export support, scene-based UI composition, timers, animation support,
and GDScript as the fastest path for a small solo MVP. It also keeps the game
local and avoids server or web packaging complexity.

**Alternatives considered**:
- Unity: mature 2D tooling, but heavier for a small offline MVP.
- GameMaker: strong 2D workflow, but less aligned with the requested Godot stack.
- Web game stack: easy browser delivery, but less direct for a Windows desktop
  executable and local game project.

## Decision: Store MVP Saves And Config As Local JSON

**Rationale**: JSON is human-readable, simple to inspect during development, and
enough for one local save profile plus small config values. The save service can
validate required fields and fall back to a new-character flow when data is
missing or malformed.

**Alternatives considered**:
- Godot Resource files: convenient inside Godot, but less transparent for MVP
  save debugging.
- Binary saves: compact, but harder to inspect and unnecessary at MVP scale.
- Cloud saves: conflicts with the offline/local constitution.

## Decision: Model Focus And Relax As Explicit Session States

**Rationale**: A small state machine keeps timer behavior testable and prevents
combat/recovery overlap. The core states are menu, customization, focus, relax,
and paused/ended session transitions.

**Alternatives considered**:
- Scene-only state: quick to start, but harder to save and test consistently.
- Real-world wall-clock-only progression: useful later, but the MVP needs clear
  in-session feedback first.

## Decision: Use Automatic Deterministic Idle Combat During Focus

**Rationale**: The player is supposed to focus away from manual interaction, so
combat should progress automatically through timer ticks. Deterministic formulas
for damage, enemy HP, rewards, and level thresholds are easier to tune and
validate than random-heavy combat.

**Alternatives considered**:
- Manual combat controls: distracts from the pomodoro goal.
- Complex RPG systems: attractive later, but too broad for the MVP.

## Decision: Use Free Pixel Assets Or Aseprite-Created Assets With License Notes

**Rationale**: The MVP needs visible chibi RPG feedback without blocking on a
full custom art pipeline. Free assets can stand in where licensed appropriately,
and original Aseprite files can be kept under `assets/aseprite/` as editable
source art.

**Alternatives considered**:
- Commissioned custom art: better identity, but outside MVP planning.
- Vector-only placeholders: faster, but weaker fit for the requested pixel chibi
  RPG style.

## Decision: Use Manual Windows Smoke Tests As The MVP Verification Gate

**Rationale**: Godot UI and exported game behavior are best validated initially
by running the game in the editor and through a Windows export. Pure systems can
gain automated tests later if implementation adds a Godot 4 test runner.

**Alternatives considered**:
- Full automated UI tests: higher setup cost than the MVP requires.
- No test runner at all: acceptable for the first plan only if smoke checks are
  documented and repeated.
