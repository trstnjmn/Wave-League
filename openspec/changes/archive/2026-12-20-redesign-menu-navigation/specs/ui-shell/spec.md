# Spec Delta

## ADDED Requirements

### Requirement: Radio-style option selection
Every menu option picker MUST present its choices as an exclusive radio-button-style selection: all options are visible at once, exactly one is selected, and selecting another option deselects the previous one. The selection MUST use the shared Blueprint palette and MUST be operable with keyboard, mouse and gamepad.

#### Scenario: All options visible
- **WHEN** a menu shows an option picker
- **THEN** every choice is visible without opening a dropdown and exactly one choice is marked as selected

#### Scenario: Selecting an option
- **WHEN** the player activates an unselected option
- **THEN** that option becomes the selected one and the previously selected option is deselected

#### Scenario: Gamepad selection
- **WHEN** the player moves focus to a picker with the D-pad or stick and presses the accept action
- **THEN** the focused option becomes selected and the picker's value is applied

#### Scenario: Selection styling
- **WHEN** a radio-style picker is rendered
- **THEN** the selected option uses the shared accent palette and the unselected options use the muted style