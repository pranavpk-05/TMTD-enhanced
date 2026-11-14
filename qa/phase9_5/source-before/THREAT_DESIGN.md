# Phase 6: the Round

Build 0.6.0-phase6. The initial rules in this document were written before AI
implementation. This revision describes the implemented and exercised rules.

Designer truth comes from STORY_BIBLE.md and CHARACTER_DESIGN.md: the Round is a
bounded imprint of the last evacuation procedure. It is neither Tara nor a new
killer, and its directing gesture is not trustworthy evacuation advice. A dark,
faceless inspection coat, a level head and one extended arm make a consistent
silhouette. Repeated inspection steps suggest procedure rather than predation.
The primitives and synthesized cues are temporary production assets.

The existing reception warning and historical intercom foreshadow its procedure.
First sighting occurs at a distance beyond the apartment junction; it remains
still for four seconds. Understanding its constrained route, selective hearing
and inability to cross isolated branches should turn uncertainty into decisions.
No new explanation of Tara, Anika or the drawing is introduced. The central
incident, Tara's request and Anika's accountability remain unchanged.

| Rule | Implemented value / consequence |
| --- | --- |
| Sight | 10 m, 140-degree horizontal cone, solid-world ray to camera; 0.6 s sustained confirmation at 5 Hz |
| Hearing | Event-specific radius capped at 30 m, minimum current strength 0.25; ordinary walls reduce radius to 55% |
| Movement | Investigate 1.4 m/s, pursue 3.1 m/s; player normally walks 2.7 and runs 4.3 |
| Attack | Within 1.05 m, fresh sight, no grace; cue/caption then 1.2 s continuous reach. Moving away or breaking sight cancels it |
| Lost sight | After more than 0.8 s, retain last observation; no live player tracking through walls |
| Search / recovery | 3 s turn-and-listen search, 1.5-2 s lost phase, 6 s cooldown; capture uses 8 s cooldown |
| Inspection | Movement, AI decisions, contact timer and noise clock freeze; closing a modal gives 0.8 s grace |
| Failure | Explicit Reload/New visit menu, no dismiss-to-escape exploit; evidence and components remain in checkpoint |
| Reload | Player returns to reception; activated threat returns to far junction in cooldown with eight seconds grace |

Protected branches are reception (z > -7.7), the annex (x < -8.9), and lower
SERVICE (z < -24.5). The movement graph excludes all three. These are stable
rules, not safe rooms secretly revoked during escalation. Quiet concealment also
works through actual occlusion; there is no separate hide button or wardrobe UI.
The annex is the designated recovery/hiding location. It has real access through
101 and retains the Phase 5 lighting and evidence.

The Round walks physically along a finite circuit graph. No encounter teleports
it to the player. On reload only, both actors reset to documented safe positions.
No adaptive director, random spawns, invisible guilt detection, combat, health
attrition or finished death animation is implemented. The graph bounds this
imprint's route; it is not general-purpose navigation through every room corner.

Survival route tested: take reception evidence, run past the junction into 101,
hide in the annex, obtain parts, brace the shelf and clear glass before risky
approach, restore SERVICE, use the lower protected branch, return past the Round
to the west approach. The old regression that deliberately trips both traps and
continues slowly can be captured; it is not a survival strategy. Human warning
recognition, emotional effect and balance across exploration styles need playtests.
