# Phase 7.5 — Visual polish and acceptance

2026-11-10. Build **0.7.5-phase7_5**, Godot **4.7.2.stable.official.ed1daf0bf**,
Compatibility renderer. **Phase 7 remains PARTIAL; production acceptance is pending.**
This phase refines the existing visual layer and gathers native evidence. It does
not implement Phase 8 or the ending. No deployment was performed.

## Art audit and refinements

Read the current Godot developer, horror level designer and QA skills, Phase 7
report/inventory, progress documentation and Phase 6.5 Web verification guide.
Established a fresh 218-file source baseline in `qa/phase7_5/baseline.json`.

Reviewed the seven Phase 7 areas and captured their refined equivalents at
1920×1080 in `qa/phase7_5/final-captures/`. The main weaknesses were cuboid
furniture, blank evidence surfaces, repeated signage and flat fabric. Added four
small visual modules rather than changing level scenes or gameplay owners:

- `finish_mesh.gd`: shared cached bevel meshes and render-only assembly helpers.
- `furniture_finish.gd`: eight existing furniture bodies receive rounded table
  edges and open legs, reception bench seats/backs, cupboard doors and handles,
  a chair, bed frames/mattresses/pillows and rippled blankets. Folded curtain
  surfaces replace flat strips. Restrained cups/tool objects, picture supports,
  original key/fuse/link silhouettes and their supports finish existing targets.
- `evidence_art.gd`: three existing frames use two original fictional photographs.
  Family image depicts the established Yusuf/Tara domestic context; staff image
  supplies Anika's existing blue-apron/date-stamp context. Photographs now appear
  in the normal inspection panel with unchanged clue text and progression.
  Closing inspection restores the original Tara drawing texture.
- `signage_finish.gd`: enamel backplates, consistent legible sizing, actual sealed
  103 designation and removal of the inherited duplicate 101 sign. Five existing
  evidence props receive printed canonical text. Existing interaction names,
  warning wording and objective information remain available.

Photographs were generated using the built-in image generation tool, reviewed
and saved as `assets/art/family_2007.png` and `staff_2008.png`; exact prompts and
provenance are in `assets/art/README.md`. No real person images or external paid
assets were used. Source PNGs total 4,794,438 bytes; imports cap each longest edge
at 512 pixels with mipmaps. There is no image-generation runtime dependency.

The aged-surface shader gains restrained macro colour modulation and variation
between tiles without another texture lookup. Original palette/material maps
remain. Removed overlapping old slat/pillow/blanket/curtain dressing; the dynamic
batch checks consequently total 94 rather than historical 98, with the old test
script unchanged. All eight dressed regions and 112 treated meshes remain;
static detail count is 141. No collision geometry was added.

Inspection found photographs initially facing the wrong approach, overly small
signs and a stand crossing the acceptance card's printed face. These were
corrected, recaptured and inspected. The family's print is lifted slightly above
the table without moving the interaction body. Furniture and collectible
collision owners/transforms remain original.

## Seven-area visual review

| Area | Refinement / observed result | Remaining limit |
| --- | --- | --- |
| Reception | Bench silhouettes, framed staff image, register/plaque presentation | Counter/utility silhouettes still simple |
| Main corridor | Consistent plaques; sealed 103 and actual junction 101/102 distinguished | Repeated wall/floor construction remains apparent |
| Apartment | Open-legged table/chair, handled cupboard, bed and fabric, family photo | Small room has sparse abandoned objects |
| Maintenance | Bevel workbench, fuse/tool silhouette, printed acceptance card; rear stand clear of text | Shelf hazard and utility objects remain geometric |
| Generator | Printed occupancy trace retains readability; original practicals/gauge retained | Generator is still a simple cabinet construction |
| Annex | Finished bed, folded fabric, framed family image and support | Window/exterior and small props remain stylised |
| The Round | Existing faceless coat readable against lit corridor and casts contact shadow | Procedural joint/hand/head construction remains visible at close range |

The captured look is more coherent and readable, but this report does not call
the remaining simple art production-realistic. Formal art direction sign-off and
moving-animation review remain open. Screenshots are fixtures with power enabled
and the actor/player frozen for composition; they are not gameplay/performance
evidence. Separate live runs below exercise the actual systems.

`polish_capture.gd` also captures world and inspection views for all three
photographs, sealed 103 and the acceptance card: **6 checks, 0 failures**. Some
captures display the checkpoint-write notice because this visual fixture forces
power on before earning the prerequisite fitted/selector flags; the existing
save validator correctly refuses that inconsistent fixture save. Integrated
progression and retry tests earn the flags normally and pass. No player save
was overwritten.

## The Round visual acceptance

No changes to `round.gd`, director, seven states, hearing, collision, navigation,
attack timing, A–E rules, safe routes or `round_presentation.gd`.

The native `round_visual_acceptance.gd` runs the original 77-check AI regression
and observes genuine state changes, saving seven active-state images plus
pursuit, warning and caught/retry views. **77 checks, zero failures.** It does
not steer the camera for attractive shots. Investigating/searching captures show
the reception while the actor is offscreen; they prove state occurrence, not
visible pose quality. The close attack view shows the existing reach cue and
coat filling the frame, with the warning subtitle intact. The corridor view
shows a readable whole-body silhouette and shadow. Automated survival routes
also reach all five encounters naturally; only the QA route waits for genuine
corridor sight confirmation when a fast player could otherwise avoid C.

Visual tests verify seven pose mappings, warning pose, frozen motion during
inspection, unchanged actor transform/capsule and original interaction reach.
Human inspection of searching/investigating/pursuit animation over time, close
attack presentation and consistency across rooms is **not signed off**.

## Gameplay performance measurements

Actual native rendered gameplay was measured on AMD Ryzen 5 7235HS / NVIDIA
GeForce RTX 3050 6GB Laptop GPU, Windows version 10.0.26200. Native runtime logs
identify GL Compatibility and NVIDIA driver 591.66. CPU identification comes
from Godot; an earlier WMI query was denied. No hardware specification was guessed.

The real survival/progression route runs at 1920×1080, VSync off, uncapped FPS,
time scale 1, **without `--fixed-fps`**, screenshot readback or AI freezing.
Normal uses the highest exposed effects (scale 1.0); reduced uses .75 scale and
disables haze/dust/decorative motion/room shadows. Both retain original gameplay.
The final pair is repeated after the last visual support-placement correction.

Exact frame counts, per-area average FPS, mean/P95/P99/max frame time, movement,
dust and spikes are in [PERFORMANCE_RESULTS.md](qa/phase7_5/PERFORMANCE_RESULTS.md),
with raw `gameplay-normal.json` and `gameplay-reduced.json` and accompanying logs.
Both final routes must report **89 checks, zero failures**, including real
pursuit and the west approach. These are automated gameplay measurements rather
than stationary fixture benchmarks or a human playtest.

High average frame rates do not establish steady delivery. Loading/first-use and
intermittent gameplay spikes remain acceptance concerns. The first diagnostic
route observed a **12,449ms** initial cold interval and avoided C, failing two
timing-dependent route assertions. Its JSON/log are retained, not counted as a
pass. Subsequent QA waits for real C without forcing state; later pairs pass.
No root cause is asserted for the stalls. Startup is reported separately, and
later stalls remain included in gameplay statistics. Reduced mode is not promised
to be faster in every unequal route segment.

GPU/VRAM profiling, a cold packaged-build profile, long play/thermal soak,
power-mode logging, physical 60Hz pacing and browser performance remain open.
Stable approximately 60 FPS acceptance is therefore **pending**.

## Regression verification

All original Phase 3–6.5 test scripts are hash-preserved. Commands use isolated
`APPDATA` paths under `qa/phase7_5/audit/phase-3/`, never real player saves.

| Suite | Final headless checks | Native evidence | Failures |
| --- | ---: | --- | ---: |
| Phase 3 `slice_runtime.gd` | 45 | Integrated live route | 0 |
| Phase 4 `court_runtime.gd` | 69 | Integrated live route | 0 |
| Phase 5 `memory_runtime.gd` | 128 | Integrated clues/traps route | 0 |
| Phase 6 `threat_runtime.gd` | 77 | 77 via Round capture harness | 0 |
| Phase 6 `threat_progression.gd` | 88 | 89 per normal/reduced real-time route with QA wait | 0 |
| Phase 6.5 `atmosphere_runtime.gd` | 55 | 55 | 0 |
| Phase 7 `visual_runtime.gd` | 94 | 94 | 0 |
| Phase 7.5 `polish_runtime.gd` | 22 | 22 | 0 |

The matrix covers clue/drawing progression, countermeasures/traps, generator
restoration, saved encounter flags, safe routes, attack warning cancellation,
death/retry, authored scare pacing/cancellation, audio controls, reduced effects,
power transitions and no visual collision additions. New art checks exercise
real interaction signals and restoring the original drawing. Native capture
fixtures separately use actual ray/E interactions to all three photographs.

Import/runtime/pack diagnostics and exact result lines are retained in
`qa/phase7_5/*.log` and summarized by `source-audit.json`. Godot emits the existing
Windows root-certificate-store error in this sandbox. This is recorded rather
than treated as a shader/resource failure. It also does not prove network works.
There is no human audio listening pass.

Reproduce headless suites with the matching console executable:
`--headless --fixed-fps 60 --path . --script res://tests/<suite>.gd`.
For native regression omit `--headless`; for real performance also omit
`--fixed-fps`, set `TMTD_QA_REDUCED=0` or `1` and `TMTD_QA_PERFORMANCE` to a JSON
output, then run `tests/playthrough_performance.gd`. Do not run competing native
windows, screenshots, exports or heavy profiling work during the measured pair.

Final normal/reduced wall durations are **83.372s / 82.983s**. Reception averages
**309.2 / 377.3 FPS**; corridor **355.6 / 509.1**; apartment **471.3 / 487.3**;
generator **840.5 / 755.1**; genuine pursuit **407.6 / 562.2**. Normal pursuit
P95 is **3.60ms** but maximum **143.20ms**; reduced P95 **2.83ms**, maximum
**45.82ms**. Reception maximum **465.43 / 267.34ms**; startup maximum
**1362.63 / 679.39ms**. These unequal route segments include movement and waits;
read the full table before comparing modes. They demonstrate the stalls as well
as the high throughput, and do not establish production pacing acceptance.

## Windows and Web release status

Compatibility renderer, single-threaded Web and no extension dependencies are
preserved. Both explicit export lists include new art and modules. A separate
`builds/phase7_5-web/index.html` staging export succeeds; no hosting/deployment
command was run. Generated HTML has `GODOT_THREADS_ENABLED=false`, empty
`gdextensionLibs`, focusCanvas enabled and the normal existing entry gate.
Pack startup is checked in an isolated native sandbox, not claimed as a browser.
The isolated exported pack passes **22 checks headless and 22 checks rendered**,
including 512px photographs, new modules, three frames/eight furniture bodies,
existing navigation, coat presentation and eleven scare definitions. No source
assets are available in that sandbox. The Windows PCK and Web PCK have identical
SHA256 in this export; this does not validate a Windows executable or WebGL.

The staged PCK is approximately 2.10MB; WASM is 39,514,754 bytes. Exact individual
sizes and SHA256 are in `release-artifacts.json`/`source-audit.json`. New photos
are imported at 512px; the complete source PNGs are not shipped separately. The
existing audio resources remain packed. Actual browser texture memory, positional
playback and first-gesture restrictions require the separate HTTPS run.

**Windows packaged EXE: blocked.** Only matching Web templates are installed.
The actual Windows release export exits 1, explicitly missing
`windows_debug_x86_64.exe` and `windows_release_x86_64.exe`. The Windows resource
pack exports successfully, but is not a standalone executable. Download attempts
from the official archive/template endpoint and official storage mirror failed
with TLS unexpected-receive errors. No certificate bypass or editor-as-release
substitution was attempted. Install matching templates and rerun the supplied
script before producing/distributing a Windows ZIP.

Exact template installation/export, new-repository HTTPS staging, packaged native
route and manual input/audio/performance checks are in
[RELEASE_TEST_STEPS.md](qa/phase7_5/RELEASE_TEST_STEPS.md). Retain the existing
[Phase 6.5 guide](PHASE6_5_WEB_VERIFICATION.md) as the detailed audio checklist.
Native auto-start versus browser gesture unlock, pointer lock/focus, sample
playback latency/attenuation and bus behaviour remain unverified differences.
Neither physical browser testing nor human listening occurred in this phase.

## Preservation and acceptance

`qa/phase7_5/source-audit.json` records baseline/source/artifact hashes, unchanged
gameplay ownership and the 47 original reference-file comparisons. The original
47 reference files match: **zero mismatches**. Original Git status is clean and
HEAD remains `b8a5ce9`. The repository is only inspected read-only; its deployment
is not modified or remotely reconfigured. Remote changes by others were not audited. See
`qa/phase7_5/FILES_CHANGED.md` for every source and retained QA artifact.

Phase 7 remains **PARTIAL** pending: production art/moving Round review; diagnosis
and cold packaged retest of frame stalls; matching Windows templates and packaged
launch; actual separate HTTPS browser/input/audio testing; human listening with
headphones. Do not advance to Phase 8 on this report. No ending was implemented.
