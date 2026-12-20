# Spec Delta

## ADDED Requirements

### Requirement: Unified menu navigation model
All menus MUST use the same accept and back actions, the same focus highlighting and a documented back target, regardless of which screen opened them.

#### Scenario: Same accept action everywhere
- **GIVEN** any menu is visible
- **WHEN** the player uses the accept action with keyboard, mouse or gamepad
- **THEN** the currently highlighted control is activated

#### Scenario: Same back action everywhere
- **GIVEN** any menu is visible
- **WHEN** the player uses the back action
- **THEN** the menu closes and its documented back target becomes visible

#### Scenario: Consistent focus presentation
- **WHEN** focus moves between controls in any menu
- **THEN** the same highlight treatment is used and the focused control is visible

### Requirement: Mid-90s arcade UI
All menus and UI surfaces MUST use the shared mid-1990s Wave Race 64 arcade theme: sunset backdrop, chunky beveled panels/buttons with hard shadows, hot pink and yellow accents and CRT scanlines. Data readouts such as the radar and boost gauge keep their blueprint geometry.

#### Scenario: Focus highlight uses arcade accent
- **WHEN** a control receives focus in any menu
- **THEN** it uses the chunky hot-pink/yellow focus treatment from the shared theme

#### Scenario: Shared styling everywhere
- **WHEN** any menu or overlay is shown
- **THEN** it inherits the same arcade theme components without per-screen style copies

#### Scenario: No year sticker
- **WHEN** the main menu is shown
- **THEN** no "1996" sticker or equivalent year badge is visible

### Requirement: Predictable menu transitions
Transitions between menus MUST be visually consistent and MUST NOT leave two menus visible or input-active at once.

#### Scenario: Overlapping screens
- **WHEN** a menu opens another menu
- **THEN** the previous menu is hidden and releases input and focus before the new one becomes active

#### Scenario: Locale refresh after navigation
- **WHEN** menus are navigated after a language switch
- **THEN** every newly shown screen uses the current language
