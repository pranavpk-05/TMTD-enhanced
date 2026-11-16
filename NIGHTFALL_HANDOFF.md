# M2.9.1 / Cinematic polish - 2026-11-16

Continued from ddb4f53. Targeted presentation/test changes only; Sessions 01?04, Maya/ECHO canon, schema-1 saves, M2.6 lighting and M2.7 buses/audio transport retained.

- Articulated Double: imitation now raises the selected arm and bends its elbow toward the viewer (previous clips never raised either arm); idle/walk/imitation all key the elbow, torso and head-cant resets to prevent stale poses. Bent-knee swing, small pelvis weight transfer, opposing arms, .32-second blends, bounded visual time advancement and .85 rad/s body turns. No new actor system or replacement art.
- Session 04 booth starts oriented along its concealed approach, turns gradually toward the visitor, and turns before retreating. No instant quarter-turns. RETURN AUDIT has an additional physical sign beside its existing terminal. Archive figure stays concealed through its existing 1.2-second anticipation beat instead of briefly showing at event start; broadcast actor turns gradually toward the player. Existing lighting/timing/dialogue/progression guards retained.
- Foley investigation: narrow temporary platforms previously tested sound without asserting the player remained on them. The fixture now uses the same closed-loop aiming principle as the existing native route and separately asserts grounded lateral position for every surface. Added stationary-turn/no-phantom-contact and save/reload reconnection checks. Shared sound implementation/gains/positional emitters were not changed without an observed engine defect. Historical intermittent cause is still unproven; do not claim that an audio engine bug was fixed. Expanded native suite: 22/0 initially, walk 431 ms/run 313 ms, peak .278279; final repeated verification recorded below.
- Character fixture initially advanced hundreds of animation frames in one render frame, preventing deferred foot-contact callbacks from draining. Corrected to advance through real frames; native 5/0 checks imitation, walk contacts, idle reset and bounded turning. Front imitation capture inspected; body/face still visibly procedural, not final character-art acceptance.

QA: disposable `C:/Users/prana/TMTD-Enhanced-QA/m291-polish`; custom profile `TMTD-Enhanced-QA/qa/nightfall/m291-polish`. Real saves untouched. Final results: native character 5/0; native Foley 22/0 at ordinary presentation rate and repeated at a 30 FPS cap (walk 432 ms/run 332 ms/peak .279801). Compile 87/0 broken, bus audit 0 unknown references, progression 44/0, audio 39/0, native lighting 0 failures with one shadow light. Full native original route physically reached Session 04 and exercised both choices; its preserve branch missed the fixed fixture wait, producing two failed ending/objective assertions while erase/reload passed. A focused native chapter rerun from a supported Session 03 checkpoint passed 24/0, including preserve/erase/reload. The timeout did not reproduce and its cause is unproven; retained diagnostic output in `tests/nightfall_session04.gd`. Do not label the initial full run a pass or the timeout fixed.

Revised native booth replay: 0 movement/ending failures; `polish-session04.avi`, 1024 frames/34.13 seconds at 30 FPS. Captures inspected: `qa/nightfall/m28-character-polish-{imitation,walk}.png`, `input-double.png`, `s04-final-{30,240,600}.png`; same QA root. These demonstrate rendered staging and bounded movement, not subjective horror or human duration. Movie timing is automated; no laptop/iGPU performance acceptance. `git diff --check` passes. Supported chapter endpoint preserved before other fixtures reset QA saves. Earlier recovery archives retained.

Human review remains necessary: headphone/speaker localization and level, gait/weight at encounter distance, darkness comfort, Maya's emotional delivery, puzzle reasoning/discovery and horror impact. Thirteen actor performances remain pending (nine original plus four Session 04); no synthetic voices added. No natural 8?12-minute first-play duration claimed.

Skills applied: efficient-coding-agent; godot-4-game-developer; godot-gdscript; godot-3d-essentials; game-designer; godot-game-qa; horror-narrative-designer; horror-level-designer; godot-audio; godot-animation.

---

# M2.9 / The Returned Call - implementation checkpoint - 2026-11-16

User explicitly authorized M2.9 despite outstanding M2.8 art/listening/voice acceptance. **Playable chapter implemented; final M2.9 presentation and natural-duration acceptance remain open.** Earlier milestone restrictions below are historical.

- Same F5 main `scenes/slice/NightfallOpening.tscn`. Session 03 now points to RETURN AUDIT beside the suite. Its identity mismatch opens one memory-audit room through west service. Old M2.8 finished saves resume here without resetting discoveries. `nightfall_session04.gd` is a chapter component under the existing slice, not a second manager.
- A/B record comparison, maintenance-order and channel-ledger evidence, ROOM/SPEECH selector, physical LEFT contact experiment, recoverable wrong conclusion and optional stage-specific assistance. Storage seals do not prove consent: return's old catalog receives the current contact. Maya's original refusal and Session 03 synthetic-caller finding remain canon.
- Existing articulated Double approaches from behind an acoustic baffle, imitates LEFT and retreats physically. Finale waits for actual unobstructed player sightline (glass ignored, baffle respected), departure behind the baffle and shared dialogue release. Player keeps control. Missed playback stays available; unfinished scenes replay after reload, not exact transient suspension.
- Preserve/erase accessible return-copy decision is final for this visit and persists. Erase retains essential case transcript/A but denies B playback; preserve keeps it and an extra return reply. No future ending branch is claimed. Final addressed message links the live contact to the old identity record; next objective names WITNESS 04 intake and explicitly marks its route unconnected.
- Boolean flags remain in Nightfall checkpoint schema 1 with prerequisite validation. Existing saves stay supported. No real-profile reset, new singleton, renderer change, existing light tuning, external asset or replacement audio system. Four new human recording slots are unapproved; the fifth manifest entry is a silent system caption. Existing nine performances remain pending.

Narrative roadmap and future ending concepts: `docs/SESSION04_STORY.md`. Full input fixture: `tests/nightfall_session04.gd` extends the existing input route; `-- chapter-only` requires an actually generated Session 03 endpoint for focused retesting. Capture fixture restores only a supported in-game QA backup. QA copy/profile: `C:/Users/prana/TMTD-Enhanced-QA/m29-session04`, `TMTD-Enhanced-QA/qa/nightfall/m29-session04`. Completed chapter save/backup preserved under QA copy's `verified-endpoint/` before other fixtures reset it. Original recovery archive retained; original user saves untouched.

Evidence so far: prior progression 44/0; native chapter 24/0 covering both records, hints, channel guard, wrong answer recovery, both choices, mid-chapter and ending reload. Original route physically reached Session 03; the first extension tried crossing the reception desk after reload, corrected to the established side route. A recording motion assertion initially failed because screenshot waits advanced simulation without being counted; corrected to bound displacement by elapsed actor clock. These initial logs are retained, not acceptance runs. Final integration: script audit 86/0 broken; bus audit 0 unknown references; clean editor import; earlier progression 44/0; audio 39/0; headless Foley 14/0; native lighting 0 failures and one shadow light. Recorded native replay with final occlusion guard: 0 movement/ending failures, 1024 frames / 34.13 seconds at 30 FPS. Capture averages CPU 2.40 ms and GPU 3.34 ms exclude human acceptance and are not an integrated-GPU benchmark. Native Foley initially failed five temporary-material assertions while passing walk/run/landing/tile/PCM; diagnostic rerun passed 15/0, walk 424 ms/run 319 ms, peak 0.275915. Failure did not reproduce; root cause remains unproven, so retain this intermittent-fixture risk rather than claiming a fix. Diagnostic output is retained in the fixture for recurrence. Final diff whitespace check passes.

Captures: QA copy `session04-final.avi`, `qa/nightfall/s04-hero.png`, `s04-reference.png`, `s04-message.png`, `s04-erase.png`, `s04-final-{30,240,600}.png`. Hero/performer/retreat frames inspected. All logs and the earlier rejected runs remain in the QA copy. Full native Session 03 route and focused Session 04 run were separate executions with reload; do not describe this as an uninterrupted human playthrough.

Quality gate: interactions, state dependencies and recovery are tested; subjective intrigue, fear, memorable room art, Maya attachment and desire to continue need human first-play review. Native captures reveal visibly procedural props/body and texture repetition. The 8?12 additional minutes is an unverified design target, not a measured claim. Next work: playtest clue reasoning/discovery and natural reading time, refine booth/deck composition and gait from feedback, then record/approve performances and conduct headphone/speaker review. Later intake route/acts/endings are design only; do not call the full game complete.

Skills applied: efficient-coding-agent, godot-4-game-developer, godot-gdscript, godot-3d-essentials, game-designer, godot-game-qa; horror-narrative-designer, horror-level-designer, godot-audio, godot-animation.

---

# M2.8 development resumed - 2026-11-16

This section supersedes the checkpoint's missing-actor-integration finding. **M2.8 remains in progress; M2.9 has not started.** Resumed from HEAD e8f136f with pre-existing .gitignore/QA changes preserved.

- Live archive and broadcast now instantiate the existing `Double.tscn`; the recording suite creates its own fresh instance instead of duplicating a runtime-built figure. Existing event ownership, positions, reveal windows, retreat consequence, dialogue gates and final viewing guard remain in place.
- Encounter clocks drive actor pose/gaze, one imitation cue per apparition, archive gait and animation foot-contact audio. Finale playback resets the actor, retains the rise/turn and adds a delayed imitation. Completed-save reload still shows the figure. No geometry, practical-light values, flashlight settings, buses, save schema or progression changes.
- Preserved the current M2.8 two-step stopped tail (.22/.95 seconds), replacing pending moving echoes. Updated obsolete three-step assertions and added timing, one-shot scheduling and cleanup checks. This is an explicit retention of current behavior, not restoration of historical M2.7 three-step timing.
- Preview and native encounter images inspected: actor face and coat visible in the directed beam; model remains visibly procedural. This is not final art, gait or horror acceptance. No human listening performed and no actor recordings supplied.

Validation uses disposable source copy `C:/Users/prana/TMTD-Enhanced-QA/m28-resume-20261116` with custom profile `TMTD-Enhanced-QA/qa/nightfall/m28-resume-20261116`. Real user profile untouched. Logs/captures stay in that copy. Headless progression 44/0, audio 39/0, Foley 14/0 (425 ms walk / 317 ms run; headless peak zero is not an audible measurement). Sequential native opening 44/0. An earlier overlapping native opening/route pair shared the QA profile and produced reload failures; those runs are discarded as contaminated, with logs retained. Sequential native input route: 0 failures, 82.965 automated seconds, including Session 03 completion and reload. Native Foley: 15/0, walk 423 ms / run 313 ms, captured peak 0.278279. Script compile audit: 83 checked, 0 broken. Native archive/broadcast/finale captures inspected. Final passing logs contain no script/error diagnostics. Automated route duration is not human play duration; captured PCM level is not listening acceptance. `git diff --check` passes.

Remaining M2.8 acceptance: native gait/weight/imitation polish, face/texture provenance and art review, human headphone/speaker localization/mix review, record and approve nine voice performances then verify dialogue filters/timing. Next milestone remains M2.9 only after M2.8 acceptance. Playable endpoint remains Session 03 recovered; no later story is connected.

---

# MASTER RECOVERY CHECKPOINT — M2.8 — 2026-11-16

**Resume M2.8 from the files in this project. No new gameplay was implemented during checkpointing. Do not begin M2.9.** Read `GAME_STATE_CHECKPOINT.md` for playable endpoint, replay instructions and save semantics; read `AGENTS.md` for permanent engineering rules. All earlier handoffs remain below for provenance. Their old next steps, Git errors and missing-feature lists describe earlier states and are superseded here.

## Location and recoverability

- Project: `C:\Users\prana\TMTD-Enhanced-Work\enhanced-edition`.
- Private Enhanced repository only: `https://github.com/pranavpk-05/TMTD-enhanced.git`; branch main. Starting HEAD: `e4c3828` (M2.6). Existing pending changes include M2.7 and M2.8 together.
- Backup target: `C:\Users\prana\TMTD-Enhanced-Backups\TMTD-Enhanced-M2.8-Checkpoint-20261116-1732.zip`.
- Archive layout: `project/` complete necessary Godot source; `gameplay-saves/existing-user-profile/` original user saves; separately labeled verified test endpoints when checks pass; `checkpoint-audit/` source hashes, source diff/status, original save hashes, Git history bundle and fresh test logs/results. ZIP CRC and all source SHA-256 hashes must pass. Final ZIP size/hash and restoration result are in adjacent `.verification.json` and `.restore-verification.json` sidecars.
- Source `.uid` and asset `.import` sidecars are retained. `.godot/` is safely regenerated by 4.7.2. Source assets are included; old QA recovery ZIPs, redundant source-before trees, temporary QA captures/movies/audio/logs, caches, build outputs and secrets are excluded. Existing working files and saves are not deleted.
- The initial source snapshot contains 461 files, 47,376,938 bytes, before checkpoint docs/tool finalization, plus four real user save/backup files. A full Git history bundle was successfully created. The ZIP is a source-restorable project, not a newly exported release.

## Milestone history: implemented, with acceptance limits

| Milestone | Actual recorded work |
| --- | --- |
| M1 | Separate Nightfall main scene, subtitle incoming call, torch/transcript/log acquisition, tomorrow-dated log, three knocks, corridor unlock, objective and separate Nightfall checkpoint. Original Enhanced content retained. |
| M2 through pre-M2.6 | Connected forecourt/reception/corridor/101/control/archive; power link/feed/tape/source comparison/isolation; delayed footsteps, archive Double pressure/retreat, broadcast; working room doors, two shared CCTV feeds, room/prop/art reconstruction; west-service recording suite and session reveal with on-camera completion guard. Historical notes call several of these passes reconstruction/continuation/polish; **no reliable individual M2.1–M2.5 ledger exists**, so do not invent per-number completion. |
| M2.6 | Dark baseline/local practical lights, single shadow flashlight, zero Nightfall battery drain, beam-led archive reveal/glance shift, transparent-glazing shadow correction. Historical automated/native evidence exists below. |
| M2.7 | Bus layout, limiter, telephone/tape/occlusion routes, serialized approved-voice transport with timed-subtitle fallback, ducking, saved volume controls, authored audio encounter timing. Nine approved human performances still absent; emotional/listening acceptance incomplete. |
| M2.8 current | New articulated Double prototype and face texture; contact-driven material footsteps and jump/landing support. **New actor is not integrated into live encounters.** Milestone remains unfinished. |

Historical evidence below records M2.7 progression 44/0, audio 36/0 and a native input route with 0 failures. Those are prior-session results, not fresh M2.8 acceptance. Existing local M2.8 logs show native Foley 15 checks/0 failures, walk median interval 422 ms, run 319 ms, peak 0.2782786; preview reports 6,706 triangles and Idle/Walk/ImitateL/ImitateR states. Those logs were inspected during checkpointing; no human listening or visual acceptance is inferred from them.

## Actual M2.8 implementation and missing integration

`scenes/characters/Double.tscn` uses `scripts/visuals/double_actor.gd`. The script builds cached lofted meshes at runtime: shaped textured head/nose/socket profile, coat/lapels/cloth folds, articulated arms/elbows, modeled hands/fingers, hips/legs/knees and boots. `assets/characters/double/head_albedo.png` is present with its import sidecar. AnimationPlayer/AnimationTree state machine blends Idle, Walk, ImitateL and ImitateR; separate HeadLook pivot tracks the viewer with bounded yaw. Walk animation method tracks emit `foot_contact`; `reset_pose`, `imitate` and `pose` are available. This is procedural articulated original art, not a proven production skinned rig or imported motion-capture actor. The preview fixture instantiates it separately.

**Critical resume finding:** live `nightfall_effects.gd` still constructs the older capsule/coat/sphere-based figure; reconstruction duplicates that older figure for the final suite. Neither live script instantiates `Double.tscn` or drives its new pose/contact API. Thus the new animation/imitation/head tracking is present as a prototype, not delivered in the playable encounters. Do not delete either implementation during checkpoint restoration.

Player now emits `locomotion_sampled` after collision movement, with traveled horizontal distance, grounded/landing state and impact. Nightfall enables Space jump; shared default remains disabled. Ambience uses grounded distance and minimum contact spacing, resets stride while stopped/locked, and handles landing once. Own-body Foley uses a nonspatial PlayerFoley bus/player, with limited polyphony and gain/pitch variation. The sample bank loads three variants for concrete/tile/wood/metal/carpet (15 source WAVs, generator retained). Runtime floor tags currently use tile/concrete; all five are exercised by temporary test floors. Echo footsteps follow player footfall signals with delayed positions behind the listener; current stopped tail is **two**, not the older handoff's three. Echoes use the material sample bank. No fabricated actor speech is present: all nine voice manifest slots remain unapproved, use captions and require performances/rights approval.

Cinematic implementation already present: localized apartment knocks, flashlight archive reveal, source comparison, radio address/101 reply, broadcast interference, isolation-gated final playback, behind-glass rise/turn and final viewing guard. M2.7 transport holds progression until queued dialogue finishes. The new Double's animation and foot contacts are not wired into these sequences. Existing camera remains player-controlled.

## Exact pending source inventory and provenance

The initial Git diff is relative to M2.6, so it combines M2.7 with M2.8; Git alone cannot attribute every hunk to a distinct uncommitted milestone. `checkpoint-audit/initial-source-diff.patch` and `initial-git-status.txt` preserve the exact baseline. M2.8-specific work identifiable from source includes:

- Modified `scripts/player/player.gd`, `scripts/story/nightfall_opening.gd`, `scripts/story/nightfall_ambience.gd`, `scripts/story/nightfall_effects.gd` for locomotion/jump/Foley/contact behavior. Ambience/effects also contain M2.7 changes.
- New `scripts/visuals/double_actor.gd` and `.uid`, `scenes/characters/Double.tscn`, `assets/characters/double/head_albedo.png` and `.import`.
- New `scripts/audio/footstep_bank.gd` and `.uid`, `assets/audio/footsteps/{concrete,tile,wood,metal,carpet}_{0,1,2}.wav` and import sidecars, `tools/generate_footsteps.py`. Also preserve generated `air_exhale.wav` and its import sidecar; this extra asset is present but no live script reference was found during this inspection.
- New `tests/double_preview.gd`, `tests/nightfall_footsteps.gd` and their `.uid` sidecars. `tests/nightfall_lighting.gd.uid` is also pending and retained.
- Other pending M2.7/integrated source: `scripts/atmosphere/audio_mix.gd`, `scripts/story/nightfall_director.gd`, `scripts/story/nightfall_reconstruction.gd`, `scripts/story/nightfall_slice.gd`, `scripts/ui/nightfall_hud.gd`, `tests/nightfall_input_walk.gd`, `tests/nightfall_opening.gd`, `default_bus_layout.tres`, `resources/nightfall_voice_lines.json`, `assets/audio/voice/README.md`, `tests/nightfall_audio.gd` plus `.uid`, `.gitignore`, and this handoff.
- Checkpoint-only additions: `GAME_STATE_CHECKPOINT.md`, `AGENTS.md`, `tools/checkpoint_project.py`, `tools/checkpoint_validate.py`; this leading handoff section. No gameplay source was edited by this checkpoint task.

Some previously tracked QA PNGs were already modified. Their changes remain on disk; they are generated captures, excluded from the new source commit/ZIP. No cleanup/revert was performed. Source-manifest JSON enumerates individual filenames and hashes, including every WAV/texture/import sidecar, rather than relying on this grouped inventory.

## Architecture and constraints

Godot 4.7.2 stable official `ed1daf0bf`, GDScript, native GL Compatibility; 1280×720 base viewport. Main scene `res://scenes/slice/NightfallOpening.tscn` inherits reception and attaches Nightfall-only runtime geometry. `slice_flow.gd` supplies interaction/save contracts; `nightfall_opening.gd` adapts the story; `nightfall_slice.gd` owns boolean progression/objectives. Facility/reconstruction own geometry/doors/power/finale. `nightfall_director.gd` reuses shared scare ownership and persisted history; effects owns actor/audio/light staging. `nightfall_ambience.gd` extends the existing audio mix for voice transport, Foley and cue routing. HUD owns evidence/subtitles/pause/settings. No autoload section is configured in the current project; do not introduce one for checkpoint restoration. Shared legacy Enhanced scenes/systems remain preserved without being the current endpoint.

Keep one shadow-casting flashlight, low-energy local practicals, bounded emitters/polyphony, 4 Hz occlusion and proximity/power-gated CCTV with two shared feeds. No renderer changes, forced camera turns, synthetic actor substitute, new director or parallel story ownership. Save schema remains version 1 and original Enhanced saves remain separate. Archive source text/image/audio provenance documentation is retained where already supplied; head-texture approval/provenance needs review before release.

## Known issues and unfinished work

1. New Double prototype is not wired into live archive/broadcast/finale. Natural gait, weight, imitation timing, gaze, clothing/skin appearance and performance need native observation after integration.
2. All nine actor clips are absent/unapproved; dialogue uses timed subtitles. Human localization/intelligibility/fear/mix acceptance is pending. Current M2.8 gain choices and Foley test output are not final listening approval.
3. This remains a short investigation with nonlethal retreat, not complete chase AI or a verified 10–15-minute campaign. Story after Session 03 and later milestones are not implemented in the active route.
4. Checkpoints restore boolean progress, not player transform, animation, active event/audio/dialogue time. In-flight cinematic resumes by replay; do not promise exact suspension.
5. Historical certificate-store error persists on this machine; distinguish it from script/resource failures. Abrupt forced shutdown can report retained audio/resources; controlled fixtures drain audio.
6. Export presets/version strings retain legacy naming. No fresh Windows/Web export or browser persistence acceptance; no integrated-GPU benchmark or final human playthrough/listening test.
7. Prior milestone labels M2.1–M2.5 cannot be individually verified from the available ledger. Keep historical notes, source audit and Git history instead of inventing completion percentages.

## Exact resume priorities

1. Read these three checkpoint docs and audit results. Import the working `project.godot` with 4.7.2 Compatibility; F5 uses Nightfall. Preserve real saves before a new visit.
2. Review new actor in `tests/double_preview.gd` in a guarded disposable QA profile. Inspect front/face/gait/imitation before integrating. Locate `nightfall_effects.gd` figure creation and `nightfall_reconstruction.gd` duplication/turning calls.
3. With user authorization to resume development, finish M2.8 by integrating the existing actor into the shared encounter ownership and finale, driving its pose/reset/imitation/contact API without duplicating directors or changing progression. Preserve current staging and old source until replacement is verified.
4. Re-run progression/audio/Foley/input-route tests in isolated saves, then native archive/broadcast/finale observation. Listen on headphones/speakers; tune from evidence. Record/approve the nine performances and verify filters/ducking/subtitle synchronization when assets are supplied.
5. Update current handoff with actual results and only then assess remaining M2.8 acceptance. Do not begin M2.9 from this checkpoint request.

## Fresh checkpoint validation and Git outcome

Fresh checks ran on a disposable source copy. Working gameplay source/configuration and real saves were untouched.

| Fresh check | Actual result |
| --- | --- |
| Clean restored source import, 4.7.2 headless | Exit 0, no error diagnostics |
| `nightfall_opening.gd` | **44 checks, 1 failure**, exit 1: `steps continue after stop` |
| `nightfall_audio.gd` | **36 checks, 1 failure**, exit 1: `three extra footsteps continue after stopping` |
| `nightfall_footsteps.gd` headless | **14 checks, 0 failures**, exit 0; walk interval 428 ms, run 317 ms; dummy/headless native_peak=0 is not audible PCM validation |
| `nightfall_input_walk.gd` headless | **0 failures**, exit 0; 82.393 automated seconds; all physical movement/E interactions, suite endpoint and reload exercised |
| Endpoint save inspection | Verified true `finished`, `session_revealed`, `isolated`, `decoded`, power/link/tape, source auditions and room-door flags; copied supported in-game save and `.bak` to `gameplay-saves/verified-input-route-endpoint/` |

Both failing tests expect old stopped-footstep queue behavior (three steps / retained pending step); current code clears pending copies and schedules two at .22/.95 seconds. This mismatch is preserved as found, not fixed or hidden. Resolve the intended behavior with the current design before adapting code/tests during M2.8. The full input route still reaches and reloads completion. Headless validation establishes progression, not presentation or audible quality.

The fixture initially looked for its save at the requested absolute custom-user path, but Godot sanitized its drive colon and prefixed APPDATA. A one-shot Godot `OS.get_user_data_dir()` probe located the real isolated path; completed flags and route log were verified before copying the actual files. No JSON state was authored. Exact path is in archive provenance. Checkpoint tooling/permanent instructions now use a relative isolated namespace under APPDATA. Original custom user directory remains unchanged.

Checkpoint commit **`6e8fd2a2a89b4dbf6db4beee4f371b93a83b4697`**, message `WIP M2.8 - Complete playable game and development checkpoint`, successfully created (67 files). **Push to the verified Enhanced `origin/main` succeeded**, updating `e4b3828..6e8fd2a`. A small follow-up documentation/tooling commit records this outcome; its final HEAD is recorded in the archive's `checkpoint-audit/final-head.txt`. Final push status is in `checkpoint-audit/publication-result.txt` and the final user report. No original-demo repository was touched.

Generated QA PNG modifications predate this checkpoint and remain unstaged on disk; they are intentionally not gameplay changes in the checkpoint commit. `qa/checkpoint-session.json` is local tool state, excluded from staging/archive. All required source/docs/assets are committed. The archive carries the initial full Git history bundle plus an incremental checkpoint-commit bundle, the final source snapshot and manifests. To reconstruct Git history from bundles, clone the initial `history.bundle`, then fetch `checkpoint-commits.bundle` and check out its recorded final HEAD; do not overwrite a live checkout or profile.

Final CRC/hash verification and fresh import/startup from the actual extracted ZIP are recorded in the adjacent archive verification sidecars. They are the authoritative final recovery result; the archive source/audit was sealed before the ZIP could test itself. No more gameplay work is authorized by this task.

---

# M2.7 - Cinematic audio and psychological encounter pass

**Implemented audio transport/mix and encounter staging; human performances are still missing.** No human recordings or approved licensed speech were available. No robotic voice substituted. Nine exact recording slots, performance directions and approval/rights requirements are in `assets/audio/voice/README.md`; `resources/nightfall_voice_lines.json` is the runtime source of truth. Missing/unapproved files use timed subtitles, not synthetic acting. Recovery: `qa/nightfall/before-m27-audio.zip`; older archives retained.

## Changes

Reused the existing Nightfall ambience adapter, shared audio_mix volume/persistence functions and scare director. No second horror director. Added `default_bus_layout.tres`: Master limiter (-1 dB ceiling), Music/Ambience/Effects/Dialogue controls, telephone band-pass (280-3400 Hz), restrained tape low-pass (6200 Hz), subtle room reverb, and muffled/attenuated occluded routes. Four pooled emitters cover local creaks, movement and distant impacts. Active spatial sources receive bounded 4 Hz wall-ray checks. No new dependencies or external samples.

Dialogue is serialized, bounded and deduplicated. Captions resist incidental notice replacement; pause freezes audio/caption clocks. Long approved clips can finish before the broadcast/final card releases progression. Opening-call consumption uses existing Nightfall boolean checkpoint state; recordings can be deliberately replayed. Unfinished finales can be revisited, finished events do not restart on load. Volume preferences persist in separate `user://nightfall-audio.cfg`, with Master/Music/Ambience/Effects/Dialogue sliders in the existing pause panel. Existing Enhanced settings and saves are retained.

Four distinct authored moments:
- Player footfalls generate delayed copies behind the listener, with uneven .38/.53/.46s delay and three extra footfalls only after stopping. Bounded polyphony preserves tails.
- Broadcast: address from the control receiver, followed by a separate reply from 101. Speech remains subtitle-only until the two actor clips are approved.
- Archive: a localized creak precedes the established flashlight reveal; no new light changes or repeated stinger.
- Recording suite: mechanical activation, old-session line, deliberate pause and answer behind the glass; silence/recovery follows the existing authored reveal. Human voice files are required for the intended emotional result.

Quiet/unease/pressure/disturbance/silence/payoff/recovery derive from current director/finale state. No frequent random-noise loop or continuous music was added. Dialogue ducks the ambience group 14 dB and effects 6 dB; faders remain user-controlled. Original source-level measurements informed own-step/door/movement gains; these remain listening-review targets, not an approved final mix.

## Validation / evidence

Godot 4.7.2, native Compatibility, RTX 3050. Audio fixture: **36 checks / 0 failures headless and native** (approval/rights guard, queue order/dedup, real test-stream routing, pause/resume, occlusion/restoration, footfall delay/tail, ducking, cancellation, distant-load cue guard, volume and call history reload). Test playback uses original project SFX solely to test transport; it is not an actor asset. Existing progression fixture: **44 checks / 0 failures**; accelerated handler tests now advance the dialogue transport rather than bypass its guards.

Full physical movement/E-key route: **0 failures**, including source comparison, broadcast, isolation, final reveal and checkpoint reload. Video: `qa/nightfall/m27-route.avi`, 1280x720 / 30 fps, **2551 frames / 85.033s**, approximately 100 MB, with stereo PCM audio. Reading and steering are automated; not human play duration. Movie Maker wall-clock timing is slower than playback and must not be reported as game runtime. Recorder reported ~2.22ms CPU render / ~3.62ms GPU render per frame; encoding adds overhead, so this is not ordinary laptop FPS acceptance.

RIFF/PCM analysis: non-silent stereo track, peak approximately **-20.89 dBFS**, full-recording RMS **-49.81 dBFS**, **0 saturated samples**. Quiet mix/long silences contribute to low RMS; this is not LUFS or proof of perceived loudness/fear. `m27-recording-metrics.json` records measurements. Human listening is required for localization, filtering/intelligibility once actors arrive, relative level, loop seams and emotional impact. No listening claim is based on playback flags.

M2.6 preserved: geometry, lighting sources/values, renderer, torch and puzzles unchanged. Repeated paired captures `qa/nightfall/m27-{reception,corridor,apartment,archive}-{off,on}.png` match all four M2.6 measured OFF/ON luminance values **exactly (delta 0)**. Current pause-controls capture: `qa/nightfall/m27-audio-settings.png`. Compile check: 79 scripts / 0 broken; bus audit: 0 unknown references; resource audit: 224 files / 0 errors or warnings. Known root-certificate-store diagnostic remains. Integrated-GPU and exports untested.

Source: `scripts/story/nightfall_ambience.gd`, `nightfall_director.gd`, `nightfall_effects.gd`, `nightfall_slice.gd`, `nightfall_reconstruction.gd`; reusable `scripts/atmosphere/audio_mix.gd`; `scripts/ui/nightfall_hud.gd`; new bus layout/voice manifest/actor brief; `tests/nightfall_audio.gd`, `nightfall_opening.gd`, `nightfall_input_walk.gd`; `.gitignore`. Captures, movie, profiles, logs and recovery archives stay local.

Skills read/applied: efficient-coding-agent (targeted source changes/checks); godot-4-game-developer (existing ownership/lifetimes); godot-audio (real bus layout, positional players, filtering, saved sliders and bus audit); game-designer (authored anticipation, silence, response and recovery); godot-game-qa (isolated profiles, playback tests, native route/video, explicit human-listening limits). Official limiter API checked at https://docs.godotengine.org/en/4.7/classes/class_audioeffecthardlimiter.html . No skill installs attempted.

Commit/push blocked: verified fetch/push origin is `https://github.com/pranavpk-05/TMTD-enhanced.git`. The single explicit source-only `git add` attempt failed creating `.git/index.lock` with permission denied. No commit or push occurred; no retry or network workaround attempted. No original-demo remote used. Remaining priority: record/approve the nine performances, then conduct headphone/speaker playtests and tune from that evidence. Do not call the vocal horror experience complete until those assets and listening acceptance exist.

---
Previous handoff follows.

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
