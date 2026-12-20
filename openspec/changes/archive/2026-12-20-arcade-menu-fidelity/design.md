# Design

## Context

See `proposal.md` for motivation. `WlFrameStyle._draw_arcade()` currently reuses `bevel_points()` with a 14 px cut, which yields an octagon rather than the rounded chunky buttons in the approved mockup. `WlButton._apply_arcade()` keeps cyan as the normal/selected accent and only the focus stylebox turns pink, so the selected mode card and the first focused card look identical. `BlueprintBackdrop._draw_arcade()` draws sunset bands, a sun, waves, checker and scanlines but no palm silhouettes. `MainMenu` still uses a stock `OptionButton` for difficulty.

## Goals / Non-Goals

**Goals:** visual parity with the approved mockup while keeping the shared-theme approach and all navigation behavior.

**Non-Goals:** new screens, new input actions, changing the difficulty storage format or per-mode semantics.

## Decisions

1. **Rounded polygon geometry**: `WlFrameStyle` gets a `rounded_points(rect, radius)` helper with multiple arc segments per corner; arcade frames use it instead of eight-point bevels.
2. **Selected and focused states use hot pink + yellow** in `WlButton._apply_arcade()`, so the active mode card reads like the mockup even before keyboard focus.
3. **Main-menu title** gets yellow fill, pink outline and blue shadow using Label theme overrides.
4. **Palm silhouettes** are drawn procedurally in `BlueprintBackdrop._draw_arcade()`; the sun gets a brighter yellow/orange fill with fewer stripes.
5. **Segmented difficulty control**: `MainMenu` builds three `WlButton`s instead of an `OptionButton`; selection still calls `MatchSettings.set_difficulty()` for the active mode.
6. **Behavior untouched**: `MenuNavigation`, back targets, wave wipe and per-mode difficulty storage remain as implemented.

## Risks / Trade-offs

- [More vertices in rounded frames] → 6 segments per corner, still only four draws per stylebox; no per-frame allocation.
- [Label outline override may be ignored on some themes] → Fallback is plain yellow text, still closer to the mockup than white.
- [Segmented control adds three nodes] → Replaces one OptionButton; layout stays vertical and gamepad-operable.

## Migration Plan

1. Add rounded geometry and restyle arcade button/panel states.
2. Add palms and sun tweaks to the backdrop; restyle the title.
3. Replace the difficulty dropdown with segments.
4. Extend smoke checks and run both suites plus `openspec validate`.
