# Proposal

## Why

Menu option pickers use `OptionButton` dropdowns that hide all choices behind a single click. That is slow to scan and inconsistent with the menu's direct-selection style — the mode select already shows its options as visible buttons. The player wants every option visible and selectable at a glance with radio-button-style exclusive selection in the Blueprint look, while everything else stays exactly as it is.

## What Changes

- Replace every `OptionButton` dropdown in the menus with a radio-button-style exclusive selection: all options visible at once, exactly one selected, and choosing another option deselects the previous one.
- Add one shared radio-selection component so all pickers share the same look and gamepad behavior, styled with the existing `WlButton` / `WlPalette` components (selected = cyan accent with filled border, like the mode select).
- Keep menu layout, navigation model, transitions, colors and all other controls exactly as they are.
- Keep every picker fully operable with keyboard, mouse and gamepad.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `ui-shell`: adds a requirement that menu option pickers use exclusive radio-button-style selection with all options visible.

## Impact

- Files: `src/ui/options_panel.gd`, `src/ui/main_menu.gd`, `src/ui/multiplayer_setup.gd`, `src/ui/input_remap_panel.gd`, a new shared radio-selection component under `src/ui/theme/`, `tests/smoke.gd`.
- No gameplay, physics, audio, navigation-model, settings-storage or theme/color changes. No new screens.