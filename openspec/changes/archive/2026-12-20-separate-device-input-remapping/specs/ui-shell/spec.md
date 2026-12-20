# Spec Delta

## ADDED Requirements

### Requirement: Device-specific remapping UI
The Controls tab MUST let the player remap gameplay actions for the keyboard/mouse profile and for each of the four controller slots independently, using the classic capture flow.

#### Scenario: Keyboard and mouse capture
- **WHEN** the player starts capturing an action in the keyboard/mouse profile and presses a key, left/right mouse button or the wheel
- **THEN** that input is stored as the keyboard/mouse binding and the visible label updates

#### Scenario: Controller slot capture
- **WHEN** the player selects controller slot P3, starts capture and presses a joypad button or moves an axis
- **THEN** that input is stored only in slot 3's profile and the other slots are unchanged

#### Scenario: Conflict warning
- **WHEN** an input is already assigned to another action in the same profile
- **THEN** a localized warning is shown and the binding is still applied so both actions react

#### Scenario: Classic gamepad operation
- **WHEN** the remap panel is used with a gamepad
- **THEN** D-pad/stick moves focus, A starts capture, B cancels capture or returns, and all controls remain reachable

#### Scenario: Name a player slot
- **WHEN** the player edits the slot name field and confirms
- **THEN** the slot selector shows the new name for that controller profile

### Requirement: Controls tab scope
The Controls tab MUST contain only input-related settings and MUST NOT show a local-player count control.

#### Scenario: No local-player control
- **WHEN** the player opens the Controls tab
- **THEN** no "Lokale Spieler" option is visible there

#### Scenario: Player count remains available
- **WHEN** the player starts a multiplayer match
- **THEN** the multiplayer setup screen still offers the player-count control
