# Tasks

## 1. Rigged assets

- [x] 1.1 Add a runtime skeleton/rig for the three rider models; verify each loads with a hull bone and an animatable rider bone.
- [x] 1.2 Keep size, base offset and yaw alignment; verify the existing model-attachment and yaw smoke checks pass.

## 2. Animation

- [x] 2.1 Add clock-driven rider upper-body tilt (lean/steer plus subtle idle) for match riders; verify animation freezes when the simulation clock stops and the hull bone stays at rest.
- [x] 2.2 Show the same rigged rider idle in the selection preview; verify preview rigs animate while open and stop when closed.
- [x] 2.3 Keep collision shapes code-owned and unmoved; verify a headless collider-consistency check passes.

## 3. Verification

- [x] 3.1 Extend smoke checks for skeletons, bone-index range, tilt direction, frozen clock and collider consistency; verify `tests/smoke.gd` reports OK.
- [x] 3.2 Run both smoke suites and `openspec validate rig-watercraft-models --strict`; verify all commands exit zero.