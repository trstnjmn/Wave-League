# Spec Delta

## ADDED Requirements

### Requirement: Independent input profiles
The system MUST keep a keyboard/mouse binding profile and a controller binding profile separately, so changing one device never overwrites the other.

#### Scenario: Separate storage
- **WHEN** the player remaps an action for the controller
- **THEN** the keyboard/mouse binding for that action is unchanged and both profiles are stored independently

#### Scenario: Migration of legacy bindings
- **WHEN** an existing configuration contains the old flat keyboard binding map without a controller profile
- **THEN** the legacy values are imported into the keyboard/mouse profile and the controller profile falls back to engine defaults

#### Scenario: Missing or invalid values
- **WHEN** a profile value is missing or invalid for the connected device type
- **THEN** the action falls back to its default without an error and the other profile is unaffected

#### Scenario: Per-profile reset
- **WHEN** the player resets one device profile
- **THEN** only that profile returns to defaults and the other profile keeps its custom bindings

### Requirement: Applied input events
Configured bindings MUST be applied to the shared input actions without erasing the other device's events or the classic UI navigation actions.

#### Scenario: Both devices active
- **WHEN** both profiles have custom bindings
- **THEN** a keyboard, mouse or controller input can each trigger its mapped action in the same match

#### Scenario: UI navigation preserved
- **WHEN** remapped gameplay actions are applied
- **THEN** accept/back/tab navigation still works with keyboard and gamepad
