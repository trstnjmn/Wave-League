# Spec Delta

## ADDED Requirements

### Requirement: Device-specific remapping UI
The Controls tab MUST let the player remap gameplay actions independently for keyboard/mouse and for controller, using the classic capture flow.

#### Scenario: Keyboard and mouse capture
- **WHEN** the player starts capturing an action in the keyboard/mouse profile and presses a key or mouse button
- **THEN** that input is stored as the action's keyboard/mouse binding and the visible label updates

#### Scenario: Controller capture
- **WHEN** the player starts capturing an action in the controller profile and presses a joypad button or moves an axis
- **THEN** that input is stored as the action's controller binding without changing the keyboard/mouse binding

#### Scenario: Conflict feedback
- **WHEN** an input is already assigned to another action in the same profile
- **THEN** the player is told about the conflict and the binding is not silently duplicated

#### Scenario: Classic gamepad operation
- **WHEN** the remap panel is used with a gamepad
- **THEN** D-pad/stick moves focus, A starts capture, B cancels capture or returns, and all controls remain reachable

### Requirement: Controls tab scope
The Controls tab MUST contain only input-related settings and MUST NOT show a local-player count control.

#### Scenario: No local-player control
- **WHEN** the player opens the Controls tab
- **THEN** no "Lokale Spieler" option is visible there

#### Scenario: Player count remains available
- **WHEN** the player starts a multiplayer match
- **THEN** the multiplayer setup screen still offers the player-count control
