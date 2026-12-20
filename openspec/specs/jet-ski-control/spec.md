# jet-ski-control Specification

## Purpose

Defines how a player controls a watercraft on and above the wave field, including boost, jumps, air control and the distinct watercraft variants.

## Requirements

### Requirement: Throttle and reverse
The watercraft MUST support forward throttle, braking and reverse, with steering that carves turns using roll lean and lateral grip.

#### Scenario: Carving a turn
- **WHEN** the player steers while applying throttle
- **THEN** the hull leans into the turn and follows a curved path with lateral grip

#### Scenario: Braking and reversing
- **WHEN** the player presses brake/reverse while moving forward
- **THEN** forward motion is reduced and the hull can travel backwards

### Requirement: Jump and air-jump
The watercraft SHALL allow a jump impulse and an additional air-jump charge when launching off a wave crest.

#### Scenario: Double jump off a crest
- **GIVEN** the watercraft leaves a wave crest with an air-jump charge
- **WHEN** the player presses jump again while airborne
- **THEN** a second upward impulse is applied

### Requirement: Airborne orientation control
While airborne the player MUST be able to control pitch, yaw and roll, and pitching up while boosting SHALL produce upward flight.

#### Scenario: Boost flight
- **GIVEN** the watercraft is airborne with boost available
- **WHEN** the player pitches up and holds boost
- **THEN** the watercraft gains altitude

#### Scenario: Landing recovery
- **WHEN** the watercraft lands heavily on the water
- **THEN** it briefly submerges, rebounds and rights itself

### Requirement: Regenerative boost
Boost MUST come from a regenerating tank of roughly three seconds of continuous burn and be refillable by boost pickups on the pitch.

#### Scenario: Tank depletion and regeneration
- **WHEN** boost is held continuously from a full tank
- **THEN** the tank empties in about three seconds and refills gradually when released

#### Scenario: Pickup refill
- **WHEN** the watercraft touches an active boost pad or buoy
- **THEN** the boost tank is refilled and the pickup enters a respawn cooldown

### Requirement: Watercraft variants
Three watercraft variants MUST be selectable, each with its own authored rider model and characteristic engine sound.

#### Scenario: Variant changes visuals and sound
- **WHEN** the selected watercraft variant changes
- **THEN** the rider model is swapped and the motor loop matches that variant

#### Scenario: Non-motor variants stay silent
- **GIVEN** a dolphin or shark rider variant is selected
- **WHEN** the match is running
- **THEN** no jet-ski motor loop plays for that hull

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
