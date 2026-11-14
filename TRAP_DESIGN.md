# Phase 5 traps implemented

All hazards use scripts/memory/hazard.gd (Area3D) and the existing player/audio.
They are nonlethal. None is a random death, a required sacrifice or an item sink.
Normal movement restores on leaving; marked side controls give persistent safety.
They occupy optional margins, preserving the main restoration path.

| ID/location | Trigger and warning | Consequence | Countermeasure / purpose |
| --- | --- | --- | --- |
| glass, 102 back-left (2.9,-22.7) | Enter the amber floor zone while uncleared; elevated GLASS sign warns in advance | Short noise stream, caption, walking/running temporarily reduced to 1.1 m/s | Use clear-glass control from edge or go around bench. Teaches noisy maintenance debris; no enemy alert is claimed. |
| shelf, 102 right (6.8,-18.8) | Approach unbraced support; LOOSE SHELF sign and raised shelf visible | Shelf visibly drops over 0.7 s, sound and disrupted footing | Brace from safe side before approaching, or leave its optional zone. Bracing suppresses subsequent activation. Fallen visual has no collision that could pin the player. |
| wire, lower plant left aisle (-2.8,-37) | Enter only after SERVICE power is restored and before lamp spur isolation; warning names damaged spur and cutoff | Startle/noise and temporary movement slowdown, representing a nonfatal contact/flinch | Use marked cutoff at ramp corner, or keep to the center aisle. Isolation is local: recorder SERVICE still works. |

Activation, cleared/braced/isolated states are checkpointed. A saved event does
not cause a trap to fire just because the scene loads. Unmitigated physical
hazards can respond to a fresh entry; mitigation prevents the corresponding
trigger. Warning markers are prototypes; no damage/health or instant-death
system was added. Audio is reused temporary material, not finished glass or
shock recordings. No recurring threat AI exists to hear these noises.

Tests walk into all three zones, clear glass, brace and retread the shelf zone,
isolate and retread the electrical zone, and reload countermeasure state.
Human warning recognition and broader accessibility require player testing.
