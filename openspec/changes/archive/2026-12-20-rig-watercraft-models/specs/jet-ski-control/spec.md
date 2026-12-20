# Spec Delta

## MODIFIED Requirements

### Requirement: Rider animation
The rider MUST visibly lean into acceleration and turns through rigged animation driven by the shared simulation clock, while the watercraft hull and animal bodies stay unanimated.

#### Scenario: Rider leans into a turn
- **WHEN** the watercraft steers under throttle
- **THEN** the rider's upper body leans into the turn without separating from the hull

#### Scenario: Animation follows simulation time
- **WHEN** the simulation clock is stopped
- **THEN** rider animation does not advance with wall time

#### Scenario: Watercraft stays still
- **WHEN** the rider leans or steers
- **THEN** hull and animal geometry do not animate and the hull bone pose stays at rest

## ADDED Requirements

### Requirement: Rigged watercraft models
All three watercraft rider models MUST carry a runtime skeleton whose only animated part is the rider's upper body; the `.glb` assets stay untouched.

#### Scenario: Skeleton present
- **WHEN** any of the three rider models is loaded
- **THEN** a skeleton with a hull bone and an animatable rider bone is available

#### Scenario: Bone indices stay in range
- **WHEN** the skinned mesh is built
- **THEN** no bone index references a bone outside the skeleton

### Requirement: Collision stays in sync with rigged geometry
Collision shapes MUST follow rigged geometry or MUST exclude animated parts; shader-only vertex animation SHALL NOT be used as the sole motion source.

#### Scenario: Animated part excluded
- **WHEN** the animated rider part is not covered by a collider
- **THEN** that part does not create a mismatch between visible model and collision shape