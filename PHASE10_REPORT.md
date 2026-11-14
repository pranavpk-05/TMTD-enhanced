# Phase 10 — implementation checkpoint (PARTIAL)

## Implemented
New scripts/story/six_evidence.gd extends actual ThreatCourt interactions. Twelve existing inspection points now show supplied portraits and additional narrative without replacing original clue text. Five portraits are preloaded through the scene dependency graph. Inspection restores Tara's drawing texture when reopened, preventing portrait contamination.

Reception board: six signatures and early flirting. Sealed partition: Mishal's address. Apartment photo: group teasing and Mathew learning to listen. Apartment note: Sheethal's reply and his loneliness. Warning plate: Pranav's actual component locations and SERVICE instructions. Trace: rescue chronology. Intercom replay and staff evidence: Zia's concealment and uncut call. Annex: promise and approaching silhouette testimony. Powered archive: photographer's final recording transcript and negative recovery. Maintenance log: residential-feed discrepancy. Finale map: exact Mathew inscription and evidence comparison.

Actual gameplay: inspect the sealed partition with an acquired, lit, charged torch to record the address; inspect the trace; retrieve the existing powered archive recording; compare the finale map. Three-character evidence unlocks six_reconstructed. Missing prerequisites produce retry guidance without consuming items. Boolean evidence persists in the existing validated memory checkpoint. Reconstruction adds an ending coda; all original ending conditions remain unchanged. This extension is currently optional, not a mandatory ending gate.

## Continuity
The six knew the building before the 18 July 2008 evacuation and investigated its false storage designations. Mishal's sealed service-partition room is distinct from Tara's 101A. Pranav's attempted restoration and Mathew's attempted rescue overlap Tara and Mina's call. Zia muted a public channel to conceal Mishal's residence, not the retained local recording. Vora's bypass, Anika's incomplete clearance and later false re-entry remain intact. The photographer documents the same failure and returns for the negatives; Sheethal preserves the recovered sleeve. Their subsequent fates are not exhaustively established here. The present camera image is described in text as the imprint learning Anika, not proof of time travel, reincarnation or an earlier visit.

## Asset mapping
mathew.jpg -> Mathew; mishallll.jpg -> Mishal; pranav.jpg -> Pranav; sheethal.jpg -> Sheethal; zia.jpg -> Zia.
Snapchat-370665162.jpg remains absent. Project search found jual.jpg; visual inspection confirms a portrait but cannot establish the developer's intended character assignment. It is not used. No faces were generated or altered. Fictional roles do not describe the real photographed people.

## Verification executed
Godot 4.7.2 Compatibility, isolated APPDATA under qa/phase10/audit/phase-3.
- Import: no script errors found; existing root-certificate-store diagnostic.
- Score regression: 42 checks, zero failures (score.log).
- New evidence behavior: 13 checks, zero failures (six.log). Covers five textures, missing evidence, torch gate, archive gate, reconstruction, original text preservation, checkpoint validation and drawing restoration. This fixture reports 20 ObjectDB leaks and 7 retained resources at teardown; unresolved, not a clean diagnostic pass.
- Named route: 136 checks, zero failures (finale.log), before the final coda addition.
- Private route: 132 checks, zero failures (private.log), after coda addition. Existing test does not exercise the optional reconstructed coda.
No human playtest, native visual inspection, listening, HTTPS browser, exported pack or packaged Windows validation performed in this checkpoint. No performance improvement measured or claimed.

## Remaining work / next action
This is a real gameplay implementation checkpoint, NOT completion of the requested phase.
1. Fix new test teardown and add input-driven coverage of optional reconstruction, reload and both codas; rerun named route on final source.
2. Inspect portrait/text UI at native resolution: appended text can exceed the current fixed panel; provide scrollable readable inspection before acceptance.
3. Add distinct physical prints/contact sheets through the route and three persistent authored image transformations. Current portraits appear only in inspection, not world meshes. Final camera revelation is text only.
4. Confirm sixth portrait; add its actual image and authored reveal.
5. Complete mandatory negative contribution to finale without breaking legacy saves or existing ending tests; expand recurring character interactions and chronology evidence.
6. Extend existing scare/ambience owners. No new audio, scares, lighting, particles, distortion or Round animation implemented here; Phase 9.5 remains intact.
7. Profile loading and reload stalls, then optimise measured causes. No new profiling performed.
8. Run remaining original regressions, packaged Web tests, native visual/listening checks and platform release checklist.

All source changes are inside enhanced-edition. No deployment. No root Git repository is available. Pre-edit copies of changed existing scripts are under qa/phase10/source-before. Originals and reference projects were not edited.

## Continuation checkpoint — physical prints and teardown
Supersedes earlier outstanding items where noted below. Prior story, gates and codas retained.

- Diagnosed teardown with --verbose: leaked objects were exclusively WAV streams/playback objects (leak-before.log). Added the existing score-suite convention of 400 ms wall-clock audio-worker drain after freeing the scene. Same fixture now ends without ObjectDB/resource warnings (leak-after.log). This is accelerated harness shutdown timing evidence, not a claim that every application lifecycle is leak-free.
- Added scripts/story/physical_photos.gd: seven paper-backed, annotated portrait mounts at apartment photo, sealed partition, maintenance warning, security staff evidence, annex, trace and archive. Existing interaction bodies retain ownership. These are small mounted prints; bespoke drawers, multi-face contact sheets and negative-film artwork are still outstanding.
- Three deterministic changes derive from saved memory: reading Sheethal's note shifts/tilts Mathew's print; reading the trace removes Mishal from the sealed-partition print; obtaining negatives adds a dark imprint on the annex photograph. Refresh occurs after inspection closes and on scene construction. No flash, damage, timer or random mutation is introduced. The silhouette is a simple physical overlay, not a newly generated face.
- Long inspection descriptions now scroll within a 160-pixel reading region. Native readability and placement review remain required.
- Found and fixed a real export regression: resource-selection presets omitted both new story scripts and all five portraits. Added explicit entries to both presets. Initial pack test printed 10/0 despite script failures; it is NOT accepted. Fixed isolated pack probe reports 10/0 without those script errors (pack-fixed.log). Attempt to run six_runtime externally against the pack was blocked by its absent test-script base; pack-six.log is not a pass.

Executed continuation results: evidence + transformations 19/0 headless; native rendered evidence 19/0; score 42/0; named 136/0; private 132/0. Ending/score runs preceded only the scroll-container UI patch and export-list patch; native evidence ran after the UI patch. No human visual review claimed. Transformation tests cover initial Mishal visibility, all three changes and idempotence; full reload/input-route coverage remains outstanding.

Current remaining scope: character scare/audio additions, bespoke physical photo variants, performance profiling and optimisation, portrait mapping confirmation, full native visual review, all remaining regressions, HTTPS acceptance and Windows packaging. No new performance measurement or optimisation was made. Sixth-image search still finds jual.jpg only; mapping remains unconfirmed. This checkpoint is stable in exercised scenarios but Phase 10 remains PARTIAL.

## Final implementation pass — character horror and measured texture reduction
Preserved all previous story interactions, seven mounts, three transformations, saved progression, comparisons and both endings.

Added four authored catalogue beats using existing scare director, Effects emitter and score hush:
- six_promise: after Sheethal's note, shutter from the apartment beyond the photograph.
- six_missing: after the plant trace, knock and restrained sealed-panel movement near Mishal's portrait.
- six_intercom: after Zia's replay evidence, 0.75-second anticipatory silence then spatial electrical interruption and brief silhouette.
- six_negative: after obtaining negatives, shutter and shadow/silhouette in the service corridor, connecting the historical photographic imprint with present space.
All inherit discovery, proximity, 38-second aftermath cooldown, persisted consumption, safe-area exclusion, threat/inspection cancellation and reduced-effects suppression. No damage or AI hearing stimuli added. No rapid camera flash or voice impersonation. Zia's words remain written evidence; the audio is interference, not recorded speech.

Added original deterministic procedural shutter WAV (0.5 seconds, mono 22.05 kHz); generation recipe is retained in qa/phase10/implement_horror.py. Added soft domestic footsteps and electrical interruption to existing rotating environmental details, preserving six regional beds, current bus ownership and adaptive piano/strings/bass. No parallel audio architecture.

Print refinement: paper-edge crease on mounted prints, dark perforated archive sleeve, three-portrait contact strip on maintenance evidence. All original JPEGs untouched. These remain modest procedural props, not photorealistic film restorations. No replacement faces generated.

Native loading investigation (same three-instantiation workload, one before/after run): resource load 1182.449 -> 822.761 ms; first instantiate 7.313 -> 6.922 ms; first scene-ready interval 2469.543 -> 2467.296 ms. Texture memory 96,429,230 -> 33,799,358 bytes. Five portrait import descriptors now cap longest edge at 1024 with mipmaps. Original full-resolution source retained. Readiness includes scene setup and two rendered frames; it does not isolate shader compilation, GPU upload or audio loading. Cache/order variation and added paper geometry limit timing attribution. Memory reduction is measured; initial readiness remains effectively unchanged. Prior gameplay stalls are NOT resolved by this measurement. Detailed particle/audio/per-frame and live-route profiling remains required.

Final executed results:
- Evidence/transformations/character effects: 43/0 headless; native result in final-native.log.
- Soundtrack 42/0; atmosphere catalogue/cancellation 63/0.
- Named ending 136/0; private ending 132/0.
- Rebuilt Web pack isolated runtime 10/0 (final-pack.log), with explicit shutter inclusion in both presets.
Headless final logs have no reported script errors or teardown leaks; existing root-certificate-store diagnostic remains. Native automated execution is not human visual/audio acceptance.

Sixth portrait remains unresolved: supplied directory contains jual.jpg, no Snapchat-370665162.jpg. No evidence confirms its intended role. Not assigned.

Remaining acceptance: human print composition/readability and texture quality review; fear/pacing and headphone/speaker listening; actual HTTPS browser and Windows packaged testing; full original regression battery beyond suites above; save/reload visual transformation route; causal diagnosis of remaining startup/gameplay stalls. Optional six-evidence reconstruction and text-only final camera image remain earlier scope limitations. No deployment; renderer and single-thread Web unchanged.
