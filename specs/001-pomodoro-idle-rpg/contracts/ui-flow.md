# UI Contract: Pomodoro Idle RPG

This contract defines the player-facing screens and required transitions for the
MVP. It is a UI contract rather than a network API because the game is a local
offline desktop application.

## Initial Screen

**Purpose**: Let the player start or continue.

**Required content**:
- Game title.
- `New Character` action.
- `Load Character` action only when a valid save profile exists.
- Clear message when no valid save exists.

**Transitions**:
- `New Character` -> Character Customization.
- `Load Character` -> Main Game.
- Invalid save detected -> New Character remains available and load is disabled
  or explains that the save cannot be loaded.

## Character Customization

**Purpose**: Create a visible chibi avatar.

**Required content**:
- Character name input.
- At least three visible customization choices.
- Live character preview.
- `Start` action enabled only when the character is valid.
- `Back` action to Initial Screen.

**Transitions**:
- `Start` -> Main Game with a saved character profile.
- `Back` -> Initial Screen without creating a profile.

## Main Game

**Purpose**: Show the active character and let the player start focus or relax.

**Required content**:
- Character sprite/preview.
- Level, experience progress, HP, and current mode.
- Focus duration actions: `25`, `40`, `60`, `Unlimited`.
- Relax action when recovery is useful or after focus completion.
- Save state feedback after meaningful progress.

**Transitions**:
- Focus duration action -> Focus Session.
- Relax action -> Relax Session.
- Exit/close -> progress remains saveable and loadable later.

## Focus Session

**Purpose**: Provide the pomodoro combat loop.

**Required content**:
- Selected focus mode and timer display.
- Character combat presentation.
- Enemy name/status.
- HP, level, and experience progress.
- End action for unlimited focus.

**Transitions**:
- Timed focus reaches zero -> Focus completed state, then Relax available.
- Unlimited focus `End` -> Focus ended state, then Relax available.
- Character reaches zero HP -> Combat pauses or becomes ineffective until relax.

## Relax Session

**Purpose**: Recover character status between focus sessions.

**Required content**:
- Recovery presentation distinct from combat.
- HP or equivalent status recovery feedback.
- Action to start a new focus session.
- Action to return to main idle/menu state.

**Transitions**:
- Start focus -> Focus Session.
- Return to menu/main -> Main Game.

## Save/Load Feedback

**Required behavior**:
- Successful save/load should be visible enough for smoke testing.
- Missing or invalid save must never block starting a new character.
- Loading a valid save must restore name, customization, level, experience, and
  HP/status.
