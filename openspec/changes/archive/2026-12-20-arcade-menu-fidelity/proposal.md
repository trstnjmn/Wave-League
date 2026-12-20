# Proposal

## Why

The shipped mid-90s arcade theme does not match the approved mockup: frames are octagonal instead of rounded-chunky, focus/selected states stay cyan instead of hot pink with yellow glow, the title is white instead of yellow with pink outline, palm silhouettes are missing and the difficulty control is a stock dropdown instead of colored segments.

## What Changes

- Draw arcade frames with rounded corners (not chamfered octagons), hard shadow, gradient fill, thick yellow/pink outline and inner highlight.
- Make focus and selected states unmistakably hot pink with yellow glow; give the main-menu title yellow fill with pink outline and blue shadow.
- Add palm silhouettes, a brighter striped sun, checkerboard band and visible scanlines to the arcade backdrop.
- Replace the stock difficulty dropdown with segmented arcade buttons in the main menu.
- Keep navigation, back targets, wave-wipe transitions and all behavior from `redesign-menu-navigation`.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `ui-shell`: tighten the mid-90s arcade UI requirement with the concrete visual details above.

## Impact

- Files: `src/ui/theme/wl_frame_style.gd`, `src/ui/theme/wl_button.gd`, `src/ui/theme/wl_panel.gd`, `src/ui/theme/blueprint_backdrop.gd`, `src/ui/main_menu.gd`, `tests/smoke.gd`.
- No gameplay, physics, audio or settings-storage changes.
