# Tasks

## 1. Event lifecycle

- [x] 1.1 Add a simulation-clock-driven randomized appear/strike/dive state machine; verify a seeded headless check produces a full event.
- [x] 1.2 Enable the collider only while surfaced and hide the dolphin after diving; verify collider and visibility checks pass.

## 2. Ball strikes

- [x] 2.1 Apply 2–3 impulses to the ball through physical contact with a short cooldown; verify the ball's velocity changes without a direct position set.
- [x] 2.2 Verify no goal is signalled by a strike and stats remain coherent; verify the ball-touched smoke checks still pass.

## 3. Toggle, reset and verification

- [x] 3.1 Stop the event immediately on toggle-off, clear it on reset and freeze the timer in the menu; verify the gimmick manager smoke checks pass.
- [x] 3.2 Extend `tests/smoke.gd` for appearance, strike count, dive and lifecycle; verify the suite reports OK.
- [x] 3.3 Run `openspec validate random-dolphin-ball-strikes --strict`; verify it passes.
