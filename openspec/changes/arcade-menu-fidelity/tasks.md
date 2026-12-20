# Tasks

## 1. Arcade geometry and colors

- [x] 1.1 Add rounded-corner geometry to `WlFrameStyle` and use it for arcade panels/buttons; verify a headless check sees rounded frames with hard shadows.
- [x] 1.2 Make selected/focused buttons hot pink with yellow border and glow; verify the style overrides.
- [x] 1.3 Give the main-menu title yellow fill, pink outline and blue shadow; verify the overrides.

## 2. Backdrop and controls

- [x] 2.1 Draw palm silhouettes, a brighter sun, wave bands, checker strip and scanlines in the arcade backdrop; verify headless draw checks.
- [x] 2.2 Replace the main-menu difficulty dropdown with three arcade segments bound to the active mode; verify selection still persists per mode.
- [x] 2.3 Keep MenuNavigation, back targets, wave wipe and classic gamepad behavior unchanged; verify existing navigation checks.

## 3. Verification

- [x] 3.1 Extend smoke checks for rounded frames, pink focus, title colors, backdrop details and segmented difficulty; verify both suites report OK.
- [x] 3.2 Run `openspec validate arcade-menu-fidelity --strict`; verify it passes.
