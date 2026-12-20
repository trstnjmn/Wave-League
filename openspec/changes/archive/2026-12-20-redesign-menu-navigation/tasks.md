# Tasks

## 1. Shared radio-selection component

- [x] 1.1 Add a reusable exclusive radio-selection component (a list of `WlButton`s, one selected with the cyan accent and filled border, emitting the selected index); verify a smoke check renders one selected option and that selecting another moves the selection.
- [x] 1.2 Verify the component is gamepad operable (D-pad/stick focus, accept selects) and plays UI audio; verify with a headless focus/accept check.

## 2. Options panel pickers

- [x] 2.1 Replace the time, weather, duration, goal limit, mercy, quality and language dropdowns in `options_panel.gd` with the component; verify each picker applies its value and re-localizes after a language switch.

## 3. Remaining menus

- [x] 3.1 Replace the `main_menu.gd` difficulty picker; verify difficulty selection still applies.
- [x] 3.2 Replace the `multiplayer_setup.gd` player-count picker; verify the count still applies.
- [x] 3.3 Replace the `input_remap_panel.gd` controller-slot picker; verify slot switching and the slot-name update still work.

## 4. Verification

- [x] 4.1 Run both smoke suites and `openspec validate redesign-menu-navigation --strict`; verify all commands exit zero.

## Workflow follow-up

- Archive the change after the project's review requirements are satisfied.
- Verify the archived result.