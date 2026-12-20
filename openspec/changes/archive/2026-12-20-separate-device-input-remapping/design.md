# Design

## Context

See `proposal.md` for motivation. `MatchSettings.input_bindings` is one dictionary of action → physical keycode; `apply_input()` erases only key events from each `InputMap` action and adds the configured key event. `InputRemapPanel` captures `InputEventKey` only and calls `event.set_input_as_handled()`, which does not exist on `InputEvent` in Godot 4.8. `JetSki._gather_player_controls()` uses shared `InputMap` actions for slot 1, while `_gather_assigned_gamepad_controls()` reads hardcoded `JoyButton`/`JoyAxis` constants directly for slots 2–4. The Controls tab also hosts the local-player count, which is duplicated in `MultiplayerSetup`.

## Goals / Non-Goals

**Goals:** one keyboard/mouse profile plus four per-slot controller profiles, a gamepad-operable capture UI, safe application to both `InputMap` and device-scoped hull input, legacy migration, and a Controls tab without the local-player row.

**Non-Goals:** new gameplay actions, online input synchronization, changing physics or boost tuning, or deleting the stored player-count setting.

## Decisions

1. **Storage**: `MatchSettings` keeps one keyboard/mouse map plus an array of four controller maps, keyed by action name and slot index. Per the user's decision, controller bindings are per slot, not shared.
2. **Legacy migration**: old `input_bindings` becomes the keyboard/mouse profile on load; all controller maps fall back to the existing hardcoded defaults in `JetSki`.
3. **Unified capture**: keyboard `physical_keycode`, mouse `button_index` (left, right, wheel/middle) and joypad `button_index`/axis with direction are stored as a typed descriptor so labels can be rendered per device.
4. **Application**: keyboard/mouse events go into `InputMap` without erasing `ui_accept`/`ui_cancel` or gamepad events; per-slot controller bindings replace the hardcoded constants in `JetSki._gather_assigned_gamepad_controls()` via injected settings.
5. **Conflict policy**: warn but apply — both actions react to the same input, as chosen by the user. No silent swap.
6. **Player profiles**: each slot stores a custom name (max 24 characters) alongside its controller map; the remap UI offers an editable name field and shows the name in the slot selector. Empty names fall back to "Spieler N".
6. **Remap UI**: device section plus P1–P4 slot selector (open question: slot labels vs. device names), localized "press input" prompt, per-profile reset. Use `get_viewport().set_input_as_handled()`; B/Esc cancels capture before the screen's back action.
7. **Remove the "Lokale Spieler" row** from Controls; `MultiplayerSetup` stays the single player-count UI. Storage key is untouched.

## Risks / Trade-offs

- [Per-slot controller mapping touches JetSki input gathering] → Keep the fallback to current hardcoded defaults when no custom map exists; verify all four slots in split-screen smoke tests.
- [Mouse wheel events could scroll the options list during capture] → Capture consumes the event while active.
- [Conflicting bindings make two actions fire together] → Explicitly chosen; warning must be visible and localized.
- [Slot 1 ambiguity: keyboard/mouse vs primary pad] → Open question; default keeps slot 1 on `InputMap` so keyboard and primary pad both work.

## Migration Plan

1. Add profiles, migration, validation and debounced persistence.
2. Rebuild the remap panel with device/slot sections; remove the local-player row.
3. Apply keyboard/mouse to `InputMap` and per-slot controller maps to `JetSki` device-scoped reading.
4. Extend smoke checks and run both suites plus `openspec validate`.

## Open Questions

- Should the remap UI label controller slots as P1–P4 or by connected device name?
- Should slot 1's controller profile apply to primary pad 0 in addition to keyboard/mouse, or stay keyboard/mouse only?
