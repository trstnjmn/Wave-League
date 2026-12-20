# Design

## Context

See `proposal.md` for motivation. `MatchSettings.input_bindings` is one dictionary of action → physical keycode; `MatchSettings.apply_input()` erases only key events from each `InputMap` action and adds the configured key event, leaving gamepad events intact. `InputRemapPanel` captures `InputEventKey` only and calls `event.set_input_as_handled()`, which is not a valid `InputEvent` method in Godot 4.8. The Controls tab currently also hosts the "Lokale Spieler" option, while `MultiplayerSetup` already exposes player count.

## Goals / Non-Goals

**Goals:** two independent input profiles with a gamepad-operable capture UI, safe `InputMap` application, legacy migration, and a focused Controls tab without the local-player count.

**Non-Goals:** per-slot controller profiles for players 2–4, new input actions, changing gameplay input gathering, or online input synchronization.

## Decisions

1. **Two dictionaries in `MatchSettings`**: keyboard/mouse bindings and controller bindings, keyed by action name. Alternative: one dictionary keyed by device; rejected because validation and migration are simpler with separate maps.
2. **Legacy `input_bindings` becomes the keyboard/mouse profile** on load; controller defaults come from `project.godot` input actions. Old configs keep working without user action.
3. **Unified `InputEvent` capture**: keyboard `physical_keycode`, mouse `button_index`, joypad `button_index`/axis with direction. Store a typed descriptor so the label can be rendered per device.
4. **Apply without destroying defaults**: remove only events belonging to the profile being applied, then add the configured events; never erase `ui_accept`/`ui_cancel` or the other profile's events.
5. **Use `get_viewport().set_input_as_handled()`** instead of the invalid `event.set_input_as_handled()`; B/Esc cancels capture before the screen's back action runs.
6. **Remove the "Lokale Spieler" row from the Controls tab**; `MultiplayerSetup` remains the single place for player count. No setting is deleted from storage — only its duplicate UI entry goes away.
7. **Conflict handling**: reject a binding already used by another action in the same profile and show a localized message; no silent swap.

## Risks / Trade-offs

- [Applying mouse events to gameplay actions could interfere with UI clicks] → Only apply while a match is running; menus keep their own mouse handling.
- [Gamepad B is both capture-cancel and back] → Capture consumes B first; when not capturing, B keeps its classic back role.
- [Legacy configs could double-apply old and new keyboard maps] → Migration moves the old map into the new profile instead of copying it.

## Migration Plan

1. Add the two profiles, migration, validation and debounced persistence.
2. Rebuild the remap panel with device tabs and capture handling; remove the local-player row from Controls.
3. Apply both profiles to `InputMap` and verify UI navigation actions survive.
4. Extend smoke checks and run both suites plus `openspec validate`.

## Open Questions

- Should controller mapping be one shared profile or one per player slot?
- Which mouse buttons besides left/right should be mapable (wheel, extra buttons)?
- Should a conflicting assignment swap the old binding or simply be rejected?
