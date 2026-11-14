# Phase 6 preflight and regression audit

`45/69` was shorthand for two independent suites, not a fraction. Historical
Phase 3 log: 45 passed, zero failed. Historical Phase 4: 69 passed, zero failed.
Both explicitly skipped mouse capture under headless mode. No failed or
unexecuted numbered assertions were found. Each suite reached its result line.
Pre-implementation reruns produced the same totals; Phase 5 produced 128/0.
There was no genuine Phase 3 or Phase 4 gameplay regression to fix before AI.

All individual passed, failed and not-run names from historical and final logs
are in regression-checks.json. The old native Phase 5 result of 126 is also a
zero-failure run. It predates three warning-presence assertions in the current
suite: the current headless suite has 128 checks and the native suite adds mouse
look for 129. Different suite versions explain that historical count difference.

Final results: Phase 3 headless 45/0, Phase 4 headless 69/0, Phase 5 headless
128/0 and native 129/0. AI 77/0 headless and native; full survival 88/0 headless
and native; packed-resource/native-engine smoke 10/0. None of these counts imply
human playtesting or browser/packaged-Windows validation. Each assertion is in
the associated log and JSON list. Native tests used Compatibility/OpenGL 3.3 on
the available NVIDIA RTX 3050. Profiles/saves were isolated inside this phase.

Initial AI-agnostic route trials are retained in progression.log and
progression-run.log: continuing slowly after deliberately tripping both noise
hazards caused capture and cascading assertions. This was not a failure of the
original Phase 5 scene. The threat-enabled survival suite now follows actual
countermeasure/retreat choices; the original deliberate hazard-trip regression
still runs unchanged in RememberingCourt. Early custom-route failures from
incorrect key/link aim points and out-of-reach trace were corrected in test
fixtures; real ray range was not weakened. Early AI quiet-noise fixtures exposed
a same-state timer-refresh issue, fixed in round.gd and rerun with actual movement.

The first isolated pack probe failed 8/8: script-only dependencies were omitted
by scene-filtered export. Seven state cues were new; the omitted hazard script
was pre-existing. Explicit selected resources fixed the issue, demonstrated by
pack-final.log loading the compiled scene and graph from the new pack with no
source-project fallback. Export success alone had not established pack integrity.

Final logs retain the managed-environment root certificate-store diagnostic.
No final script, missing-resource, assertion or leak errors remain. Abrupt initial
--quit-after smoke termination leaked transient objects; properly drained test
shutdowns do not. Browser gesture/audio/persistence, broad hardware profiling,
Windows export template availability, human listening and comfort are not run.

A final hearing-boundary fixture verified that a missed generator pulse cannot
discard encounter D. Startup pulses now repeat every three seconds until heard;
source audio, out-of-range rejection and later in-range reception pass in both
77-check final AI runs. The 88-check native/headless survival routes and packed
resource smoke were rerun after this fix.
