# Phase 7 files changed

All paths are relative to enhanced-edition/.

Baseline: qa/phase7/baseline.json. Hash evidence: qa/phase7/source-audit.json.
No source deletions. No original reference/deployment edits. Generated caches and isolated save/template profiles are transient and excluded.

## Modified existing files

- .gitignore — Ignore isolated Phase 7 profiles/template cache and pack sandbox.
- DEVELOPMENT_PROGRESS.md — Phase 7 implemented scope, tests and remaining acceptance work.
- README.md — Current build instructions, verification links and partial acceptance status.
- export_presets.cfg — Include all visual preloads/maps/shader in both presets; update Windows metadata.
- project.godot — Update build version only; Compatibility/input/main scene retained.
- scenes/threat/ThreatCourt.tscn — Add scene-local Visuals node; retain inherited gameplay and atmosphere.

## Created source/assets/docs

- PHASE7_REPORT.md — Implementation, exact evidence, measurements, limitations and partial status.
- assets/materials/README.md — Material-map provenance, channels, import and integration notes.
- assets/materials/cloth.png — Original 256-square surface colour/roughness map for the named material.
- assets/materials/cloth.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- assets/materials/cloth_normal.png — Original 256-square normal map for the named material.
- assets/materials/cloth_normal.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- assets/materials/metal.png — Original 256-square surface colour/roughness map for the named material.
- assets/materials/metal.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- assets/materials/metal_normal.png — Original 256-square normal map for the named material.
- assets/materials/metal_normal.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- assets/materials/plaster.png — Original 256-square surface colour/roughness map for the named material.
- assets/materials/plaster.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- assets/materials/plaster_normal.png — Original 256-square normal map for the named material.
- assets/materials/plaster_normal.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- assets/materials/terrazzo.png — Original 256-square surface colour/roughness map for the named material.
- assets/materials/terrazzo.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- assets/materials/terrazzo_normal.png — Original 256-square normal map for the named material.
- assets/materials/terrazzo_normal.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- assets/materials/timber.png — Original 256-square surface colour/roughness map for the named material.
- assets/materials/timber.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- assets/materials/timber_normal.png — Original 256-square normal map for the named material.
- assets/materials/timber_normal.png.import — Godot texture import settings; mipmaps and portable lossless maps.
- scripts/visuals/atmosphere_visuals.gd — Distance-gated CPU dust, hanging cable and door-handle motion.
- scripts/visuals/atmosphere_visuals.gd.uid — Godot-generated stable script/shader UID sidecar.
- scripts/visuals/court_lighting.gd — Shared light direction, power-linked SERVICE practicals and quality scaling.
- scripts/visuals/court_lighting.gd.uid — Godot-generated stable script/shader UID sidecar.
- scripts/visuals/environment_dressing.gd — Eight room/connector groups of noncolliding environment detail.
- scripts/visuals/environment_dressing.gd.uid — Godot-generated stable script/shader UID sidecar.
- scripts/visuals/generate_surfaces.py — Reproducible original offline texture generation; no runtime Python.
- scripts/visuals/material_library.gd — Share surface materials and override existing render meshes.
- scripts/visuals/material_library.gd.uid — Godot-generated stable script/shader UID sidecar.
- scripts/visuals/prop_details.gd — Attach frames, supports, generator/door/torch/pot render detail.
- scripts/visuals/prop_details.gd.uid — Godot-generated stable script/shader UID sidecar.
- scripts/visuals/prop_kit.gd — Reusable per-room MultiMesh decorative box/pipe builder.
- scripts/visuals/prop_kit.gd.uid — Godot-generated stable script/shader UID sidecar.
- scripts/visuals/round_presentation.gd — Original render-only coat and state-driven procedural articulation.
- scripts/visuals/round_presentation.gd.uid — Godot-generated stable script/shader UID sidecar.
- scripts/visuals/visual_director.gd — Compose visual components and restyle existing signs.
- scripts/visuals/visual_director.gd.uid — Godot-generated stable script/shader UID sidecar.
- shaders/aged_surface.gdshader — Compatibility world/local surface projection, roughness/normal/paint/joints.
- shaders/aged_surface.gdshader.uid — Godot-generated stable script/shader UID sidecar.
- tests/visual_capture.gd — Native seven-view 1080p before/after capture and static frame sampling.
- tests/visual_capture.gd.uid — Godot-generated stable script/shader UID sidecar.
- tests/visual_runtime.gd — 98 visual/power/safety/settings/ownership regression checks.
- tests/visual_runtime.gd.uid — Godot-generated stable script/shader UID sidecar.

## Created QA evidence and inventory

- qa/phase7/7a-import.log — Staged import/regression evidence before final matrix.
- qa/phase7/7a-regression.log — Staged import/regression evidence before final matrix.
- qa/phase7/7b-atmosphere.log — Retained failed intermediate run (enum error); not final pass evidence.
- qa/phase7/7c-ai.log — Retained failed intermediate run (enum error); not final pass evidence.
- qa/phase7/7d-atmosphere_runtime.log — Staged import/regression evidence before final matrix.
- qa/phase7/7d-threat_progression.log — Staged import/regression evidence before final matrix.
- qa/phase7/7d-threat_runtime.log — Staged import/regression evidence before final matrix.
- qa/phase7/FILES_CHANGED.md — This exhaustive source/evidence inventory.
- qa/phase7/audit_sources.py — Reproduce baseline/reference hashes and this inventory.
- qa/phase7/baseline-native.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/baseline.json — Fresh pre-implementation source SHA256 baseline.
- qa/phase7/before/annex.png — Pre-upgrade native 1080p comparison capture.
- qa/phase7/before/apartment.png — Pre-upgrade native 1080p comparison capture.
- qa/phase7/before/corridor.png — Pre-upgrade native 1080p comparison capture.
- qa/phase7/before/generator.png — Pre-upgrade native 1080p comparison capture.
- qa/phase7/before/maintenance.png — Pre-upgrade native 1080p comparison capture.
- qa/phase7/before/measurements.json — Native 1080p static-fixture frame intervals and renderer counters.
- qa/phase7/before/reception.png — Pre-upgrade native 1080p comparison capture.
- qa/phase7/before/round.png — Pre-upgrade native 1080p comparison capture.
- qa/phase7/export-web.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/final-atmosphere_runtime.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/final-court_runtime.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/final-import.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/final-memory_runtime.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/final-native.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/final-slice_runtime.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/final-threat_progression.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/final-threat_runtime.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/final/annex-reduced.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/annex.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/apartment-reduced.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/apartment.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/corridor-reduced.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/corridor.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/generator-reduced.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/generator.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/maintenance-reduced.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/maintenance.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/measurements.json — Native 1080p static-fixture frame intervals and renderer counters.
- qa/phase7/final/reception-reduced.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/reception.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/round-attack_warning-close.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/round-investigating-close.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/round-pursuing-close.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/round-reduced.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/round-searching-close.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/final/round.png — Final native 1080p normal/reduced/pose review capture.
- qa/phase7/iteration-1-native.log — Intermediate native render/measurement diagnostics.
- qa/phase7/iteration-1/annex-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/annex.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/apartment-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/apartment.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/corridor-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/corridor.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/generator-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/generator.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/maintenance-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/maintenance.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/measurements.json — Native 1080p static-fixture frame intervals and renderer counters.
- qa/phase7/iteration-1/reception-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/reception.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/round-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-1/round.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2-native.log — Intermediate native render/measurement diagnostics.
- qa/phase7/iteration-2/annex-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/annex.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/apartment-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/apartment.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/corridor-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/corridor.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/generator-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/generator.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/maintenance-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/maintenance.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/measurements.json — Native 1080p static-fixture frame intervals and renderer counters.
- qa/phase7/iteration-2/reception-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/reception.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/round-reduced.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/iteration-2/round.png — Intermediate visual-review capture; corrected issues documented in report.
- qa/phase7/native-atmosphere_runtime.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/native-memory_runtime.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/native-threat_progression.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/native-visual_runtime.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/pack-native.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/pack.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/pack_probe.gd — 25 isolated export resource/scene initialization checks.
- qa/phase7/progression-captures/apartment-evidence.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/corridor-dip.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/drawing-a.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/drawing-c.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/drawing-front.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/drawing-reverse.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/drawing-stage-b.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/drawing-stage-c.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/first-sighting.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/maintenance-boundary.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/premises-clue.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/reception.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/safe-annex.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/service-shadow.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/uncut-record.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/progression-captures/west-approach.png — Capture from a real native regression/earned progression or scare fixture.
- qa/phase7/reimport.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.
- qa/phase7/source-audit.json — Current source/export hashes and original-reference integrity results.
- qa/phase7/verification.json — Machine-readable final log results and explicit unverified targets.
- qa/phase7/visual-headless.log — Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.

## Deleted files

None.

## Created local build artifacts (ignored)

- builds/phase7-web/index.audio.position.worklet.js — Local single-threaded Web test artifact; not uploaded.
- builds/phase7-web/index.audio.worklet.js — Local single-threaded Web test artifact; not uploaded.
- builds/phase7-web/index.html — Local single-threaded Web test artifact; not uploaded.
- builds/phase7-web/index.js — Local single-threaded Web test artifact; not uploaded.
- builds/phase7-web/index.pck — Local single-threaded Web test artifact; not uploaded.
- builds/phase7-web/index.png — Local single-threaded Web test artifact; not uploaded.
- builds/phase7-web/index.wasm — Local single-threaded Web test artifact; not uploaded.

## Excluded transient/generated paths

- .godot/ — editor/import/shader caches.
- qa/phase7/audit/ — isolated test saves, logs and profiles.
- qa/phase7/local/ — isolated local application state.
- qa/phase7/export-profile/ — matching cached Web export template and editor state.
- qa/phase7/pack-sandbox/ — empty source-isolation directory and transient editor state.

