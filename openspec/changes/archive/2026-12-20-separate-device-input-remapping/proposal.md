# Proposal

## Why

Input remapping currently captures only keyboard keycodes into one flat dictionary. The player wants the Controls tab to offer free button mapping with independent profiles: one for keyboard/mouse (including mouse wheel) and one controller profile per player slot. A change to one profile must not overwrite another.

## What Changes

- Keep a keyboard/mouse profile and **four controller profiles, one per player slot**, persisted independently and migrated from the existing flat keyboard bindings.
- Capture keyboard keys, mouse buttons (left, right, wheel/middle) and joypad buttons/axes, with clear per-device and per-slot labeling.
- Apply keyboard/mouse bindings to `InputMap`; make slots 2–4 read their own per-slot controller bindings instead of hardcoded button/axis constants in `JetSki._gather_assigned_gamepad_controls()`.
- Warn about a binding already used by another action in the same profile but still apply it (both actions react).
- Let the player name each slot and persist it as a player profile (name plus controller bindings).
- Keep the remap panel fully operable with a gamepad (classic console navigation rule) and fix the invalid `event.set_input_as_handled()` calls.
- Remove the "Lokale Spieler" count control from the Controls tab; player count stays configurable in the multiplayer setup screen.
- Add smoke checks for independent profiles, per-slot controller use, capture, warning, migration and the removed control.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `settings-and-persistence`: add independently persisted input profiles (keyboard/mouse plus one per controller slot) with validation, defaults and migration.
- `ui-shell`: add device- and slot-specific remapping UI and capture behavior under the Controls tab, and remove the local-player count control from that tab.

## Impact

- Files: `src/ui/input_remap_panel.gd`, `src/ui/options_panel.gd`, `src/ui/wl_i18n.gd`, `src/ui/match_settings.gd`, `src/core/settings_store.gd`, `src/jetski/jet_ski.gd`, `src/game/game_root.gd`, `tests/smoke.gd`, `tests/split_screen_smoke.gd`, `docs/ARCHITECTURE.md`.

## Open Questions

- Should the remap UI label controller slots as P1–P4 or by connected device name?
- Should slot 1's controller profile apply to primary pad 0 in addition to keyboard/mouse, or stay keyboard/mouse only?
