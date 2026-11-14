# Phase 10 changed files
- scripts/story/six_evidence.gd: new portrait-backed evidence extension and comparison.
- scripts/threat/threat_flow.gd: inspection integration and locked-input guard.
- scripts/ui/slice_hud.gd: restore original drawing after portrait inspection.
- scripts/finale/finale.gd: optional reconstructed-evidence ending codas.
- tests/six_runtime.gd: 13 behavioral/asset checks.
- assets/story/portraits/*.import: Godot-generated import descriptors, original JPGs untouched.
- qa/phase10/source-before/: recoverable pre-edit source copies.
- qa/phase10/*.log and audit/: executed test evidence and isolated profiles.
- PHASE10_REPORT.md, qa/phase10/FILES_CHANGED.md, qa/phase10/RELEASE_TEST_STEPS.md: checkpoint and acceptance documentation.

Continuation additions/changes:
- scripts/story/physical_photos.gd: seven physical mounts and three milestone changes.
- scripts/threat/threat_flow.gd: deferred physical-photo setup.
- scripts/ui/slice_hud.gd: scrollable long description.
- tests/six_runtime.gd: audio-worker teardown drain and six physical-photo assertions.
- export_presets.cfg: explicitly package story scripts and five portraits for both targets.
- qa/phase10/continuation-*.log, leak-before/after.log, native-six.log, export-pack*.log, pack*.log and phase10.pck: validation artifacts (retain failed attempts as evidence).

Final pass files:
- scripts/atmosphere/scare_catalog.gd: four discovery-gated character beats.
- scripts/atmosphere/scare_effects.gd: shutter and timed character reveals.
- scripts/atmosphere/ambience.gd: additional existing spatial detail sounds.
- assets/audio/atmosphere/camera_shutter.wav and import: original synthetic mechanical shutter.
- scripts/story/physical_photos.gd: crease, sleeve and contact-strip geometry.
- Five mapped portrait .jpg.import descriptors: 1024 size cap and mipmaps.
- tests/six_runtime.gd: expanded to 43 checks.
- tests/loading_profile.gd: native load/instantiate/ready/texture-memory measurement.
- export_presets.cfg: shutter explicitly included in both targets.
- qa/phase10/final-*.log, loading-baseline.log, loading-after.log, phase10.pck: final evidence/build artifacts.
- qa/phase10/implement_horror.py, refine_prints.py, add_scare_checks.py: historical implementation recipes; do not rerun (not idempotent).
