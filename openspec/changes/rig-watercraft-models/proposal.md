# Proposal

## Why

The three authored watercraft rider models (dolphin, jet-ski rider, shark) are static meshes: rider lean and steering are procedural node transforms, and the models themselves have no skeleton or animation. The player wants the riders visibly leaning on the watercraft - but only the rider, not the watercraft.

## What Changes

- Provide a runtime skeleton/rig for each of the three rider models (code-driven, `.glb` files untouched).
- Animate only the rider's upper-body/head tilt (lean, steer and a subtle idle); the watercraft hull and animal bodies stay unanimated.
- Drive all animation from the shared simulation clock, not wall time.
- Keep collision shapes code-owned and untouched by the animation.
- Show the same rider idle animation in the watercraft selection 3D preview as well as in the match.
- Keep `.tscn` files minimal; no authored `.glb` variants are needed.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `jet-ski-control`: rider animation requirement is extended to rigged models; a rigging/collision requirement is added.
- `watercraft-selection`: an animated-preview requirement is added.

## Impact

- Files: `src/jetski/rider_rig.gd` (new), `src/jetski/jet_ski.gd`, `src/ui/watercraft_preview.gd`, `tests/smoke.gd`, `openspec/specs/*` via sync.