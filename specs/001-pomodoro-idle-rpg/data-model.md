# Data Model: Pomodoro Idle RPG

## CharacterProfile

Represents the single local player character.

**Fields**:
- `schema_version`: integer save schema version.
- `character_id`: stable local identifier.
- `name`: player-entered display name.
- `customization`: CharacterCustomization.
- `level`: integer, starts at 1.
- `experience`: integer, starts at 0.
- `experience_to_next_level`: integer threshold for next level.
- `hp`: integer current HP.
- `max_hp`: integer maximum HP.
- `created_at`: local timestamp string.
- `updated_at`: local timestamp string.

**Validation rules**:
- `name` must be non-empty after trimming and fit the UI display limit.
- `level` must be at least 1.
- `experience` must be 0 or greater.
- `hp` must be clamped from 0 to `max_hp`.
- Invalid or missing required fields make the profile unloadable for MVP.

## CharacterCustomization

Represents visible chibi character choices.

**Fields**:
- `body_style`: selected body/base sprite key.
- `hair_style`: selected hair sprite key.
- `outfit`: selected outfit sprite key.
- `palette`: selected color palette key.

**Validation rules**:
- Each selected key must exist in the available customization catalog.
- MVP must expose at least three visible customization choices.

## FocusSession

Represents a focus period selected by the player.

**Fields**:
- `mode`: one of `focus_25`, `focus_40`, `focus_60`, `focus_unlimited`.
- `state`: one of `not_started`, `active`, `completed`, `ended`.
- `duration_seconds`: 1500, 2400, 3600, or null for unlimited.
- `elapsed_seconds`: accumulated focus time.
- `remaining_seconds`: computed for timed modes.
- `experience_earned`: experience gained during the session.
- `enemies_defeated`: number of defeated enemies.

**State transitions**:
- `not_started` -> `active` when the player starts focus.
- `active` -> `completed` when a timed session reaches zero.
- `active` -> `ended` when the player manually ends unlimited focus.
- `completed` or `ended` -> relax-ready game state.

## RelaxSession

Represents a recovery period.

**Fields**:
- `state`: one of `not_started`, `active`, `ended`.
- `elapsed_seconds`: accumulated relax time.
- `hp_recovered`: HP restored during the session.

**State transitions**:
- `not_started` -> `active` when the player starts relax.
- `active` -> `ended` when the player starts focus or returns to idle/menu.

## Enemy

Represents the current automatic focus encounter.

**Fields**:
- `enemy_id`: encounter identifier.
- `name`: display name.
- `hp`: current HP.
- `max_hp`: maximum HP.
- `experience_reward`: reward granted on defeat.
- `status`: one of `active`, `defeated`.

**Validation rules**:
- `max_hp` and `experience_reward` must be greater than 0.
- Defeated enemies cannot grant experience more than once.

## SaveProfile

Represents the local JSON save payload.

**Fields**:
- `schema_version`: integer.
- `character`: CharacterProfile.
- `last_session_summary`: optional summary of the latest focus or relax session.
- `config`: GameConfig snapshot or reference.

**Validation rules**:
- Missing save file is valid and means no character exists.
- Invalid JSON or invalid required fields must route the player to start a new
  character instead of crashing.

## GameConfig

Represents local MVP configuration.

**Fields**:
- `audio_enabled`: boolean.
- `music_volume`: number from 0.0 to 1.0.
- `sfx_volume`: number from 0.0 to 1.0.
- `last_focus_mode`: optional focus mode key.

**Validation rules**:
- Missing config uses defaults.
- Invalid volume values are clamped.
