# Phase 6 completion report

2026-11-10. Build 0.6.0-phase6. Godot 4.7.2.stable.official.ed1daf0bf,
GDScript, Compatibility renderer. Phase 6 implementation and the documented
native/headless checks are complete. Production art/audio and platform/human
validation remain incomplete as listed below. No Phase 7 or ending work started.

## Threat and story

The Round is the story bible's bounded evacuation imprint. Its faceless coat and
raised directing arm repeat an unsafe procedure, rather than introducing another
monster backstory. Reception's existing historical warning foreshadows it; the
first full sighting holds at the far junction. No story bible, Tara drawing,
Tara's request or Anika's established connection was rewritten.

Dormant, listening, investigating, searching, pursuing, lost and cooldown states
are implemented in a reusable actor. Sight uses radius, cone, physical occlusion
and sustained confirmation. Hearing chooses explicit sound-source positions;
lost pursuit retains only the last observed point. Investigation/search expires.
Normal/cooldown movement never teleports the actor onto the player.

The existing architecture had no navigation mesh. A 13-point AStar3D circuit,
12 capsule-swept connections and actual collision movement cover the corridor,
101 front approach and storage aisles. All 12 edges are accepted; runtime tests
physically traverse the storage doorway and cross-court route into 101.

## Noise and survival

A bounded, decaying NoiseBus carries position/type/intensity/radius/lifetime and
investigate intent. Actual unmitigated glass and shelf triggers alert the actor;
cleared/braced hazards stop publishing. Running, crank signals, the animated
door and successful generator relay also emit selected stimuli. Ordinary audio,
UI, intercom and archive speech do not. Electrical hazard noise is non-alerting.
Generator startup pulses repeat every three seconds until heard, with a spatial
relay proxy reusing the existing door WAV. Vibration follows the SERVICE conduit
and investigates the
reachable upper boundary, preserving lower-room safety.

Players can outrun the 3.1 m/s pursuit at 4.3 m/s, break sight with walls/doorways,
hide quietly in the annex, avoid or mitigate hazards, and use protected branches.
Reception, annex and lower SERVICE remain safe. Reading/menu freezes threat and
noise time, with resume grace. Capture requires a visible, audible 1.2 s reach
warning within 1.05 m; moving out of reach cancels it. Sustained contact opens
an explicit retry menu using the existing checkpoint. Collected evidence and
components are retained. Version-1 saves without threat history still load.

## Directed encounters and feedback

- A: distant first sighting after reception prerequisites, four seconds grace.
- B: actual hearing/investigation teaches avoidable player-created noise.
- C: confirmed corridor sight starts pursuit and explains retreat options.
- D: SERVICE restoration causes investigation above the protected maintenance ramp.
- E: return after D and drawing comparison B expands patrol stops into apartment
  approaches; the learned detection/survival rules do not change.

Flags save each first occurrence and its resolution/supersession. Reload resolves
transient encounters, resets the actor to the far junction and grants eight seconds
of retry grace. Seven state cues and separate spatial footsteps are implemented
with newly synthesized temporary audio; captions communicate the rules. Prototype
boundary signs are on side walls to preserve the first sightline.

## Reused systems and focused changes

ThreatCourt inherits RememberingCourt, MarigoldCourt and Reception. Existing
movement/look, ray interaction, inspections, drawing comparisons, court inventory,
restoration puzzle, torch, HUD/audio and save architecture are reused. No duplicate
player, inventory or power controller. Existing scripts gain only the hazard noise
signal, optional threat-save validation and capture resume guard. New flow owns
the generator hook and scene restart. Source preservation hashes show the legacy
scenes, controller, narrative docs, drawing, power puzzle and original regression
suites unchanged. All 47 protected reference files retain their baseline hashes.

Files created/modified, including UID/import sidecars and evidence, are enumerated
in **qa/phase6/FILES_CHANGED.md**; source hashes in **SOURCE_HASHES.json**. Main
additions are two threat scenes, five scripts in scripts/threat/, eight temporary
WAVs, three QA scripts, four design docs and this report. Existing project/export
settings, building_memory.gd, checkpoint.gd, slice_hud.gd, README, progress, known
issues, changelog and local ignore rules are updated.

## Tests and exact outcomes

| Scenario | Checks passed | Failures | Evidence |
| --- | ---: | ---: | --- |
| Phase 3 original slice, headless | 45 | 0 | qa/phase6/regression-phase3.log |
| Phase 4 court/generator, headless | 69 | 0 | qa/phase6/regression-phase4.log |
| Phase 5 drawing/hazards/older saves, headless | 128 | 0 | qa/phase6/regression-phase5.log |
| Phase 5 rendered native regression incl. mouse | 129 | 0 | qa/phase6/regression-phase5-native.log |
| Focused AI and hazard integration, headless | 77 | 0 | qa/phase6/ai-headless-final.log |
| Focused AI and hazard integration, native | 77 | 0 | qa/phase6/ai-native-final.log |
| Threat-enabled reception-to-west-approach, headless | 88 | 0 | qa/phase6/progression-headless-final.log |
| Same full survival route, rendered native | 88 | 0 | qa/phase6/progression-native-final.log |
| Isolated exported resource pack / native-engine smoke | 10 | 0 | qa/phase6/pack-final.log |

All nine final processes returned exit 0. AI tests cover inactivity/activation,
noise range/threshold/decay/expiry/ignored types, real hazard body-entry, occlusion,
cone/range, actual path traversal, search, pursuit, loss, cooldown, safe hiding,
physical escape, inspection pause/grace, warned attack cancellation, capture,
retry and saved history. Full survival actually earns A-E, drawing stages and
power/components through movement and ray/E interactions without disabling AI,
then reaches the escape approach and checks old/new checkpoint restoration.
Controlled perception/attack fixtures reposition actors to isolate conditions;
the full survival route does not teleport the player or disable the threat.

Native tests rendered OpenGL 3.3 on the available NVIDIA RTX 3050. Eight captures
under qa/phase6/captures include the first sighting, pursuit, reach warning,
retry panel, safe annex, maintenance and both drawing interpretations. Visual
review confirmed the coat silhouette, readable retry panel and side-wall boundary
hint. Existing distant evidence labels still overlap at some angles; final art
and signage readability remain production work.

`45/69` was investigated: it is 45 passing Phase 3 assertions and 69 passing
Phase 4 assertions, each with zero failures. Headless mouse capture was explicitly
not run, not an assertion failure. Native Phase 5 now exercises mouse look.
qa/phase6/REGRESSION_AUDIT.md explains historical count differences and failed
intermediate trials. regression-checks.json lists every passed/failed/skipped
check. The initial AI-agnostic trap-trip route was captured; the successful
survival route uses countermeasures, while the old scene still passes its
unchanged deliberate trap-trip checks.

Web single-threaded packaging succeeds with matching templates. An isolated pack
probe exposed eight omitted script-preload resources. Both presets now select
resources explicitly, including the pre-existing hazard script and new state
cues. The corrected pack instantiates ThreatCourt in a native engine without
falling back to project source. This is packaging/resource validation, not browser
runtime or a packaged Windows validation. Final logs retain the environmental
certificate-store access warning; no final gameplay/script/resource errors.

## Reproduce

From enhanced-edition/, set an isolated profile (tests enforce this substring):

```powershell
$phaseGodot = 'C:\Users\prana\Downloads\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe'
$env:APPDATA = "$PWD/qa/phase6/audit/phase-3/retest-profile"
$env:LOCALAPPDATA = "$PWD/qa/phase6/retest-local"
& $phaseGodot --headless --fixed-fps 60 --path . --script res://tests/threat_runtime.gd
& $phaseGodot --headless --fixed-fps 60 --path . --script res://tests/threat_progression.gd
# Omit --headless for actual native rendering. Optional screenshot destination:
$env:TMTD_QA_CAPTURE = "$PWD/qa/phase6/captures"
```

Legacy scripts: tests/slice_runtime.gd, court_runtime.gd and memory_runtime.gd.
Each suite deliberately resets its isolated test checkpoint. Do not use real saves.

## Remaining limits and next phase

No critical blocker found on the exercised routes. There is no claim of universal
bug freedom, a proven horror experience or complete game. Round is unrigged proxy
geometry and temporary audio; no listening, human playtest, broad exploration
balance or target performance profiling was performed. Hiding uses safe branches
and real occlusion rather than a dedicated hide UI. Graph bounds are deliberate.
Actual browser pointer lock/audio/persistence remain unvalidated; matching Windows
templates are unavailable, so a packaged Windows build was not tested. The manual
west release, accountability ending and complete final sequence remain unfinished.

Phases 3-5 remain functional in their original scenes and in the tested integrated
route. All work remained in enhanced-edition/; no reference/deployment changes or
original source recovery were attempted. Next requested phase: **Phase 7 -
production visual, animation, lighting and audio polish**, retaining clue content,
warning timing, stable safe boundaries and the existing gameplay contracts.
Phase 7 has not started.
