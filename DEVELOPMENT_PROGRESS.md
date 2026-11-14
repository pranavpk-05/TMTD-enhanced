# Phase 9.5 - cinematic survival horror enhancement

0.9.5-phase9_5: original thematic adaptive score, darker practical lighting,
two staged silhouette reveals, preserved scare history and Round AI, clearer
component objectives and compact finale labels. Full legacy regressions and both
ending routes pass; score/reveals 42 headless/native, exported Web pack 29.
Local Web export created; Windows templates unavailable. Seven-area and torch/
reduced captures saved. Large native loading/gameplay stalls remain unresolved.
Human listening/playtesting and HTTPS browser acceptance remain outstanding.
See PHASE9_5_REPORT.md and qa/phase9_5/RELEASE_TEST_STEPS.md. No deployment.

---

# Phase 9 - soundtrack and psychological scares (resumed)

Build 0.9.0-phase9, Godot 4.7.2 Compatibility. Existing score assets, threat-state
mixing, scare responses and scene/export integration were saved and retained.
Fixed inspection gain drift and premature silence during scare resume grace.
Targeted score/scare checks: 33 headless and native; atmosphere 55, threat
progression 88, finale progression 136 headless, all passing. See PHASE9_REPORT.md.
Human listening, presentation/pacing and HTTPS browser acceptance remain pending.
Earlier packaged artifacts predate resume fixes. Entries below are historical.

---

# Phase 8 ? The Final Night

Build 0.8.0-phase8: integrated drawing-route puzzle, accountable recorder choices,
master isolation, playable west escape and two endings with credits/menu/replay.
See PHASE8_REPORT.md and qa/phase8/FILES_CHANGED.md. Acceptance PARTIAL pending
human presentation/listening and actual HTTPS browser checks. No Phase 9.

---

# Phase 7.5 - visual polish and acceptance

2026-11-10. Build 0.7.5-phase7_5 / Godot 4.7.2 Compatibility. Refined eight
furniture bodies, fabric, existing collectibles, three framed photographs using
two original fictional textures, printed evidence and consistent apartment
plaques. Original drawing, gameplay/AI/audio/scare ownership and collision remain.

Headless original suites pass 45/69/128/77/88/55 checks; visual 94 and polish 22.
Native Round 77, visuals 94, polish 22, ambience 55 pass. Both 1080p real-time
survival/performance routes pass 89 checks with actual A-E/generator/west progress.
Seven-area final screenshots and raw FPS/frame-time/spike measurements are saved.
High average FPS is not steady-frame acceptance; load/gameplay stalls remain.

Separate Web export succeeds; Windows release export blocked by missing matching
templates (official download TLS failure). A Windows PCK is prepared but is not
an EXE. Exact independent staging/package/manual steps are documented. No deploy.
Production art/moving Round review, stall diagnosis/cold packaged profile, human
listening and actual HTTPS browser tests remain pending: Phase 7 is PARTIAL.
See PHASE7_5_REPORT.md and qa/phase7_5/. Stop here; no Phase 8 or ending.

---

# Phase 7 - cinematic visual upgrade

2026-11-10. Build 0.7.0-phase7 / Godot 4.7.2 Compatibility. Phase 7 visual layer
implemented across the main playable scene; full acceptance remains pending.
No Phase 8 or final ending implemented. All changes stay inside enhanced-edition/.

Added shared original 256-square material maps and aged-surface shader, eight
dressed room/connector regions, batched trim/conduits/furniture/fixtures, physical
prop details, cold ambient/warm practical lighting, power-dependent SERVICE
emission, local CPU dust and door/cable motion. The Round gains a render-only
articulated coat and seven-state-driven poses without AI/body changes. Reduced
effects controls the added atmosphere and room shadows.

Headless original suites pass 45/69/128/77/88/55 checks with zero failures. New
visual suite passes 98 headless/native. Native integrated progression passes 88,
ambience 55, legacy Phase 5/mouse input 129. Isolated exported Web pack passes
25 checks headless and native. All seven representative areas captured at 1080p;
normal/reduced static-fixture timings recorded on the available RTX 3050.

See PHASE7_REPORT.md and qa/phase7/ for exact results and limits. Production art
acceptance, broader live performance, HTTPS browser runtime and human listening
remain outstanding; do not treat packaging or screenshots as those checks.
Phase 6.5 listening/Web acceptance remains pending. No original deployment changed.

---

# Phase 6.5 — horror atmosphere and scare integration

2026-11-10. Build 0.6.5-phase6_5. Godot 4.7.2 Compatibility. Implementation and
automated native/pack checks completed; acceptance remains pending mandatory
HTTPS browser testing and human listening. This is Phase 6.5, not Phase 7.

Added six acoustic zones, power/story/threat-dependent beds, spatial window air
and building details, 13 original synthesized WAVs, 11 saved authored events,
38-second cooldown/quiet aftermath, safe/inspection/threat cancellation, four
volume sliders and reduced disturbances/render scale. Round presentation gains
search rustle, pursuit-step mix and cancelled-warning cleanup; AI is unchanged.

Final headless regressions: Phase 3 45, Phase 4 69, Phase 5 128, Phase 6 AI 77,
Phase 6 progression 88; all zero failures. New atmosphere suite: 55 headless and
55 native. Native progression 88; native Phase 5 129 including mouse look.
Corrected single-threaded Web pack: 18 isolated resource/startup checks pass.
No actual browser execution or listening claim. Automatic approval review
rejected background browser/server launch; HTTPS staging was not available.

See PHASE6_5_REPORT.md, HORROR_AMBIENCE_DESIGN.md, SCARE_EVENT_DESIGN.md,
AUDIO_IMPLEMENTATION.md and qa/phase6_5/. No original deployment changed.
Next action: complete manual listening and separate HTTPS browser acceptance.
Phase 7 and the final escape/ending have not started.

---

# Phase 6 - recurring threat AI and horror encounters

2026-11-10. Build 0.6.0-phase6, Godot 4.7.2, GDScript, Compatibility.
All work is inside enhanced-edition/. Original references remain unchanged.

Implemented the canon evacuation Round, inherited ThreatCourt scene, seven-state
AI, selective decaying noise, collision-validated waypoint paths, sight/occlusion,
search/pursuit/loss/cooldown, warned cancellable capture, safe retry, protected
annex/reception/SERVICE, A-E directed encounters and functional spatial audio.
Existing movement, interaction, torch, HUD, power puzzle, drawing and checkpoint
architecture are reused. No story bible/artwork rewrite or ending implementation.

Pre-implementation audit established that `45/69` meant two separate passing
regressions: Phase 3 45 checks and Phase 4 69, both zero failures. They were not
45 passes out of 69. Phase 5 was rerun before AI work (128 passes). Final headless
regressions again pass 45/69/128; native Phase 5 passes 129 including mouse look.
AI final headless/native: 77/77 checks pass. Threat-enabled survival route:
88 headless and 88 native checks pass. See PHASE6_REPORT.md.
Web pack smoke: 10 checks pass after fixing omitted script-preload dependencies.

No critical progression blocker found in exercised routes. See KNOWN_ISSUES.md
for proxy presentation, balance/human-test limitations, bounded navigation and
unvalidated platforms. Evidence and exact file inventory are under qa/phase6/.
PHASE6_REPORT.md distinguishes automated native testing from human playtesting.

Next phase only when requested: Phase 7 - production visual assets, animation,
lighting and audio polish, preserving narrative evidence and survival rules.
No Phase 7 work has started. Final ending remains a later authorized task.

---

# Phase 5 - The Building Remembers

Build 0.5.0-phase5, Godot 4.7.2 / GDScript / Compatibility, November 10, 2026.
Phase 4 was verified at 69 passing runtime checks before modifications.

Implemented: three-stage drawing interpretation with unchanged artwork; actual
101A extension, walker/sill/rent comparisons, reception staff photograph,
acceptance/bypass evidence, trace and local record; saved discovery controller;
physical retrieval tag after comparison; old intercom/clock misdirection;
three warned, avoidable nonlethal hazards with persistent countermeasures.
Main restoration and west-approach progression still work.

Headless final: 128 assertions pass. Native final: 126 assertions pass.
Native route and captures also exercised
stages, hazards, countermeasures, restoration, reload and older-save loading;
see qa/phase5/native-final.log for its final count. Old Phase 3 and Phase 4
regressions pass at 45 and 69 checks. Existing certificate-store diagnostic
remains. No story bible rewrite or reference/deployment modification occurred.

Read TRAP_DESIGN.md, CHILD_DRAWING_IMPLEMENTATION.md,
ENVIRONMENTAL_MYSTERIES.md, HORROR_EVENT_FLOW.md and PHASE5_REPORT.md.
File list: qa/phase5/FILES_CHANGED.md. Production visuals, voiced recordings,
threat AI, ending implementation, human playtests and Windows/Web validation
remain incomplete. Phase 5 adds the authored evidence/hazard foundation, not
final production polish. No Phase 6 work has started.

---

Historical Phase 4 entry follows.

# Enhanced Edition progress ? Phase 4

2026-11-10. Current build: 0.4.0-phase4, Godot 4.7.2 Compatibility/GDScript.
Historical Phase 1?3 reports remain at the workspace root, unchanged this phase.
All Phase 4 changes and current documentation are inside enhanced-edition/.

Implemented: inherited reception expansion, connected junction, 101 apartment,
102 storage, lower maintenance ramp/plant room, west escape approach, key and
component tracking, photograph-latch puzzle, SERVICE restoration sequence,
lighting/access changes, objectives, inspection feedback and checkpoint extension.
Original player, torch, ray, HUD, audio, animated reception door and save system
are reused. The original slice scene has not been replaced.

Tests: original Phase 3 regression 45/45; expanded headless route 69/69;
expanded native rendering/input route 70/70. Native capture review covered
apartment evidence and west approach. Final save validation patch was retested
headlessly; native route was run immediately before that validation-only patch.
No critical script errors in final tested routes; certificate-store diagnostic
persists. Actual browser and packaged Windows testing remain unavailable.

The Phase 4 progression is playable through SERVICE restoration to the west
approach and restores its milestone on reload. It is not the complete game.
See LEVEL_DESIGN.md, PUZZLE_DESIGN.md, OBJECTIVE_FLOW.md, KNOWN_ISSUES.md and
PHASE4_REPORT.md. File inventory is qa/phase4/FILES_CHANGED.md.

Next: Phase 5 ? drawing development, traps and connected environmental mysteries,
within a separately requested scope. No Phase 5 work has begun.
