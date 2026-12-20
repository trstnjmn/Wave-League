# Proposal

## Why

Menu flows grew feature by feature: main menu, mode select, multiplayer setup, watercraft selection, pause, options, results and update dialog each handle focus, back and transitions slightly differently. The player wants a general overhaul that makes navigation consistent and gives the whole UI a mid-1990s Wave Race 64 arcade look.

## What Changes

- Define one navigation model for all menus: same accept/back actions, focus highlighting, back target and transition timing.
- Restyle **all menus and UI** centrally in the theme components: sunset gradient at the backdrop, striped sun, palm silhouettes, chunky beveled buttons with hard shadows, CRT scanlines, hot pink and yellow accents. No year sticker.
- Keep blueprint geometry where it carries data (radar, HUD readouts), but replace thin 1px menu frames with the chunky arcade framing.
- Keep every existing screen reachable and every existing signal contract intact.
- Reuse the existing wave wipe for menu transitions.
- Add smoke checks for navigation parity, focus and the shared arcade styling.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `ui-shell`: a unified navigation model requirement is added; the visual direction requirement is rewritten for the mid-90s arcade look; transition requirements are tightened.

## Impact

- Files: `src/ui/*.gd`, `src/ui/theme/*`, `src/game/game_root.gd`, `tests/smoke.gd`, `tests/split_screen_smoke.gd`, `docs/DESIGN_SYSTEM.md` (mid-90s arcade UI as the new shared direction).
- No gameplay, physics, audio or settings-storage changes.
