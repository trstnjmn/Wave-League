# settings-and-persistence Specification

## Purpose

Defines how player settings survive restarts and how invalid or partial stored data is handled without breaking the game.

## Requirements

### Requirement: Persisted settings
Match, audio, environment, gimmick, camera, graphics, input-binding and watercraft-slot settings MUST be stored in a user configuration file and restored at startup.

#### Scenario: Roundtrip after restart
- **GIVEN** a player changes goal limit, mercy rule, font scale, language, input binding and a watercraft slot
- **WHEN** the game is restarted
- **THEN** all values are restored unchanged

#### Scenario: Missing file uses defaults
- **WHEN** the configuration file does not exist
- **THEN** the game starts with default values and no errors

### Requirement: Validation and clamping
Loaded values MUST be validated and clamped to their allowed ranges before being applied.

#### Scenario: Out-of-range value
- **WHEN** the configuration file contains a volume above 1.0 or an invalid mode index
- **THEN** the value is clamped or replaced by its default and the game continues

#### Scenario: Defective file
- **WHEN** the configuration file is truncated or malformed
- **THEN** defaults are used with a warning and no crash

### Requirement: Debounced saving
Settings changes MUST be written without one disk write per slider event, and MUST also be saved on quit.

#### Scenario: Slider changes
- **WHEN** a volume slider emits many changes quickly
- **THEN** a single debounced save (about 0.5 s) is performed plus a save on shutdown

### Requirement: Single source of truth
Live systems MUST receive settings through the shared settings object rather than storing their own copies.

#### Scenario: Shared instance
- **WHEN** the main menu changes an option
- **THEN** the pause menu and match startup see the same updated value

### Requirement: Persisted HUD visibility
The field-overview visibility setting MUST be stored in the user configuration and restored at startup, with a safe default of visible.

#### Scenario: Survives restart
- **GIVEN** the player disabled the field overview
- **WHEN** the game is restarted
- **THEN** the radar is still hidden

#### Scenario: Default when missing
- **WHEN** the configuration has no value for the field overview
- **THEN** the radar is visible

### Requirement: Independent input profiles
The system MUST keep one keyboard/mouse binding profile and four controller binding profiles (one per player slot) separately, so changing one profile never overwrites another.

#### Scenario: Separate storage
- **WHEN** the player remaps an action in controller slot 3
- **THEN** the keyboard/mouse profile and controller slots 1, 2 and 4 are unchanged and every profile is stored independently

#### Scenario: Migration of legacy bindings
- **WHEN** an existing configuration contains the old flat keyboard binding map without controller profiles
- **THEN** the legacy values are imported into the keyboard/mouse profile and all controller profiles fall back to defaults

#### Scenario: Missing or invalid values
- **WHEN** a profile value is missing or invalid for its device type
- **THEN** that action falls back to its default without an error and other profiles are unaffected

#### Scenario: Per-profile reset
- **WHEN** the player resets one device/slot profile
- **THEN** only that profile returns to defaults and all other profiles keep their custom bindings

### Requirement: Applied input events
Configured bindings MUST be applied to the shared input actions and to each hull's device-scoped input reading without erasing other profiles or classic UI navigation actions.

#### Scenario: Keyboard and mouse active
- **WHEN** the keyboard/mouse profile has custom bindings
- **THEN** keyboard keys, left/right mouse buttons and the wheel can each trigger their mapped action

#### Scenario: Per-slot controller active
- **WHEN** player 3 uses a remapped controller action
- **THEN** only hull 3 reacts through its own device-scoped reading and other hulls keep their own bindings

#### Scenario: UI navigation preserved
- **WHEN** remapped gameplay actions are applied
- **THEN** accept/back/tab navigation still works with keyboard and gamepad

### Requirement: Player profiles
Each controller slot MUST be a named, persistable player profile combining its custom name and controller bindings.

#### Scenario: Rename a slot
- **WHEN** the player enters a name for slot 2 and confirms
- **THEN** slot 2 shows that name in the remap UI and after a restart

#### Scenario: Profile independence
- **WHEN** slot 2 is renamed and its bindings are changed
- **THEN** slot 1, 3 and 4 names and bindings are unchanged

#### Scenario: Empty name fallback
- **WHEN** the player clears a slot name
- **THEN** a sensible default name is restored and saved

### Requirement: Persisted difficulty
The difficulty selected per mode MUST be stored in the user configuration, validated and restored at startup.

#### Scenario: Survives restart
- **GIVEN** the player selected hard for 2v2
- **WHEN** the game is restarted
- **THEN** hard is still the active difficulty for 2v2 while other modes keep their own values

#### Scenario: Invalid or missing value
- **WHEN** the configuration contains an out-of-range or missing difficulty value for a mode
- **THEN** that mode falls back to easy without an error and other modes are unaffected
