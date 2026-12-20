# Tasks

## 1. Navigation contract

- [x] 1.1 Add the shared navigation helper with accept/back actions and back-target tracking; verify each menu can name its back target.
- [x] 1.2 Migrate all menus to the helper; verify accept and back work identically with keyboard, mouse and gamepad.

## 2. Focus and transitions

- [x] 2.1 Unify focus highlighting and release on hide; verify hidden menus keep neither focus nor input.
- [x] 2.2 Ensure transitions never leave two menus visible or input-active; verify with a headless check.
- [x] 2.3 Verify locale refresh after navigation; verify all screens use the current language.

## 3. Visual refresh and verification

- [x] 3.1 Apply the mid-90s arcade look centrally in the theme components (chunky frames, sunset backdrop, scanlines, no year sticker); verify `docs/DESIGN_SYSTEM.md` documents the new direction.
- [x] 3.2 Run both smoke suites and `openspec validate redesign-menu-navigation --strict`; verify all commands exit zero.
