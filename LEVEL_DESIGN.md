# Phase 5 layout addition

RememberingCourt inherits the full Phase 4 layout. The cleared west/rear opening
from 101 now reaches 101A (x=-13..-9, z=-24..-17). Its cupboard is moved aside at
level construction; this is a fixed edition layout, not a live supernatural move.
A narrow sill/window, red pot, bed and photograph give the extra window physical
context. The annex's inspection light is a current clearance provision. It does
not energize the historic occupied-call circuit or invalidate the safe-room rule.

New evidence is placed at reception (staff photo), 101 (walker), 102 (maintenance
record), corridor (intercom buffer), and plant room (trace/recorder). Hazards use
optional storage margins and the plant side aisle, leaving the main route intact.
The existing west gate and ending boundary remain unchanged.

Historical Phase 4 layout below.

# Phase 4 implemented level

Build 0.4.0-phase4. Main scene: scenes/court/MarigoldCourt.tscn.
An inherited Reception scene preserves the original vertical slice. The original
Reception.tscn can still be run and its original regression remains passing.

| Area | Implemented purpose and identity | Connections |
| --- | --- | --- |
| Reception | Existing desk, seating, board, torch, drawing, recorded warning and warm practical lights | Original door to original corridor |
| Corridor and junction | Original handrail continues to a lit numbered junction; sealed 103 remains unavailable | West 101, east 102, north locked service access |
| 101 | Bed, chair, table, cupboard, handwritten note, photograph proxy and service-link tool | Junction and west escape approach |
| 102/storage | Workbench and labeled fuse; utility lighting | Junction |
| Lower maintenance | Colliding sloped ramp descends 2 m to plant room; generator, warning, component panel and selector | Service-key barrier to junction |
| West approach | Distinct gate and exit signage; access lock released by SERVICE | Through 101; final manual gate remains blocked |

Player keeps the Phase 3 capsule, 1.62 m eye height, 75-degree FOV, 2.5 m
interaction reach and walk/run speeds. The expanded playable area spans roughly
x=-9..8 and z=-41..5. Tests walked through the portals, ramp, rooms and return
route using collision-driven movement. No chase fairness or staircase support
is claimed. The ramp is the current service access instead of a modeled stair.

The photograph is Mina's copy of a neighbor photograph, represented by a labeled
proxy with an inspection description. Her cupboard key is a practical duplicate;
the original 101A evidence/key arrangement is reserved for later mystery work.
No original paper changes or future-predicting voice was added. This is not the
full 101A revelation. Architectural/photo/prop detail needs Phase 7 replacement.

Current lighting uses existing warm reception lights and local room fixtures.
The plant SERVICE light changes intensity on restoration. Existing ambient and
interaction audio is reused; room-specific positional sound is not yet authored.
Maintenance/escape locks currently retract collision proxies when authorized;
the existing reception door retains its open/close animation. Richer door art,
a modeled intercom faceplate and dense apartment dressing remain incomplete.
