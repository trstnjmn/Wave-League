# Design

## Context

See `proposal.md` for motivation. Menus are procedural `CanvasLayer`s with `PROCESS_MODE_ALWAYS`, layers 20–50, `WlI18n` strings, the Blueprint theme in `src/ui/theme/` and signal-based transitions through `GameRoot`. Existing guardrails require focus release on hide and explicit `get_tree().paused` resets.

## Goals / Non-Goals

**Goals:** one navigation contract, consistent focus presentation and clean transitions, with a mid-1990s Wave Race 64 arcade look applied to **all menus and UI** through the shared theme components.

**Non-Goals:** a new design language, new menu screens, gameplay changes, or replacing the theme files.

## Decisions

1. **Navigation contract as a shared helper used by all menus.** Alternative: per-menu fixes; rejected because the inconsistency is structural.
2. **Back target recorded when a menu opens.** Alternative: hardcoded returns; rejected because options and selection screens have multiple callers.
3. **Mid-90s arcade styling lives in the shared theme**: `WlFrameStyle` gains gradient fills, rounded-chunky corners and hard shadows; `WlButton`/`WlPanel` switch to hot pink + yellow accents; `BlueprintBackdrop` gains the sunset/sun/palm/scanline variant. Every menu inherits it without per-screen copies. No "1996" sticker.
4. **No new layers**; the existing 20–50 order stays authoritative.
5. **Wave wipe is reused** for transitions, no separate animation system.
6. **Document the new UI direction in `docs/DESIGN_SYSTEM.md`** so the arcade look is a shared convention rather than ad hoc values; blueprint geometry remains for HUD data readouts.

## Risks / Trade-offs

- [A shared helper touches many UI files] → Keep the change scoped to navigation plumbing and theme usage, then run the full smoke suite.
- [Motion polish can mask focus bugs] → Assert focus release and single-active-menu behavior in headless checks.
- [Arcade styling can leak into HUD data readouts] → Apply the new style in the shared menu theme; keep radar/gauge geometry and data colors as they are.

## Migration Plan

1. Introduce the navigation helper and back-target tracking.
2. Migrate menus one at a time with smoke checks after each.
3. Apply visual refresh with theme components.
4. Run `openspec validate` and both suites.

## Open Questions

None that affect these specs.
