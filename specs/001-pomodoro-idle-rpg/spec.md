# Feature Specification: Pomodoro Idle RPG

**Feature Branch**: `001-pomodoro-idle-rpg`

**Created**: 2026-06-05

**Status**: Draft

**Input**: User description: "I want to develop a game that will be a mix of pomodoro timer and idle game in anime chibi RPG style. The user can set time that he will focus on (25 min, 40 min, 60 min) or unlimited time. During focus time, the character will fight enemies and gain experience. During relax time, the character can recover status, like HP or something. The game has to have a initial screen that the user can start a new character or load an existing character. The user should be able to customize their character to some extent."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Start Or Load A Character (Priority: P1)

A player opens the game and chooses either to start a new character or continue
with an existing character. When starting new, the player can name and customize
the character before entering the game.

**Why this priority**: The game cannot deliver its idle RPG loop without a
character identity and a way to preserve progress across sessions.

**Independent Test**: Can be tested by launching the game, creating a character
with customization choices, closing the game, relaunching, and loading the same
character with the saved choices still visible.

**Acceptance Scenarios**:

1. **Given** no saved character exists, **When** the player opens the game,
   **Then** the initial screen offers starting a new character and does not offer
   an unusable load action.
2. **Given** a saved character exists, **When** the player opens the game and
   chooses to load it, **Then** the game resumes with that character's name,
   customization, level, experience, and current status.
3. **Given** the player starts a new character, **When** they choose a name and
   available appearance options, **Then** the game creates that character and
   enters the main play screen.

---

### User Story 2 - Focus To Battle And Gain Experience (Priority: P2)

A player starts a focus session with a preset duration of 25, 40, or 60 minutes,
or with unlimited time. While the player focuses, the chibi RPG character fights
enemies automatically and gains experience.

**Why this priority**: This is the central pomodoro-idle game loop and the main
reason the player returns to the game.

**Independent Test**: Can be tested by starting each focus option, observing
automatic combat progress during focus time, manually ending an unlimited focus
session, and confirming experience is awarded.

**Acceptance Scenarios**:

1. **Given** a character is ready, **When** the player starts a 25, 40, or
   60-minute focus session, **Then** the game shows the active timer and the
   character begins fighting enemies automatically.
2. **Given** a timed focus session is active, **When** time passes, **Then** the
   character can defeat enemies and gain experience without manual combat input.
3. **Given** an unlimited focus session is active, **When** the player manually
   ends the session, **Then** the game stops focus combat and keeps any earned
   experience.
4. **Given** the character earns enough experience, **When** the threshold is
   reached, **Then** the character levels up and the new level is saved.

---

### User Story 3 - Relax To Recover Status (Priority: P3)

After focus time, the player can enter a relax phase where the character recovers
status such as HP before the next focus session.

**Why this priority**: Relax time gives the pomodoro cycle a clear second phase
and connects healthy breaks with RPG recovery.

**Independent Test**: Can be tested by reducing character HP during focus,
entering relax time, observing recovery, and starting another focus session with
the recovered status.

**Acceptance Scenarios**:

1. **Given** a timed focus session has completed, **When** the player enters
   relax time, **Then** the character stops fighting and begins recovering HP.
2. **Given** relax time is active, **When** time passes, **Then** the character's
   recoverable status improves up to its maximum value.
3. **Given** the player is in relax time, **When** they start a new focus
   session, **Then** recovery stops and combat resumes for the selected focus
   mode.

---

### User Story 4 - See Chibi RPG Progress Feedback (Priority: P4)

The player sees an anime chibi RPG presentation of their character, enemies,
combat state, status, level, and session state so the focus loop feels playful
and readable.

**Why this priority**: The style and feedback make the productivity timer feel
like a game rather than only a clock.

**Independent Test**: Can be tested by entering focus and relax sessions and
checking that the visible character, enemy, timer state, HP, experience, and
level all update in understandable ways.

**Acceptance Scenarios**:

1. **Given** focus time is active, **When** combat progresses, **Then** the
   screen communicates that the chibi character is fighting an enemy.
2. **Given** relax time is active, **When** status recovers, **Then** the screen
   communicates rest or recovery instead of combat.
3. **Given** experience or level changes, **When** the change occurs, **Then**
   the player can see the updated progression state.

### Edge Cases

- If a saved character file is missing, the initial screen starts in new
  character mode without crashing.
- If a saved character file is invalid or incomplete, the game offers to start a
  new character instead of loading broken progress.
- If a timed focus session reaches zero while combat is mid-action, the focus
  session ends cleanly and earned progress is retained.
- If the character reaches zero HP during focus time, combat pauses or becomes
  less effective until the player uses relax time to recover.
- If the player exits during focus or relax time, the saved character progress
  remains valid when the game is reopened.
- If the player chooses unlimited focus, the session continues until the player
  manually ends it.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The game MUST show an initial screen with actions to start a new
  character and, when saved progress exists, load an existing character.
- **FR-002**: The game MUST allow the player to create a new character with a
  name and at least three visible customization choices.
- **FR-003**: The game MUST preserve a character's name, customization choices,
  level, experience, and recoverable status between game launches.
- **FR-004**: The game MUST allow the player to select a focus session duration
  of 25 minutes, 40 minutes, 60 minutes, or unlimited time.
- **FR-005**: The game MUST display the current session mode as focus, relax, or
  idle/menu.
- **FR-006**: During focus time, the character MUST automatically fight enemies
  without requiring manual combat input from the player.
- **FR-007**: During focus time, defeated enemies MUST award experience to the
  character.
- **FR-008**: The character MUST gain levels when accumulated experience reaches
  defined thresholds.
- **FR-009**: The game MUST allow an unlimited focus session to be ended manually
  by the player.
- **FR-010**: When a timed focus session completes, the game MUST make relax time
  available to the player.
- **FR-011**: During relax time, the character MUST recover HP or equivalent
  recoverable status up to a maximum value.
- **FR-012**: The game MUST visually distinguish focus combat from relax
  recovery using anime chibi RPG presentation.
- **FR-013**: The game MUST show the player the character's current level,
  experience progress, HP or equivalent status, active enemy or encounter state,
  and selected timer state.
- **FR-014**: The game MUST be playable locally and offline without requiring an
  account, network connection, remote leaderboard, telemetry, or cloud save.
- **FR-015**: The game MUST handle missing, invalid, or incomplete saved progress
  by allowing the player to start a new character instead of crashing.
- **FR-016**: The game MUST provide clear Windows launch behavior from the
  player's perspective.

### Key Entities *(include if feature involves data)*

- **Character**: The player's chibi RPG avatar, including name, customization
  choices, level, experience, HP or equivalent recoverable status, and progress
  state.
- **Focus Session**: A player-selected productivity interval, including duration
  option, active/completed state, elapsed or remaining time, and experience
  earned during the session.
- **Relax Session**: A recovery interval after or between focus sessions,
  including active/completed state and status recovered.
- **Enemy**: An opponent fought automatically during focus time, including
  current state, defeat condition, and experience reward.
- **Save Profile**: The locally stored character and progress data used to load
  an existing game.
- **Customization Option**: A selectable character appearance or identity choice
  visible to the player.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A first-time player can create and start a customized character in
  under 2 minutes.
- **SC-002**: A returning player can load an existing character and reach the
  main play screen in under 30 seconds.
- **SC-003**: Players can start any focus option, including unlimited focus, in
  no more than 3 actions from the main play screen.
- **SC-004**: During a focus session, the player can identify the active timer
  state, current enemy state, character HP, level, and experience progress at a
  glance.
- **SC-005**: After completing a timed focus session, the player can enter relax
  time and observe HP or equivalent status recovery within 10 seconds.
- **SC-006**: Saved character progress survives closing and reopening the game in
  100% of normal save/load smoke tests.
- **SC-007**: Missing or invalid saved progress never prevents the player from
  starting a new character in validation tests.

## Assumptions

- The first version supports a single local save profile.
- Character customization includes name plus visible chibi-style appearance
  options such as body style, hair, outfit, or color choices.
- Relax time can be entered after timed focus sessions and can also be used
  between sessions when the character needs recovery.
- Unlimited focus has no automatic completion and ends only when the player
  manually stops it.
- Enemy combat is automatic and decorative enough to motivate focus, not a
  skill-based combat system.
- The first version prioritizes local Windows play and does not include online
  services, accounts, multiplayer, cloud saves, leaderboards, or telemetry.
