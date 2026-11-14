# Phase 6.5 — Marigold Court ambience

Implemented in the existing ThreatCourt scene only. Godot 4.7.2 Compatibility;
no Phase 7, ending, navigation, evidence artwork or architecture replacement.

## Acoustic geography

| Area | Identity | Location rule / response |
| --- | --- | --- |
| Reception | Steady low electrical room tone | z > -7.7; protected retreat |
| Corridor | Lower structural resonance and air | Default outside room bounds |
| Apartment 101 | Thin domestic room resonance | x < -2.2, outside annex/service |
| Maintenance / storage | Higher mechanical vibration | z < -24.5 or x > 2.2 and z < -17 |
| Generator room | Mains harmonics over mechanical bed | z < -35; generator bed only after SERVICE power |
| Annex 101A | Air and low resonance; spatial window wind | x < -8.9 after reception check; protected retreat |

Rooms use existing coordinate boundaries; reception, annex and SERVICE safety
still comes exclusively from the unchanged ThreatDirector.is_safe(). Crossfades
move 12 dB/second. Inactive beds settle at -60 dB; active beds target -25 dB.
Generator-off room intentionally has little mechanical sound. Restoration adds
generator and underlying maintenance beds. Drawing stage C lowers the beds 3 dB;
investigation, searching and pursuit lower them 5 dB to leave real threat cues clear.
These are authored mix targets, not listening-approved loudness measurements.

One spatial detail emitter cycles pipes, creaks and object shifts with a fixed
28/35/42/49-second variation; first opportunity after 24 seconds. It only plays
within 14 metres, outside active authored scares, during dormant/cooldown states.
Its three fixed points are the corridor, storage and 101. No invisible doors are
opened and no unexplained noise is submitted to the AI hearing bus.

## Tension and relief

The environment establishes a low continuous baseline, then introduces short,
discovery-linked changes after the player has put away evidence. Events do not
replace subtitles or objectives. Existing notices and historical warning playback
take priority. At most one authored event runs for four seconds. A 38-second
cooldown follows every completion/cancellation, with seven seconds of subdued
ambience. Threat activity always interrupts ambient misdirection. The three safe
branches exclude authored scares but retain their room beds.

The original Phase 5 tag, photograph, shelf/hazards and drawing are unchanged.
No new deceased-resident speech or character history is asserted. The intercom
interruption contains static only, not a fabricated reply or new instruction.

## Presentation limits

Original synthesized WAVs establish functional sound layers; they need a human
headphone/speaker pass and may warrant later recording work. There is no new
traffic recording, voice performance, reverb simulation or wall transmission
model. Distance attenuation is implemented; walls do not automatically occlude
new sound sources. Low detail levels and bounded ranges are the current treatment.
The moving floor shadow is simple proxy geometry; door movement is subtle mesh
movement with the sealed collision/access unchanged. No full visual overhaul.
