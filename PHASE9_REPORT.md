# Phase 9 resume report

2026-11-10 / 0.9.0-phase9 / Godot 4.7.2 Compatibility.
All work confined to enhanced-edition/.

## Recovered state

No Git repository is available. Compared current files against the saved
qa/phase9/baseline.json hashes before editing. Saved changes were project version,
export resource lists, ThreatCourt score wiring and ScareEffects enhancements.
New saved files were score.gd/UID, score_runtime.gd/UID, generate_score.py and three
score WAVs with import descriptors and measurements. These were retained.

Completed implementation includes seven threat-state mixes, looping stems,
Music slider/unlock integration, safe-room attenuation, final-route buildup,
scare hush and isolation/ending shutdown. Psychological beats include softer
second-source responses for occupied_wall/west_echo and shadows disappearing on
look-away without reappearing. Existing eleven-event cooldown, cancellation,
discovery and persistence contracts remain. Prior logs recorded 28 score checks
headless/native and 29 packaged-resource checks. No completed work was restarted.

## Resume changes

Reproduced two remaining score defects: paused inspections changed mix gains,
and anticipatory hush ignored the scare director's four-second resume grace.
Fixed only score ownership: freeze gains while paused and require readiness and
expired resume grace before anticipatory hush. Expanded tests protect both rules,
the subsequent hush, and permanent look-away shadow disappearance.
The initial shadow test aimed sideways rather than away; corrected the fixture,
not working scare behavior. Headless test teardown now gives the audio worker time
to release voices, following the existing atmosphere suite pattern.

Progress and audio documentation now describe the saved Phase 9 implementation.
No AI, movement, puzzle, checkpoint, ending, art or audio asset was replaced.

## Verification

Isolated APPDATA under qa/phase9/audit/phase-3/resume-profile protects player saves.
Commands use --path . --fixed-fps 60 --script res://tests/<suite>.gd, with
--headless for headless runs. Evidence is in qa/phase9/resume-*.log.

| Scenario | Result |
| --- | --- |
| Score and psychological effects | 33 checks, headless and native |
| Atmosphere catalogue and cancellation | 55 checks, headless |
| Threat-enabled progression | 88 checks, headless |
| Finale progression | 136 checks, headless |

All assertions pass. Existing Windows root-certificate diagnostic persists.
Native execution verifies runtime behavior, not perceived audio quality.

## Remaining acceptance

Human listening must assess loop seams, threat-cue intelligibility, spatial
responses, loudness and scare pacing on headphones/speakers. Actual HTTPS browser
gesture/audio/pointer-lock/persistence testing remains unperformed. Prior packaged
artifacts predate these resume fixes; no new release or deployment is claimed.
Phase 9 implementation is resumed and tested, but presentation/platform acceptance
is still partial.
