# Spec Delta

## ADDED Requirements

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
