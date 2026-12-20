# Tasks

## 1. Input profiles

- [ ] 1.1 Add one keyboard/mouse map and four per-slot controller maps to `MatchSettings` with validation, defaults and debounced persistence; verify a headless roundtrip.
- [ ] 1.2 Migrate legacy `input_bindings` into the keyboard/mouse profile; verify old configs load and controller maps fall back to defaults.
- [ ] 1.3 Apply keyboard/mouse bindings to `InputMap` without erasing `ui_accept`/`ui_cancel` or gamepad events; verify keyboard, mouse and wheel actions fire.
- [ ] 1.4 Inject per-slot controller maps into `JetSki` and replace hardcoded button/axis constants in `_gather_assigned_gamepad_controls()`; verify each slot reacts only to its own profile.
- [ ] 1.5 Support reset and conflict warning per profile/slot; verify other profiles stay unchanged and a duplicate binding still applies with a warning.

## 2. Remapping UI

- [ ] 2.1 Rebuild the remap panel with a keyboard/mouse section and a P1–P4 controller slot selector; verify labels show the active profile.
- [ ] 2.2 Capture keyboard keys, left/right mouse buttons, wheel and joypad buttons/axes; verify each updates only its own profile.
- [ ] 2.3 Use `get_viewport().set_input_as_handled()` and keep B/Esc cancel behavior; verify no invalid-input errors.
- [ ] 2.4 Keep the panel fully gamepad-operable (D-pad/stick, A, B); verify classic navigation checks.
- [ ] 2.5 Remove the "Lokale Spieler" control from the Controls tab; verify multiplayer setup still offers player count.

## 3. Verification

- [ ] 3.1 Extend `tests/smoke.gd` and `tests/split_screen_smoke.gd` for profiles, per-slot controller input, migration, capture, warnings and the removed control; verify both suites report OK.
- [ ] 3.2 Update `docs/ARCHITECTURE.md` and run `openspec validate separate-device-input-remapping --strict`; verify both pass.
