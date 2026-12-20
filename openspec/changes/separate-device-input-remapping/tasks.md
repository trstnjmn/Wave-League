# Tasks

## 1. Input profiles

- [ ] 1.1 Add separate keyboard/mouse and controller binding maps to `MatchSettings` with validation, defaults and debounced persistence; verify a headless roundtrip.
- [ ] 1.2 Migrate legacy `input_bindings` into the keyboard/mouse profile; verify an old config loads without errors and the controller profile stays at defaults.
- [ ] 1.3 Apply both profiles to `InputMap` without erasing the other device's events or `ui_accept`/`ui_cancel`; verify both devices can still trigger a mapped action.

## 2. Remapping UI

- [ ] 2.1 Rebuild the remap panel with device-specific sections and localized labels; verify keyboard/mouse and controller bindings are shown separately.
- [ ] 2.2 Capture keyboard keys, mouse buttons and joypad buttons/axes; verify each updates only its own profile.
- [ ] 2.3 Handle conflicts, reset per profile, and use `get_viewport().set_input_as_handled()`; verify conflict feedback and no invalid-input errors.
- [ ] 2.4 Keep the panel fully gamepad-operable (D-pad/stick, A, B); verify classic navigation checks.
- [ ] 2.5 Remove the "Lokale Spieler" control from the Controls tab; verify the multiplayer setup still offers player count.

## 3. Verification

- [ ] 3.1 Extend `tests/smoke.gd` and `tests/split_screen_smoke.gd` for profiles, migration, capture, conflicts and the removed control; verify both suites report OK.
- [ ] 3.2 Update `docs/ARCHITECTURE.md` and run `openspec validate separate-device-input-remapping --strict`; verify both pass.
