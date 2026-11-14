# M2.6 - Flashlight and horror lighting correction

Implemented in the existing Nightfall scene/director; Compatibility and project geometry retained. Recovery: `qa/nightfall/before-m26-lighting.zip`. Earlier recovery archives and pre-existing source changes retained. Git now exists: `main`, HEAD `f06c69e`, origin fetch/push both `https://github.com/pranavpk-05/TMTD-enhanced.git`. This supersedes historical notes saying Git metadata was absent.

## Actual lighting changes

- Existing WorldEnvironment: ambient energy .22 -> .008, explicit color source, zero sky contribution, environmental reflections disabled. Same linear tonemap and exposure 1 throughout; no black overlay, exposure tricks, renderer change, GI or new light controller.
- Reception overhead .85 -> .10 with 3.2m range; old 7m desk fill becomes a .32-energy, 2.5m desk practical. Corrected knock tween that formerly restored reception to 2.0: now returns to .10.
- Corridor: isolated .14-energy/2.8m ceiling light and .22-energy/3m red landmark; dark gaps remain. Facility's .9-energy/8m lights become .10/2.8m. Apartment overhead disabled, tiny cold practical replaces broad warm fill. Control glow has 2.1m reach. Powered archive light 1.4 -> .16/2.7m; unpowered .025. Exterior security lights and final red/cool fills reduced.
- Existing camera-attached SpotLight3D: 12m range, 26-degree half-angle, 1.4 angular falloff, 1.15 distance attenuation, energy 2.8, shadows. Camera-relative sway is bounded to .006 radians, with no camera shake. Only this one light casts shadows. Transparent observation/suite glazing no longer casts opaque flashlight shadows; its physical collision remains.
- Nightfall sets optional torch drain to zero. Old saved zero charge does not extinguish it. Shared torch's default drain/energy remain unchanged for other scenes. HUD says F toggle rather than requiring winding. No automatic flashlight failures added.
- Existing archive Double: weak local rim, beam-readable skin response, one small position change after it has been illuminated and the player looks away. Same event ownership, history, duration, cleanup and retreat consequence. Existing broadcast practical dip now uses the dark baseline; no second scare director.

## Paired evidence and acceptance

Same first-person camera transform in each OFF/ON pair, exposure 1, same scene/power state and orientation; sway disabled only by the capture fixture. All four pairs visually inspected. OFF: practical landmarks/silhouettes remain while furniture, photographs and shelf detail are difficult to identify. ON: directed cone reveals useful local geometry and detail. Interactions are not arbitrarily gated by a light boolean.

| Room | OFF | ON | ON/OFF mean image luminance |
| --- | --- | --- | --- |
| Reception | [OFF](qa/nightfall/m26-reception-off.png) | [ON](qa/nightfall/m26-reception-on.png) | 5.13x |
| Corridor | [OFF](qa/nightfall/m26-corridor-off.png) | [ON](qa/nightfall/m26-corridor-on.png) | 2.26x |
| Apartment | [OFF](qa/nightfall/m26-apartment-off.png) | [ON](qa/nightfall/m26-apartment-on.png) | 43.24x |
| Powered archive | [OFF](qa/nightfall/m26-archive-off.png) | [ON](qa/nightfall/m26-archive-on.png) | 37.67x |

Before-change pairs: `qa/nightfall/baseline-m26-{room}-{off,on}.png`; old ratios were 1.41-1.61x. `baseline-m26-metrics.json` and `m26-metrics.json` record camera transforms, luminance and timings; luminance samples exclude HUD/subtitles and are image-code values, not calibrated physical luminance. Additional `m26-final-off.png` / `m26-final-on.png` verify the restricted suite with its actual figure and practical fills. Native movement-route `input-double.png` / `input-final.png` show encounters from the live route; explicit camera aiming is used for capture, not forced in gameplay.

## Validation and performance

Godot 4.7.2 / Compatibility / RTX 3050 / Windows / 1280x720. Warmed native fixture samples 240 presented frame intervals per room after 120 warmup frames, requests VSync disabled/max_fps 0; timings may still reflect driver/presentation limits and are not isolated GPU timings. Baseline median/p95 ms: reception 1.94/2.94, corridor 8.35/8.67, apartment 8.36/8.60, archive 8.33/8.65. M2.6 repeated samples: most corridor/apartment/archive medians ~8.2-8.4ms, p95 ~8.76-8.91ms. Reception exhibits presentation-rate variation (median ~2.0-8.4ms between runs), so no reliable speedup/regression claim for that view. No increase in shadow-light count, geometry, GI or reflection passes; no serious slowdown observed in this native workload. Integrated-GPU hardware selection/testing unavailable; not laptop performance acceptance.

- Final native paired fixture: all four pairs, repeated physical F-key toggles, zero-charge operation and one-shadow-light budget. Initially the rapid-toggle fixture released/repressed within a physics boundary; corrected release settling to exercise distinct key edges.
- Updated headless opening regression: 44 checks / 0 failures, including beam discovery/glance shift, source comparison, doors, finale and checkpoint reload.
- Native movement/E-key route: 0 failures, 84.014 seconds; all investigation stations, broadcast, isolation, suite ending and final checkpoint reload. Automated steering/reading, not a human duration or fear review.
- Skill compile checker: 78 scripts / 0 broken. Resource-path checker: 221 files / 0 errors or warnings. Generic 3D scene checker flags the outer gate *behind* the spawn camera, an expected layout condition; that heuristic is not treated as a progression defect. Its abrupt exit reports retained audio; controlled gameplay fixtures do not.
- Known certificate-store diagnostic persists. Initial incorrect reflection enum spelling was caught/fixed before successful validation. No outstanding script/shader errors in final gameplay checks.

Source changes: `scripts/player/torch.gd`; `scripts/story/nightfall_opening.gd`, `nightfall_effects.gd`, `nightfall_facility.gd`, `nightfall_reconstruction.gd`, `nightfall_slice.gd`; `tests/nightfall_lighting.gd`, `nightfall_opening.gd`; `.gitignore`; this handoff. Earlier uncommitted M2 reconstruction/art changes remain present and must accompany the integrated source if committing. Generated captures/metrics, caches, profiles and recovery archives are excluded from new staging; original source art belongs under assets, not QA output.

Skills read and applied: efficient-coding-agent (bounded searches/patches and targeted checks); godot-4-game-developer (reuse scene/torch/director ownership); godot-gdscript (typed tuning and compile checks); godot-3d-essentials (actual environment, local light ranges, beam and transparent-shadow correction); game-designer (beam-led search, navigation landmarks, postponed battery pressure); godot-game-qa with performance reference (paired captures, isolated saves, native route and comparable frame-time observations). Official API reference consulted: https://docs.godotengine.org/en/4.7/classes/class_environment.html . No standalone optimization skill was listed; the installed QA performance workflow covered it. No skill installation attempted.

## Commit / push limitation

Remote URL verified locally before attempting publication. `git ls-remote origin HEAD` failed: GitHub port 443 via the configured 127.0.0.1 proxy could not connect. `git add` of an explicit source-only file list failed creating `.git/index.lock`: permission denied. This session can read but cannot write repository metadata. No commit created, no push performed; no credentials printed, no original-demo remote accessed. Source edits and evidence are saved locally. Commit/push must be completed from a session with writable Git metadata and working authorized network access.

Remaining review: human mouse/keyboard searching and darkness comfort across real displays; headphone listening; integrated-GPU performance. Character art remains procedural. M2.6 establishes a substantial native OFF/ON difference and verified progression, not final fear or release acceptance.

---
Previous handoff follows.

# M2 master reconstruction - 2026-11-14

Implemented in the existing Nightfall F5 scene; no original demo, reference-repo, deployment or release accessed. Git status still reports no repository metadata. Recovery: `qa/nightfall/before-master-m2.zip` and `qa/nightfall/after-master-m2.zip`; all earlier recovery archives retained. This improves the playable slice; it does not establish production art, human fear, performance or release acceptance.

**Spaces and presentation**
- New outer checkpoint: bounded storm forecourt, locked perimeter, canopy, rain, wind, recent footprints, security desk and usable entrance door. Fresh visits spawn outside; existing discoveries are preserved.
- Corridor gains a physically glazed observation room with recording chair/microphone, visible but inaccessible. Corrected duplicate 101 signage. Working 101 and CONTROL doors persist through reload.
- Reception gains a CRT, intercom and forms. Apartment gains a separated bed frame/mattress/legs, blanket folds, correspondence, coat, warm practical, chair and a framed family photograph. Control gains textured analog equipment racks, receiver knobs, cable runs and broadcast-triggered monitor interference. Archive gains tagged shelves, loose records and tape reels.
- Existing west service approach is now reachable after isolation and leads to the sealed recording suite: glazed partition, microphone, acoustic panels, chair, red practical and cool silhouette fill. No huge empty map added.

**Investigation and encounters**
Keep the apartment power link -> CONTROL archive feed -> lower archive tape route. LOCAL alone no longer completes the puzzle: audition RELAY, then commit LOCAL to preserve the refusal rather than the synthetic consent. Controls provide explicit source/timestamp evidence and wrong-source feedback; isolation remains guarded until broadcast releases.

Five authored tension beats: delayed footsteps with stopped-player tail; three apartment knocks after collecting the link; archive Double/retreat; location-specific broadcast with sound, light response, CCTV interference and visible apparition; final session playback/Double behind glass. Final playback exposes the protagonist's earlier session and identifies the incoming call as synthetic while leaving the sister's authentic refusal unresolved. The final silhouette rises into view and turns toward the visitor. Completion waits for an on-camera view rather than automatically replacing an unseen reveal with a modal. No forced camera rotation. Dialogues are subtitles with nonverbal spatial audio, not voiced recordings. Local Windows speech synthesis was attempted but unavailable under system security; zero-byte attempt files were removed.

Double: smaller modeled head/profile, darkened non-specular skin, subdued sockets, head cant, coat silhouette and a more distant archive staging. Still procedural character art; not a finished realistic human, advanced pursuit AI or a demonstrated frightening performance.

Earlier finished saves lacking `session_revealed` reopen the new finale while retaining discoveries, power and isolation. New suite completion persists. Actual full-route test also reloads its final checkpoint.

**Files**
New: `scripts/story/nightfall_reconstruction.gd`, `nightfall_room_door.gd` and UID sidecars; `assets/nightfall/family-before-echo.png`, `broadcast-rack-front.png` and import sidecars; `assets/nightfall/README.md` records built-in image-generation provenance and exact prompt.
Changed: `scripts/story/nightfall_facility.gd`, `nightfall_slice.gd`, `nightfall_director.gd`, `nightfall_effects.gd`; `scripts/ui/nightfall_hud.gd`; `tests/nightfall_opening.gd`, `nightfall_input_walk.gd`, `nightfall_walk.gd`, `nightfall_cctv.gd`; this handoff. Existing scene path, movement, torch, checkpoint file format and Compatibility renderer retained. New architecture is scoped to Nightfall runtime.

**Verification**
Godot 4.7.2 / native Compatibility / RTX 3050. Expanded headless and native regression: 42 checks, failures=0, exit 0. Covers new door persistence, source-comparison prerequisite, broadcast interference, visible-ending guard, ending and reload. Native full movement/E-key route reached all required rooms and finale with failures=0, 85.614 seconds before final cosmetic edits; final capture run: failures=0, exit 0, 85.645 seconds after final cue/visibility adjustments. Subsequent bed/equipment/photo art adjustments receive focused native captures. QA profiles are isolated under `qa/nightfall/`. Modals are closed programmatically, steering/reading are automated; these timings are automated lower bounds, not a claimed human duration. No walking teleport used except existing nonlethal pressure consequence if a player lingers beside the Double. Final native CCTV/photo/equipment/bed/observation fixture passes after asset integration; 42-check headless regression also passes on that final source. Image inspection found and fixed a photograph hidden by the cupboard. Native route found and fixed entrance swing pushback and control door blocking the receiver ray. An initial helper-name parse collision was fixed before successful checks. Known root-certificate-store diagnostic persists.

Screenshots: `qa/nightfall/input-entrance.png`, `input-reception.png`, `input-corridor.png`, `input-observation.png`, `input-apartment.png`, `input-control.png`, `input-powered.png`, `input-archive.png`, `input-double.png`, `input-final.png`; `master-family-photo.png`, `master-apartment.png`, `master-equipment.png`, `master-observation.png` and `continuation-cctv.png` are separate presentation fixtures for final prop/sign refinements. Route captures use the actual first-person camera and naturally eligible encounters, with explicit aiming for evidence captures. They establish visible content, not human discovery/fear. Logs: `master-native-final.log`, `master-native-regression.log`, `master-regression-final.log`, `master-cctv.log`, `master-import-final.log`.

**Manual route**
New visit -> E at facility entrance -> torch and transcript at counter -> transmission log west wall -> corridor door -> observation window and sealed 104 -> 101 left at junction -> link/note on table -> open CONTROL right -> ARCHIVE FEED -> central ramp down -> LOCAL 03 tape -> retreat from the Double -> CONTROL: compare RELAY, commit LOCAL -> wait for broadcast to release -> ISOLATE -> return to 101 -> newly open west service shutter -> PLAY ORIGINAL at sealed suite -> look through glass for the final playback. Close ending card to inspect or Esc for replay/reload. Wind with R when torch runs low.

**Remaining weaknesses / next**
Procedural architecture/furniture/character still limit realism; some silhouettes and materials remain basic. Final sequence is an in-world authored reveal followed by an evidence card, not a finished film cinematic. No voice actors, human audio listening, player-controlled discovery playtest, integrated-GPU frame-time profile, or export acceptance. No human duration measured. Review normal mouse/keyboard play with headphones next, then improve character/prop assets and lighting from that feedback. M2 technical implementation has advanced; do not call the requested polished horror experience accepted solely from passing tests. M3 unstarted.

---
Previous handoff follows.

# Input-route and CCTV continuation ? 2026-11-14

Resumed the connected-facility milestone in place. `git status --short` still reports no Git repository in this workspace; no Git diff or commit identity is available. No original demo, reference repository, deployment, existing save profile or recovery archive was edited. Added recovery archive: `qa/nightfall/before-input-continuation.zip` (facility/slice scripts, original route test and prior handoff).

Completed before this session: connected reception/corridor/101/control/archive geometry, power-link investigation and maintenance barrier, footsteps/Double/broadcast staging, checkpoint integration, 30-check regression, and handler-driven movement route with zero failures at 64.998 seconds. These were retained rather than rebuilt. Prior handoff remains below as the detailed implementation record.

This continuation: added `tests/nightfall_input_walk.gd`. It loads the configured F5 main scene, resets only a guarded isolated QA profile, walks using movement input and collision physics, aims the player camera, verifies each interaction ray, and sends physical E-key events through `Input.parse_input_event` and normal viewport input handling. It acquires torch/transcript/log, opens the corridor door, collects the link, powers the archive, recovers the tape, selects LOCAL, waits out broadcast, isolates output and walks back to the entrance. It asserts isolation and completion. No route teleport or direct interaction-handler calls. Evidence modals are closed programmatically and camera steering/reading are automated, so this remains an automated input-route check, not human play acceptance. The fixture deliberately retains the prior route's capture detours and waiting; duration is not a play-length claim.

Added working shared-world CCTV to the existing four control monitors: two 256x192 corridor/archive cameras shared across four screens, refreshed at most four times per second only while powered and within eight metres of control. No extra audio listener, shadow light or duplicated scene. Feeds show the real environment, not prerecorded footage. Inspected native capture, corrected a corridor camera near the ramp ceiling and excessive screen brightness. Disabled inherited floating CorridorSign, whose reverse side appeared mirrored in the archive/reveal view. This is functional surveillance presentation, not a scripted CCTV puzzle or finished cinematic art.

Validation on installed Godot 4.7.2, Compatibility / RTX 3050:
- Headless input-route: failures=0, exit 0, 73.193 seconds (before CCTV changes).
- Native input-route with initial CCTV: failures=0, exit 0, 75.555 seconds. Footsteps, archive Double and broadcast triggered through route progression; isolation and entrance ending reached.
- Existing headless opening regression after CCTV implementation: 30 checks, failures=0, exit 0.
- Final focused native CCTV fixture `tests/nightfall_cctv.gd`: failures=0, exit 0; tests fresh power-off, power-on rendered feeds and power-off texture removal. Feed luminance ranges .344/.445; inspected actual images, not just nonblank statistics. First repeat exposed a QA-fixture save contamination; fixture now resets its guarded isolated profile before checking fresh state. Final native full route after camera/material/sign adjustments: failures=0, exit 0, 75.677 seconds; all three encounters and isolation/entrance completion passed. Log: `qa/nightfall/input-native-final.log`; separate `input-*.png` captures.
- Known root-certificate-store diagnostic persists. No GDScript/runtime error or controlled teardown leak in completed checks. No human listening, integrated-GPU or frame-time acceptance established.

Evidence: `qa/nightfall/input-walk.log`, `input-native.log`, `continuation-regression.log`, `cctv-final.log`; `continuation-cctv.png`, `continuation-feed-0.png`, `continuation-feed-1.png`. First native input run regenerated existing `rebuild-*.png` captures; subsequent input captures use a separate `input-*.png` prefix. Earlier archives remain intact.

Still unfinished: realistic architecture/prop and character art, bespoke Double animation, functional additional room doors, richer environmental storytelling, sustained survival mechanics, cinematic ending, human mouse/keyboard discovery and reading-time playthrough, headphone/speaker listening, torch-off review, integrated-GPU profiling and export validation. Existing gameplay is a short investigation with a scripted nonlethal retreat, not a full chase or verified 10?15 minute game. Procedural mannequin appearance remains visible in the capture. M3 remains unstarted; reconstruction is not complete. Next work should improve the connected spaces and character staging rather than rebuild the existing flow.

---
Previous handoff follows.

# Connected facility reconstruction ? 2026-11-14

This pass addresses the disconnected playable world. It does NOT establish cinematic/realistic/frightening art acceptance. M3 remains unstarted. Recovery: qa/nightfall/before-reconstruction.zip; all earlier archives preserved.

Confirmed diagnosis: F5 NightfallOpening inherited Reception, whose EndWall blocked the existing Court layout. Apartment/control/plant geometry and old environment dressing were never instanced by Nightfall. Short apparition windows and a notice_time gate could suppress footsteps until the player had left the corridor. Previous capture tests aimed the camera and did not demonstrate natural encounter discovery. Initial objective itself requires torch -> transcript -> register; it does not auto-complete on a fresh checkpoint. Existing saves resume later objectives by design.

Implemented: nightfall_facility.gd attaches existing Layout.tscn to active Nightfall scene, removes the corridor end collision, strips legacy Court evidence ownership, reuses original material maps and batched dressing, connects apartment 101, control 102 and the lower archive/maintenance ramp. Reception gains existing furniture/fixture detail; control has four emissive monitor housings and console controls; archive has shelving and tape boxes. No external asset downloaded; result remains original procedural/stylized construction. Screens currently show power status by emission, not CCTV footage. Some inherited signage and primitive furniture remain and need further art work.

Investigation now requires a power link from the apartment, fitted in control to open the maintenance barrier and illuminate monitors/archive. Local tape moved downstairs; LOCAL/RELAY/ISOLATE controls moved to control room. New objective sequence guides the route. Floating interaction captions replaced with compact equipment labels; large reception text removed; opening notification shortened to avoid overflowing the HUD. Old original story is not activated. Original Enhanced saves remain separate.

Scares: existing director retained; removed subtitle-notification gating so footsteps can trigger while walking the corridor normally. Archive apparition now appears beside the ramp after tape recovery, advances a short authored distance, warns the player to retreat, and returns a lingering nearby player to the junction without deleting discoveries. This is a scripted nonlethal pressure encounter, not advanced pursuit AI. Broadcast moved to control-room entrance. Close-up native capture confirms visibility and also exposes the mannequin-like character art limitation.

Changed: scripts/story/nightfall_opening.gd, nightfall_slice.gd, nightfall_director.gd, nightfall_effects.gd; scripts/ui/nightfall_hud.gd; tests/nightfall_opening.gd. Added scripts/story/nightfall_facility.gd and tests/nightfall_walk.gd. Main scene path unchanged.

Verification: final 30-check M2 regression passes headless and native Compatibility with exit 0. New route fixture loads ProjectSettings.application/run/main_scene (the F5 scene), holds normal move_forward input with first-person steering and uses real physics/collisions between all locations. Interactions are invoked directly; reading time is skipped. No player teleport used in route traversal. Initial apartment/control/archive traversal: no blocked waypoints, 23.415 seconds; not a play-duration estimate. First extended run found the test trying to walk through the tape pedestal, then reached the ending; run failed appropriately. Corrected final native route: zero failures, exit 0, 64.998 seconds including explicit 23 seconds of capture/broadcast waiting and skipped reading. All three encounters triggered naturally from normal route state. This is an automated direct-route lower bound, not human duration. Known certificate-store diagnostic remains; controlled teardown has no leak report. Brief startup quit still has retained audio warnings. No integrated-GPU profile or human listening performed.

Captures from movement-input native run:
qa/nightfall/rebuild-reception.png
qa/nightfall/rebuild-corridor.png
qa/nightfall/rebuild-apartment.png
qa/nightfall/rebuild-control.png
qa/nightfall/rebuild-powered.png
qa/nightfall/rebuild-archive.png
qa/nightfall/rebuild-double.png
The last capture uses the naturally eligible encounter, no forced scare start or frozen encounter clock. Player camera is aimed at the reveal for capture. These show an expanded traversable environment, not production art acceptance.

Manual route: start New visit for a fresh route; take torch, read tray transcript, inspect west-wall register, open reception door. Follow handrail past former end wall; turn left at junction into 101. Take archive link on table. Return across junction into CONTROL/102 on right. Use ARCHIVE FEED near entrance. Follow central ramp down, recover LOCAL 03 tape. Back away from apparition and retreat up ramp. Return to control; compare RELAY and LOCAL. After broadcast releases, use ISOLATE. Return through corridor/reception to entrance behind desk. Evidence and power state persist.

Remaining: art reconstruction still below requested realism; bespoke human model/animation, stronger set dressing and architectural storytelling, working CCTV footage, natural input interaction tests, human fear/audio review and frame-time profiling remain. Do not label this finished or 10?15 minutes. Survival is a brief nonlethal retreat, not a full chase. Functional additional room doors, beyond existing reception door and powered maintenance barrier, remain unimplemented. Continue reconstruction before M3.

---
Previous history follows.

# M2 focused cinematic polish ? 2026-11-14

Recovery: qa/nightfall/before-m2-polish.zip. Prior recovery archives preserved. M3 not started.

Files changed: scripts/story/nightfall_effects.gd; scripts/story/nightfall_director.gd; tests/nightfall_opening.gd; this handoff.

Before/after: the prior screenshot fixture called effects.advance(3) while the live director was still at the beginning of its event; subsequent render frames hid the apparition again. The corrected native fixture freezes only its own director clock for a representative authored beat, aims the actual player Camera3D, then resumes it. No runtime debug trigger added. New checks establish forward-camera position and an unobstructed physics ray to each reveal.

Doorway: staged on the corridor side at z=-6.2; gradual lateral emergence, slow head cant, shoes grounding the silhouette, subdued brow, a short directional hinge/creak and one bounded non-shadowed cool fill light. Broadcast: staged on reception side at z=-4.2, facing the viewer; message/hush first, relay sound and reveal at 2.4 seconds, gradual lighting recovery after six seconds. Cleanup restores lighting and stops sounds. Reduced-effects mode still skips lighting dip. Signs reduced so they do not overwhelm the reveal. These are procedural character improvements, not finished human character art.

Footsteps: facing-relative positions replace the old fixed world-Z offset; bounded alternating delays of .38/.53/.46 seconds and .67/.81/.59-second spacing; uneven three-step tail after the player stops. Gain raised from -19 to -12 dB with unit_size 2.5; no looping stream added. Cleanup stops residual playback. Human listening remains essential to judge whether this is audible without excess loudness.

Final validation: 30 checks, 0 failures, exit 0 in both headless and native Compatibility (RTX 3050). Covers existing puzzle, interactions, event completion, checkpoint/reload and endpoint plus both camera sightlines and actual playback-state checks for broadcast/footstep streams. No script errors or teardown leak warnings in these controlled runs. Existing root-certificate-store diagnostic persists. Tests are accelerated handler-driven fixtures, not an uninterrupted human walking playthrough. No integrated-GPU profiling performed.

Final native first-person captures inspected:
- qa/nightfall/m2-polish-doorway.png
- qa/nightfall/m2-polish-broadcast.png
Both visibly contain the Double and readable objectives. Doorway shows the full silhouette; broadcast frames its upper body over the counter. Fixed authored three-second beat, torch on. Captures demonstrate visibility, not natural turning behavior or fear. They also show that the mannequin-like procedural art still limits realism; do not call the Double a production-quality human model.

Readiness: technical staging/progression check passes, but final M2 human acceptance is still pending before M3. Required: headphone/speaker listening, player-controlled turn-and-discovery timing, dark/torch-off framing, silhouette/art acceptance, integrated-GPU frame-time measurements. Audio streams played in native execution and playback state was checked; no human listening performed. No claim that the sequence is frightening solely from tests. Automatic nine-second events can still be missed if the player deliberately looks away; no forced camera rotation was added. Full game and export work remains outside this pass.

---
Previous handoff follows.

# Nightfall M2 continuation ? implementation present; presentation acceptance partial

M2 extends the existing Nightfall opening in place. Original pre-Nightfall recovery archive is untouched; additional recovery checkpoint: qa/nightfall/before-m2.zip. Git remains unavailable. No original demo or deployments accessed.

Implemented sequence: sister call subtitles advance in readable beats with low-level interference; existing evidence unlocks the corridor; delayed positional footsteps follow movement and later continue after stopping; recover the local recording at the corridor end; the Double is staged in the reception doorway; return to receiver and compare LOCAL with forged RELAY; authentic refusal unlocks a location-aware broadcast; wait for its nine-second event to release; isolate output and return to entrance for the slice conclusion. No advanced pursuit AI or full-game ending added. First-play duration is not measured and must not be called 10?15 minutes.

Architecture: nightfall_director.gd subclasses the existing scare director, retaining its event-start guards, saved history, eligibility, cleanup and persistence. Nightfall-specific discovery/permitted logic avoids dependence on old Court/Memories/ThreatDirector. A small ambience adapter supplies its existing interface. No second concurrent scare controller is installed. Events pause during inspection. Eight-second aftermath cooldown; events cannot replay after reload. The Double reuses tailored coat/capsule helpers from round_presentation.gd, with limbs, obscured face and gradual head tilt. It is procedural silhouette art, not a finished realistic character.

Environment: reused aged plaster/timber/terrazzo material library, warm desk/cool corridor/red distant practicals, overhead conduit and supported receiver/tape props. No additional shadow lights, GI, reflection cameras or particles. Spatial sounds use attenuation; room reverb is not implemented. Silence ducks the inherited room bed. Reduced light-disturbance toggle persists with Nightfall state. Existing menus and torch reused. Old physical drawing sheet hidden; journal caption replaced.

Puzzle state lives under validated boolean `nightfall` in the existing separate Nightfall checkpoint. Old M1 saves load with empty M2 progression; former M1 completion does not skip investigation. Existing original Enhanced saves remain separate. Authentic testimony and isolation dependencies validated before writes. Save failures still use existing preservation behavior.

Files changed: scripts/story/nightfall_opening.gd; scripts/ui/nightfall_hud.gd; scripts/systems/nightfall_checkpoint.gd; tests/nightfall_opening.gd. Added: scripts/story/nightfall_slice.gd, nightfall_director.gd, nightfall_effects.gd, nightfall_ambience.gd. Scene and main-scene configuration unchanged this milestone.

Verification on Godot 4.7.2: headless startup no script errors; automated progression 24 checks/0 failures, exit 0; native Compatibility RTX 3050 progression 24/0, exit 0. Covers M1 acquisition; interaction-ray reachability of all four new controls; footsteps and tail; doorway reveal flag and cleanup; wrong answer; broadcast eligibility and isolation guard; automatic event completion; endpoint; reload and non-repeating event history. Handler-driven tests teleport between stations and advance director time; they are not a human walking playthrough. Controlled audio-drain teardown has no leak report. Existing certificate-store error remains. Abrupt startup quit still reports retained audio resources. A temporary test indentation error was fixed before final native pass.

Native capture: qa/nightfall/m2-doorway.png. Capture did not clearly establish intended apparition composition; manual/native staging review required before M2 acceptance. Headless visibility flags alone do not establish effective horror. Human headphone/speaker listening, subtitle/readability review, apparition silhouette/composition, movement-paced timing, full physical route, loading/frame-time profiling and integrated-GPU testing remain outstanding. The current conclusion uses a modal narrative card rather than a cinematic film ending. Broadcast is subtitles/nonverbal interference, no voice performance. Export resource lists remain old and need review before any export.

Next: verify and correct doorway framing in an interactive native run, then improve receiver composition and grounded prop art, confirm event pacing with walking input, and profile the actual route. Do not call M2 polished or complete until these acceptance gaps are resolved. M3?M8 remain pending. npm CLI not retried; installed skills used directly.

---
Historical M1 checkpoint follows for provenance.

# Nightfall continuation

2026-11-14. M0 partial; M1 opening prototype implemented, automated progression checked. M2-M8 pending. Do not call this a finished vertical slice.

Recovery: qa/nightfall/before-nightfall.zip contains pre-edit scripts, scenes, resources, shaders, project.godot and export presets. Assets were not changed. Git status reports no repository; no commit or branch created.

Current main: scenes/slice/NightfallOpening.tscn inherits existing Reception. New flow and HUD replace active opening text with Project ECHO. Torch, evidence, interaction, physical door and checkpoint contracts reused. Separate nightfall-opening-checkpoint.json preserves old saves. The original full Enhanced Edition remains in ThreatCourt, but is not connected to the new prototype endpoint.

Implemented: subtitle call, transcript/log evidence, objective chain, tomorrow-dated log, three spatial knocks, restrained light dip, playable corridor endpoint clearly labeled prototype. No voiced performance, CCTV footage, human-like Double or cinematic ending implemented. Existing physical drawing mesh and some inherited labels still need art/wording conversion. This is much shorter than the target 10-15 minutes.

Changed project.godot; added scripts/story/nightfall_opening.gd, scripts/ui/nightfall_hud.gd, scripts/systems/nightfall_checkpoint.gd, scenes/slice/NightfallOpening.tscn, tests/nightfall_opening.gd. Checkpoint script is a copy of existing validated storage with a separate path; consolidate storage path configurability in a later tested change.

Checks: Godot 4.7.2 baseline starts, navigation accepted 12 edges. Abrupt baseline shutdown reports 20 ObjectDB and 7 retained resources. New opening startup has no script error, but abrupt quit reports 2 objects/1 resource. Controlled opening test: 7 checks, 0 failures, exit 0, no teardown leaks after 400 ms audio drain. Tests directly invoke interaction handlers, not full physical input. Covers acquisition, new text, log unlock, door, endpoint, persistence and one-shot event. Existing certificate-store diagnostic persists. No human presentation, listening, duration, performance or export acceptance.

Skills: efficient-coding-agent, godot-gdscript, godot-gdscript-headless-testing read. npx skills list fails ENOTCACHED; installed Godot skills were read directly. Repeated identical install attempt avoided. No new skills installed this session.

Next: finish M1 presentation with actual monitor staging and inspect native readability; convert inherited drawing/signage/HUD labels; strengthen opening tests with ray/input and knock timing. Then M2: extend existing connected court, coordinate first three signature encounters through existing scare ownership, and reuse Round as Double prototype. Do not activate old story controllers in the new narrative route without adapting their content. Export presets still describe the old game and require updating/testing before any export. Full baseline regressions and performance audit remain pending.
