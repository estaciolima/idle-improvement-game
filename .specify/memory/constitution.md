<!--
Sync Impact Report
Version change: template -> 1.0.0
Modified principles:
- Template principle 1 -> Playable Loop First
- Template principle 2 -> Windows Runtime
- Template principle 3 -> Local And Offline
- Template principle 4 -> Simple Save State
- Template principle 5 -> Lightweight Verification
Added sections:
- Minimum Technical Constraints
- Development Workflow
Removed sections:
- None
Templates requiring updates:
- updated: .specify/templates/plan-template.md
- updated: .specify/templates/tasks-template.md
- no change required: .specify/templates/spec-template.md
- not present: .specify/templates/commands/*.md
Follow-up TODOs:
- None
-->
# Idle Improvement Game Constitution

## Core Principles

### I. Playable Loop First
Every feature MUST preserve a working idle-game loop: the player can start the
game, see progress change over time, make at least one meaningful upgrade or
improvement choice, and observe the result. Cosmetic or structural work MUST NOT
break the loop.

### II. Windows Runtime
The game MUST run on Windows without requiring developer-only tooling. Each
release or demo build MUST include clear launch instructions for Windows users.
Platform-specific behavior MUST be checked on Windows before being considered
done.

### III. Local And Offline
The game MUST be playable locally and offline. Network services, accounts,
remote leaderboards, telemetry, and cloud saves are out of scope unless a future
constitution amendment explicitly allows them.

### IV. Simple Save State
If the game stores progress, it MUST use a local save format that can survive
closing and reopening the game. Save handling MUST tolerate missing or invalid
save files by starting a new game instead of crashing.

### V. Lightweight Verification
Every completed change MUST be verified by the smallest useful check: an
automated test, a build command, or a manual smoke test on Windows. The exact
check used MUST be recorded in the implementation notes or final summary.

## Minimum Technical Constraints

The project SHOULD stay a single simple game application unless a feature proves
that a separate tool, server, or package is necessary. Dependencies MUST be kept
small and justified by direct gameplay, build, packaging, or testing value.

The target platform is Windows. Other platforms MAY work, but they MUST NOT make
the Windows experience harder to launch, package, or verify.

## Development Workflow

Work SHOULD be delivered in small playable increments. Plans and task lists MUST
identify how the change affects the playable loop, Windows launch behavior, save
state when relevant, and verification.

Before marking work complete, the contributor MUST run the chosen verification
check and record the result.

## Governance

This constitution supersedes conflicting project guidance. Amendments MUST be
made by editing this file, updating the version and amendment date, and checking
the Spec Kit templates for consistency.

Versioning follows semantic versioning:
- MAJOR for removing or redefining a core principle.
- MINOR for adding a new principle or required section.
- PATCH for wording clarifications that do not change project obligations.

Compliance is reviewed during planning and before completion of each feature.
Any intentional violation MUST be documented with the reason and the simpler
alternative that was rejected.

**Version**: 1.0.0 | **Ratified**: 2026-06-05 | **Last Amended**: 2026-06-05
