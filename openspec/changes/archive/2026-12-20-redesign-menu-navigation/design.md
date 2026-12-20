# Design

## Context

See `proposal.md` for motivation. The option pickers are procedural `OptionButton`s: `options_panel.gd` (time, weather, duration, goal limit, mercy, language, quality), `main_menu.gd` (difficulty), `multiplayer_setup.gd` (player count) and `input_remap_panel.gd` (controller slot). The codebase already has an exclusive-selection pattern: `mode_select.gd` stacks `WlButton`s and marks the active one with `accent = WlPalette.CYAN` and `selected = true`; `WlButton` renders the selected state as a filled accent border. Menus are gamepad-first (D-pad/stick focus, A accept, B back) and every control plays UI audio via `WlUiAudio`.

## Goals / Non-Goals

**Goals:** replace all dropdowns with an exclusive, all-visible radio-style selection that matches the Blueprint theme and stays gamepad operable; reuse the existing `WlButton` component and palette.

**Non-Goals:** navigation-model changes, color/visual refresh, new screens, gameplay/audio/settings-storage changes, or a theme overhaul.

## Decisions

1. **One reusable radio-selection component** renders a list of `WlButton`s, keeps exactly one selected and emits the selected index. Alternative: per-picker inline code; rejected to avoid duplicating focus, audio and localization logic across four files.
2. **Selected state follows the `mode_select` convention**: the selected option uses the cyan accent plus the `selected` filled border, unselected options use `TEXT_MUTED`. The player chose this button style over classic radio circles.
3. **Pickers keep their icon + label row**; the radio list replaces the `OptionButton` in that row so the surrounding layout is unchanged. Option counts stay small (as today) so the panel does not grow out of proportion.
4. **Gamepad parity** comes from reusing `WlButton` focus handling and `WlUiAudio`; no new input layer is introduced.

## Risks / Trade-offs

- [Radio lists are taller than a dropdown] → keep the current small option counts and let the row grow; verify the options panel still fits and its tabs stay clean.
- [Four UI files touched] → centralize in one component, migrate pickers one at a time, and run the smoke suite after each.

## Migration Plan

1. Add the shared radio-selection component plus a smoke check for selection and focus.
2. Migrate the `options_panel` pickers, then `main_menu`, `multiplayer_setup` and `input_remap_panel`.
3. Run `openspec validate` and both smoke suites.

## Open Questions

None.