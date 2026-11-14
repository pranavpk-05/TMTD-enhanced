# Phase 6.5 files changed

All paths relative to enhanced-edition/.

Baseline: qa/phase6_5/baseline.json. Source hashes: source-audit.json.
No source removals. Cache, build output and isolated profiles are excluded.


## Modified existing source/docs


- .gitignore
- DEVELOPMENT_PROGRESS.md
- export_presets.cfg
- project.godot
- scenes/threat/ThreatCourt.tscn
- scripts/systems/checkpoint.gd
- scripts/threat/threat_flow.gd


## Created source/docs/assets


- AUDIO_IMPLEMENTATION.md
- HORROR_AMBIENCE_DESIGN.md
- PHASE6_5_REPORT.md
- SCARE_EVENT_DESIGN.md
- assets/audio/atmosphere/README.md
- assets/audio/atmosphere/annex.wav
- assets/audio/atmosphere/annex.wav.import
- assets/audio/atmosphere/apartment.wav
- assets/audio/atmosphere/apartment.wav.import
- assets/audio/atmosphere/corridor.wav
- assets/audio/atmosphere/corridor.wav.import
- assets/audio/atmosphere/creak.wav
- assets/audio/atmosphere/creak.wav.import
- assets/audio/atmosphere/generator.wav
- assets/audio/atmosphere/generator.wav.import
- assets/audio/atmosphere/interruption.wav
- assets/audio/atmosphere/interruption.wav.import
- assets/audio/atmosphere/knock.wav
- assets/audio/atmosphere/knock.wav.import
- assets/audio/atmosphere/maintenance.wav
- assets/audio/atmosphere/maintenance.wav.import
- assets/audio/atmosphere/pipe.wav
- assets/audio/atmosphere/pipe.wav.import
- assets/audio/atmosphere/reception.wav
- assets/audio/atmosphere/reception.wav.import
- assets/audio/atmosphere/shift.wav
- assets/audio/atmosphere/shift.wav.import
- assets/audio/atmosphere/soft_step.wav
- assets/audio/atmosphere/soft_step.wav.import
- assets/audio/atmosphere/wind.wav
- assets/audio/atmosphere/wind.wav.import
- scripts/atmosphere/ambience.gd
- scripts/atmosphere/ambience.gd.uid
- scripts/atmosphere/audio_mix.gd
- scripts/atmosphere/audio_mix.gd.uid
- scripts/atmosphere/generate_audio.py
- scripts/atmosphere/scare_catalog.gd
- scripts/atmosphere/scare_catalog.gd.uid
- scripts/atmosphere/scare_director.gd
- scripts/atmosphere/scare_director.gd.uid
- scripts/atmosphere/scare_effects.gd
- scripts/atmosphere/scare_effects.gd.uid
- scripts/atmosphere/threat_audio.gd
- scripts/atmosphere/threat_audio.gd.uid
- tests/atmosphere_runtime.gd
- tests/atmosphere_runtime.gd.uid


## Created QA evidence and inventory


- qa/phase6_5/FILES_CHANGED.md
- qa/phase6_5/MANUAL_WEB_CHECKLIST.md
- qa/phase6_5/atmosphere-headless.log
- qa/phase6_5/atmosphere-native.log
- qa/phase6_5/audit_sources.py
- qa/phase6_5/baseline.json
- qa/phase6_5/captures/corridor-dip.png
- qa/phase6_5/captures/progression/drawing-a.png
- qa/phase6_5/captures/progression/drawing-c.png
- qa/phase6_5/captures/progression/first-sighting.png
- qa/phase6_5/captures/progression/maintenance-boundary.png
- qa/phase6_5/captures/progression/safe-annex.png
- qa/phase6_5/captures/service-shadow.png
- qa/phase6_5/court_runtime.log
- qa/phase6_5/export-web.log
- qa/phase6_5/import-final.log
- qa/phase6_5/import.log
- qa/phase6_5/memory-native.log
- qa/phase6_5/memory_runtime.log
- qa/phase6_5/pack-before-fix.log
- qa/phase6_5/pack.log
- qa/phase6_5/pack_probe.gd
- qa/phase6_5/progression-native.log
- qa/phase6_5/slice_runtime.log
- qa/phase6_5/source-audit.json
- qa/phase6_5/threat-runtime.log
- qa/phase6_5/threat_progression.log
- qa/phase6_5/threat_runtime.log


## Local build outputs (ignored)


- builds/phase6_5-web/index.audio.position.worklet.js
- builds/phase6_5-web/index.audio.worklet.js
- builds/phase6_5-web/index.html
- builds/phase6_5-web/index.js
- builds/phase6_5-web/index.pck
- builds/phase6_5-web/index.png
- builds/phase6_5-web/index.wasm


Profiles under qa/phase6_5/audit/, local/ and pack-sandbox/ are transient.
The original references/deployment were not edited. No Git repository was pushed.
