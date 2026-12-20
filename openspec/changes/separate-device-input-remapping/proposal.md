# Proposal

## Why

Input remapping currently captures only keyboard keycodes into one flat dictionary. The player wants the Controls tab to offer free button mapping with two independent profiles: keyboard/mouse (including mouse buttons) and controller (joypad buttons/axes). A change to one device must not overwrite the other.

## What Changes

- Split bindings into a keyboard/mouse profile and a controller profile, each persisted independently and migrated from the existing flat keyboard bindings.
- Capture keyboard keys, mouse buttons and joypad buttons/axes in the Controls tab, with clear per-device labeling and localized prompts.
- Apply both profiles to `InputMap` in addition to the engine defaults, without removing the other device's events or the classic UI navigation actions.
- Detect conflicting assignments within a profile, offer reset to defaults per profile, and keep the remap panel fully operable with a gamepad (classic console navigation rule).
- Remove the " Lokale Spieler" count control from the Controls tab; player count stays configurable in the multiplayer setup screen.
- Fix the existing `event.set_input_as_handled()` calls in the remap capture path, which is not available on `InputEvent` in Godot 4.8.
- Add smoke checks for separate storage, capture, application, conflict feedback, migration and controller operability.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `settings-and-persistence`: add independently persisted input profiles with validation, defaults and migration.
- `ui-shell`: add device-specific remapping UI and capture behavior under the Controls tab, and remove the local-player count control from that tab.

## Impact

- Files: `src/ui/input_remap_panel.gd`, `src/ui/options_panel.gd`, `src/ui/wl_i18n.gd`, `src/ui/match_settings.gd`, `src/core/settings_store.gd`, `src/game/game_root.gd`, `tests/smoke.gd`, `tests/split_screen_smoke.gd`, `docs/ARCHITECTURE.md`.
- Player 2–4 currently read their own joypad devices directly; per-slot controller profiles are out of scope for this change (documented as an open question).

## Open Questions

- Should controller mapping be one shared profile or one per player slot?
- Which mouse buttons besides left/right should be mapable (wheel, extra buttons)?
- Should a conflicting assignment swap the old binding or simply be rejected?
