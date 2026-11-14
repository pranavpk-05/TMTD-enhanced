# Phase 6.5 report — horror atmosphere and scare integration

2026-11-10. Build 0.6.5-phase6_5. Godot 4.7.2.stable.official.ed1daf0bf,
GDScript, Compatibility renderer. Implementation is integrated and automated
checks pass. **Full acceptance is pending mandatory HTTPS browser testing and
human listening.** No Phase 7, final escape, ending or major art overhaul started.

## Implementation

Six smoothly changing room beds identify reception, corridor, 101, maintenance,
generator and annex. A spatial low-window wind source and bounded creaks/pipes/
object shifts supplement them. Mix responds to location, SERVICE power, drawing
stage C and actual threat investigation/search/pursuit. Silence/ducking follows
authored events. Six separate small scripts own mix/settings, ambience, catalogue,
scheduling, effects and real-actor audio; the generator is build-time Python only.

13 original mono WAVs were added (3,005,986 source bytes), reproducibly synthesized
without external samples. Assets include six beds, wind, pipes, creak, shift,
knocks, intercom static and domestic scuff. Existing Round state cues and steps,
historical bell/motor, evidence, artwork and transcripts remain.

11 authored events are implemented: pass-under light dip after drawing acquisition;
reception impact after staff photograph; wall knocks after occupancy receipts;
101 object shift after walker; movement-linked empty-room scuffs after comparison B;
sealed-door mesh flex after maintenance records; intercom static after replay;
upper-boundary pipe resonance after trace; junction floor shadow after SERVICE;
intercom interruption/quiet after uncut record; west-approach knock after power.
Exact trigger centres, radii, priorities and sound positions: SCARE_EVENT_DESIGN.md.

Events require discovered evidence and authored proximity. The light requires
looking away. They wait for inspection and important notices to finish, exclude
all safe branches and real active threat encounters, serialize by priority and
last at most four seconds. Cooldown is 38 seconds, quiet aftermath seven seconds.
Threat activity, inspection, safety and leaving the zone cancel and restore all
effects. Consumed history is saved at start, so interrupted scares do not replay
after checkpoint retry. Older version-1 saves without scare history remain valid.

The Round keeps its seven-state code, hearing, sight, movement, encounter A–E and
1.2-second cancellable attack. New audio presentation follows its real position:
quiet search rustle, small real pursuit-step lift and cancelled reach-cue cleanup.
Ambient misdirection is never submitted to NoiseBus or played during actual
investigation/search/pursuit. Reception, annex and lower SERVICE remain protected.

Escape-menu Ambience/Effects/Threat/Music controls save independently from visit
checkpoints. Music is reserved; no score was added. Reduced disturbances suppress
scare visuals and offer .75 render scale. Native starts normally; Web adds an
explicit click-to-enter gate for sound and pointer capture. The inherited single
roomtone is disabled only in ThreatCourt. Browser behaviour still needs validation.

## Actual verification

| Scenario | Result | Evidence in qa/phase6_5/ |
| --- | --- | --- |
| Phase 3 original runtime, headless | 45 checks / 0 failures | slice_runtime.log |
| Phase 4 generator/court, headless | 69 / 0 | court_runtime.log |
| Phase 5 evidence/hazards/reload, headless | 128 / 0 | memory_runtime.log |
| Phase 6 seven-state AI/hearing/attack/retry, headless | 77 / 0 | threat_runtime.log |
| Phase 6 real survival route A–E / SERVICE / west, headless | 88 / 0 | threat_progression.log |
| New atmosphere fixtures, headless | 55 / 0 | atmosphere-headless.log |
| New atmosphere fixtures, rendered native | 55 / 0 | atmosphere-native.log |
| Phase 5 native incl. actual mouse-look event | 129 / 0 | memory-native.log |
| Phase 6 real survival route, rendered native | 88 / 0 | progression-native.log |
| Corrected Web pack, isolated native-engine load | 18 / 0 | pack.log |
| Single-threaded Web release export | Completed, exit 0 | export-web.log |
| Human listening, headphones/speakers | NOT RUN | MANUAL_WEB_CHECKLIST.md |
| Actual browser export / sound / controls / focus | BLOCKED / NOT RUN | See below |
| HTTPS-hosted URL acceptance | NOT RUN | No staging URL available |
| Packaged Windows EXE | NOT RUN | Matching Windows template unavailable |

Final automated test processes returned exit 0. Final logs have the previously
existing certificate-store diagnostic, with no gameplay script/resource errors.
The first import attempted to save global editor settings and was denied; final
import/export/tests use isolated workspace profiles. An early fixture parse issue
and headless audio-disposal warnings were fixed before final runs. Headless tests
allow the audio disposal queue to drain before quitting.

An initial Web pack omitted script-preloaded WAVs despite export success. The
isolated probe reproduced missing-resource errors (pack-before-fix.log). Both
export presets now explicitly include all 13 WAVs and the catalogue. The final
pack is 922,872 bytes and WASM 39,514,754 bytes; resource/startup probe passes all
18 checks without falling back to source. This proves packaging, not Web playback.

Native OpenGL rendering used the available NVIDIA RTX 3050. Screenshot inspection
covered corridor dip and floor-shadow fixtures; the first shadow proxy looked too
solid and was revised to a floor-level sweep. Captures are in captures/; native
progression also captured drawing A/C, first sighting, safe annex and maintenance.
Existing floating/reversed signage can overlap views; it was not overhauled.

## Web and listening limitations

Automatic approval review rejected the requested background Chrome/local-server
launch because sandbox approval is disabled. No browser test ran, no staging
URL was provided and no HTTPS deployment was performed. The original GitHub
Pages deployment was not modified. Compatibility, single-threaded export and
no-extension configuration remain. The entry gate is implemented but not verified
in a browser. Spatial sample playback, browser audio unlock, keyboard/pointer lock,
focus return, refresh persistence and target performance must be tested on a
separate HTTPS-hosted export. Follow qa/phase6_5/MANUAL_WEB_CHECKLIST.md.

No actual game listening was performed. Playback flags, captures and waveform
generation do not establish perceived quality. Audible Windows/Web differences
are unknown. Implemented difference: browser gesture-gated startup; native starts
immediately. Both use the same sources and gameplay; browser sample limitations
remain a target risk. Windows gameplay was not simplified for the browser.

Remaining presentation placeholders: synthetic room beds/impacts/search rustle,
simple floor-shadow geometry and original proxy Round/state cues. There are no
new voices or field recordings. Loop seams, spatial intelligibility, peak balance,
repetition and emotional pacing require a real listening/playtest pass. New spatial
sources have attenuation but no physical wall-occlusion model. No unavoidable
damage or route/objective mutation is introduced by atmosphere.

## Acceptance decision

Criteria 1–10 have implementation and automated coverage, with perceived acoustic
quality and human pacing still unproven. Criterion 11 is satisfied only by clearly
recording the listening/inspection limits; criterion 12 documentation is updated.
The user's additional mandatory HTTPS browser acceptance is **not met**, so this
phase must not be declared fully accepted or Web compatible yet. Native engine
checks and local Web packaging are complete within the available environment.

All edits are inside enhanced-edition/. Existing Round code, old regression suites,
level scenes, clue assets and legacy controllers were hash-compared against the
pre-change baseline. See qa/phase6_5/source-audit.json and FILES_CHANGED.md.

## Reproduce automated checks

From enhanced-edition/ in PowerShell:

```powershell
$phaseGodot = 'C:/Users/prana/Downloads/Godot_v4.7.2-stable_win64.exe/Godot_v4.7.2-stable_win64_console.exe'
$env:APPDATA = "$PWD/qa/phase6_5/audit/phase-3/profile"
$env:LOCALAPPDATA = "$PWD/qa/phase6_5/local"
& $phaseGodot --headless --fixed-fps 60 --path . --script res://tests/atmosphere_runtime.gd
# Other suites: slice_runtime, court_runtime, memory_runtime, threat_runtime,
# threat_progression. Remove --headless for native rendering.
$env:TMTD_QA_CAPTURE = "$PWD/qa/phase6_5/captures"
```

Tests deliberately reset only isolated test checkpoints and refuse normal profiles.
For Web export use matching templates and a dedicated output directory; preserve
all exported filenames and worklets. Do not publish over the original site.
