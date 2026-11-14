# Phase 6 AI architecture

ThreatCourt.tscn inherits RememberingCourt -> MarigoldCourt -> Reception.
The previous scenes, controller, torch, interaction ray, drawing, progression and
power puzzle remain intact. There are no new autoloads or native extensions.

| Owner | Responsibility |
| --- | --- |
| scripts/threat/threat_flow.gd | Existing flow subclass; observes successful generator transition; restart returns to ThreatCourt |
| encounter_director.gd | A-E milestone triggers, safe-zone policy, noise wiring, HUD/audio feedback, capture/retry and saved history |
| round.gd / Round.tscn | CharacterBody3D state machine, bounded perception, contact windup, physical movement, visual and two spatial audio players |
| route_graph.gd | AStar3D, 13 fixed route points, 12 capsule-swept bidirectional edges and bounded local approach |
| noise_bus.gd | Scene-local event publication, 32-event bounded buffer, selective stimulus data, decay and pruning |

States and transitions:

- dormant: invisible, no movement/perception. Existing reception event plus entry
  beyond z=-8 activates first sighting.
- listening: waits, then follows fixed circuit stops (initial nodes 2/4; after E,
  also nodes 6/9). Fresh relevant noise selects its physical source.
- investigating: path toward the heard source or patrol point, up to eight
  seconds. Arrival or timeout starts searching.
- searching: turns for three seconds. Confirmed visible player can start pursuit.
- pursuing: goal updates only on successful sight checks. Losing sight for >0.8 s
  starts lost; contact requires the warned 1.2-second continuous reach.
- lost: moves toward last known point for two seconds after pursuit, or 1.5 after
  search, then cooldown. A fresh valid observation may reacquire the player.
- cooldown: six seconds without hearing/detection, then listening. A checkpoint
  reset or capture uses eight seconds. No relocation during cooldown.

Senses run at most five times per second, route recomputation twice per second.
Physics moves one actor each tick. LOS uses mask 1, excluding the threat; visual
confirmation uses range and front cone. Threat body layer 4 is separate from
world/inspection layers 1/2. It does not physically pin the player. Real contact
failure uses range and sight rather than a damaging physics collision.

No existing navigation mesh exists to reuse. The graph follows the actual open
corridor, 101 front access and 102 aisles. Every edge is accepted only after a
capsule motion sweep against the furnished world; startup reports rejected edges.
Pathfinding uses nearest reachable graph points plus a collision-clear final
segment inside the allowed route. Out-of-route sources project to its boundary.
Tests exercise all graph connections and physical traversal into 102 and 101;
this is not a claim of a baked navigation mesh or universal room navigation.

Checkpoint schema remains version 1. Optional `threat` maps encounter IDs and
`*_resolved` to booleans. Old saves without it load. Position, partial detection,
attack timers and buffered noise are transient. Reload resolves triggered beats,
restores the actor at the far junction and gives safe entry/grace. Powered legacy
saves schedule the maintenance relay after activation. Persisted court/memory
state keeps all existing validation rules. Corrupt saves are still preserved.

Focused integration changes: one hazard-noise signal in building_memory.gd,
optional boolean validation in checkpoint.gd, and a can_resume guard in the
existing HUD. The ray, player, torch, power puzzle and Phase 5 artwork are reused.
Both export presets use selected resources and explicitly include script-only
hazard/audio dependencies; a standalone packed-resource smoke check validates it.
