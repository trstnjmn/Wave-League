# Design

## Context

See `proposal.md` for motivation. `ModelLoader.attach` loads authored `.glb` riders with explicit size and base offset into procedural holders; `JetSki._build_rider()` currently builds a procedural rider pivot with separate limb/helmet nodes, and `AnimalRig` provides two-bone fluke rigs for whale/dolphin gimmicks. `WatercraftPreview` puts the three rider models in its own 3D world with animated water.

## Goals / Non-Goals

**Goals:** a runtime skeleton per rider model, clock-driven rider-tilt animation in match and preview, colliders that stay code-owned and unmoved.

**Non-Goals:** animating the watercraft hull or animal bodies (no swim, no tail beat), landing/capsize reaction poses on the vehicle, new rider characters, or changing wave/ball physics.

## Decisions

1. **Runtime rigging via the `AnimalRig` pattern** in a new shared `RiderRig` script: bone weights derived from mesh geometry, `.glb` files untouched. The open question "baked into .glb vs code-driven" is resolved toward code-driven.
2. **Two bones only (`Hull`, `Rider`)** and only the Rider bone is posed; the hull stays at rest so the watercraft never animates. Weights use a smooth band over the rider's upper region so the deck/hull vertices stay rigid.
3. **Bone-space signs follow the mirrored procedural convention**: the model hangs under the visual root with `WATERCRAFT_MODEL_YAW = PI`, so bone rotations appear sign-inverted in world space; the rig applies the mirrored sign of the procedural rider pivot to make the lean read correctly.
4. **Four bone slots per vertex** are mandatory: Godot 4.8 `add_surface_from_arrays` rejects other widths; the unused slots stay dummy (`Hull`, weight 0) so no bone index ever leaves the skeleton's range (out-of-range indices made the skinned mesh vanish).
5. **Animation driven from the simulation clock**, matching the deterministic-simulation guardrail. Alternative: `AnimationPlayer` on wall time; rejected.
6. **Preview reuses the same `RiderRig` script**, driven by the preview clock that stops with the viewport.
7. **Collision shapes stay code-owned** and are excluded from the animation; no collider changes.

## Risks / Trade-offs

- [Skinned mesh rendering depends on valid bone indices] → Smoke check asserts max bone index < bone count for every variant.
- [Rider tilt could tear at the weight band] → band kept narrow above the deck; hull vertices fully rigid.
- [Extra animation cost in split screen] → Gate preview animation to its viewport and keep match animation on the shared clock.

## Migration Plan

1. Add `RiderRig` and rig each attached model after `ModelLoader.attach`.
2. Drive rider-tilt from `simulation_time` in match and from the preview clock in the selection screen.
3. Add smoke checks for skeleton, bone-index range, frozen clock, lean direction and collider consistency.
4. Run `openspec validate` and both suites.

## Open Questions

- None (scope narrowed by the player: only the rider's head/upper-body tilt animates).