# Phase 6.5 — authored events

The data catalogue is scripts/atmosphere/scare_catalog.gd. ScareDirector owns
eligibility, priority, consumed history and cancellation; ScareEffects owns sound
and reversible visual changes. Ambience and threat presentation have separate owners.

## Event catalogue

All zones are spheres in existing world metres. All events are one-time per visit,
including interrupted events, saved under optional version-1 `scares` booleans.
Higher priority wins; ties retain catalogue order. Discovery must already exist;
events are not scheduled to interrupt the discovery inspection.

| ID | Required existing fact | Trigger centre / radius | Effect and source | Priority |
| --- | --- | --- | --- | ---: |
| drawing_pass | Drawing collected | (0,0,-11) / 2.5 | Slow dip of corridor light behind player + creak at (0,2.7,-9) | 1 |
| staff_return | Staff photograph read | (0,0,-10) / 2 | Small impact back toward reception (3,1.6,3.8) | 2 |
| occupied_wall | Storage-coded rent receipts read | (-6,0,-20) / 2.8 | Three muffled knocks near annex wall (-8.7,1.3,-23) | 3 |
| apartment_settles | Walker inspected | (-4.5,0,-19.5) / 2.4 | Domestic object shift inside 101 (-7,1,-23) | 2 |
| empty_room_steps | Drawing comparison B earned | (-5.5,0,-21) / 2.2 | Thin scuffs in empty part of 101 (-7.5,.2,-23), stop when player stops | 3 |
| sealed_door | Acceptance/bypass record read | (0,0,-14) / 2.2 | 103 mesh flexes 0.045 radians and returns; creak at actual sealed door | 4 |
| intercom_break | Historical replay inspected | (0,0,-12) / 2.2 | Brief static from actual intercom (1,1.6,-16) | 3 |
| trace_pipes | Occupied-call trace read | (0,0,-24) / 2 | Pipe resonance at upper SERVICE boundary (1.3,1,-25) | 4 |
| service_shadow | SERVICE restored | (0,0,-22) / 2.2 | Floor shadow crosses junction for <1.5 seconds; quiet shift | 5 |
| record_silence | Uncut transcript unlocked/read | (0,0,-23) / 2 | Short intercom static, then subdued ambience | 6 |
| west_echo | SERVICE restored | (-5.5,0,-23.5) / 1.8 | Knock beyond west approach (-8,1,-26); no gate release | 5 |

The drawing light dip also requires the camera to face away from the source
(forward dot source direction < .25). It is a single smooth 3-second dip, not a
rapid strobe. Door movement returns over four seconds. All visual changes are
restored immediately on interruption. Reduced disturbances suppress all three
visual effects while retaining their sounds and history rules.

## Global contract

- Initial cooldown 18 seconds; post-event cooldown 38 seconds; resume grace 4 seconds.
- Maximum event duration 4 seconds; subsequent quiet period 7 seconds.
- No active threat encounter, attack, investigation or search. Only dormant or
  cooldown actor states with expired actor grace are eligible.
- No safe branches, inspection/menu, capture state, active HUD notice or historical
  WarningAudio playback. Moving more than radius + 4 metres from the trigger cancels.
- Existing input, physics, objectives, colliders, clues and damage rules are not owned
  by atmosphere. No teleportation or AI hearing stimulus is generated.
- Consumed state is written when a beat begins; retry/reload never resumes a half
  animation or queues a backlog. Missing `scares` in older saves is accepted.
- Runtime debug_history retains 64 results; ATMOSPHERE_EVENT logs start/cancel/end.

The lower SERVICE room remains exempt even though trace/record are discovered
there: their effects wait until the return to the upper boundary. Annex receipt
knocks wait for the player to leave the safe annex. The Round's heavy spatial
footsteps/state cues remain distinct from thin domestic scuffs; misdirection only
occurs outside genuine threat activity.

## Validation scope

55 focused runtime assertions exercise all 11 trigger/cleanup pairs, look-away
trigger, mute, zones, discovery gating, priority, safety, pause, shadow lifetime,
movement-linked scuffs, persistence and threat cancellation. Rendered fixtures
capture corridor dip and SERVICE shadow. Real full-route regression still earns
A–E and reaches west approach. Fixtures use explicit state/position arrangements;
they do not prove that every optional scare is encountered in a human playthrough.
Balance, audibility and emotional effect require listening and playtesting.
