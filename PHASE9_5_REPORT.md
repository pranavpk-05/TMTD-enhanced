# Phase 9.5 - cinematic survival horror enhancement

Build 0.9.5-phase9_5 / Godot 4.7.2 / Compatibility / single-thread Web.
Implementation and automated verification delivered; release acceptance PARTIAL.
No human listening, human playtest or HTTPS browser acceptance is claimed.

## Audit and preservation

Phase 8, Phase 9, Phase 7.5 reports, atmosphere/scare code and documentation,
lighting, objective owners, Round AI and test runners informed this pass. Prior
Phase 9 work was retained. A source hash baseline and recoverable source copy live
under qa/phase9_5/. No files outside enhanced-edition were intentionally written;
reference directories, original repository and deployment were not modified.
The 47 reference files were not rehashed during this pass.

Existing progression already supports both endings, meaningful components and
clue comparisons. No replacement mission or enemy system was needed. Existing
seven-state hearing/LOS/capture rules, encounters A-E, torch charge/winding,
hazards, safe routes, saved scares and ending score remain intact.

## Music

Old exploration drone RMS was about -24 dBFS, then -36 dB player attenuation,
plus Music attenuation: effectively background noise, without a melodic part.
New original 48-second theme/tension/pulse loops provide struck harmonic piano,
dissonant bowed harmonic chords, bass, double-heartbeat pulse, reversed note tails
and metallic resonance. D/E-flat/A/F motif develops toward C-sharp and a changed
second phrase. See assets/audio/score95/README.md and offline synthesis source.
Old stems are retained. No copyrighted recording or runtime synthesis dependency.

Three persistent Music players retain loop position through all seven threat
states; exploration theme target -9 dB, restrained listening -14 dB. Annex lowers
piano and introduces string tension; generator emphasizes metal/pulse, with a
powered variation. Mapping the final route builds the existing arrangement.
Safe-room attenuation, 9 dB/s rise, 5 dB/s release, 28 dB/s hush, inspection pause,
Music mute, Web unlock, isolation and ending shutdown remain bounded.
42 headless/native assertions cover state mapping, looping, pause, silence recovery,
regional/climax mixing, settings, reveals, cancellation and shutdown.

PCM source peaks -3.74 dBFS; 20 ms boundary envelopes end at zero. Maximum
score-only gains leave summing headroom. Full master-bus clipping and subjective
musical quality are NOT certified without listening/capture. Regional variants
change orchestration, not melodies. Stylized synthesis is not orchestral recording.

## Lighting and presentation

Actual ambient energy reduced .38 to .075 (.13 reduced mode), fog light .5 to .12;
reception/corridor practical reach reduced 35%; court lights limited to 3.7 m
(4.3 m hub), stronger attenuation; annex practical .32 energy/3.4 m range.
No black overlay, renderer change or costly new render effect. Power and existing
light-dip owners retain energy control. Existing torch beam/charge/noise unchanged.

Seven-area 1080p renders inspected: reception keeps the collection counter lit;
corridor has dark junctions; apartment furniture recedes into darkness; maintenance
keeps fuse/warning discoverable; generator retains powered contrast; annex retains
window/evidence anchors; Round reads as a dark distant silhouette. 1280x720
normal/reduced captures include torch on/off. Inspection UI preserves clue text.
These are staged renders, not proof every player can navigate comfortably.

Rendered review exposed overlapping finale labels. Replaced long world labels
with compact control names, retaining full interaction captions, positions and
puzzle logic. Court objective now distinguishes component collection, panel fitting
and generator preparation. Existing item confirmations, journal and final objectives
are preserved. No arbitrary fetch quest or new dependency.

## Scares and Round

Existing eleven authored events retain history, priorities, discovery gates,
38-second aftermath cooldown, safety/inspection/threat cancellation and no damage.
Staff-return and intercom-break now stage a brief evacuation-like silhouette after
.75 seconds of silence, with a directional sound. Direct observation removes it;
maximum reveal ends at 1.65 seconds. Reduced mode suppresses figures. This is a
presentation echo, not a newly spawned enemy or statement that victims haunt Anika.
Existing light dip, sealed-panel motion, walking-linked scuffs, knock response and
look-away shadow remain. Sound-only beats select one of two saved source offsets;
consumed beats cannot reroll on retry. No camera shake or flashing was added.
Round search cloth rises -24 to -18 dB with 16 m reach; true position and existing
warning/step cadence remain. AI, attack timing and navigation files are unchanged.

## Verification

| Test | Result |
| --- | --- |
| Phase 3 slice | 45 pass |
| Phase 4 court | 69 pass |
| Phase 5 memory | 128 pass |
| Phase 6 threat | 77 pass |
| Threat progression | 88 headless / 89 native pass |
| Atmosphere | 55 pass |
| Visual structure | 94 pass |
| Polish | 22 pass |
| Score/reveals | 42 headless + 42 native pass |
| Named finale | 136 pass; rerun after label correction |
| Private finale | 132 pass |
| Isolated exported Web pack | 29 pass |
| Web release export | succeeded, local builds/phase9_5-web/index.html |
| Windows release export | blocked: missing matching Windows debug/release templates |

Tests use isolated APPDATA beneath qa/phase9_5/audit/phase-3/. Existing root
certificate diagnostic persists. Initial pack probe used incorrect relative paths;
corrected absolute-path isolated run passes. First export attempted editor settings
outside the workspace and was denied; final export uses isolated writable APPDATA.
No HTTPS host was configured and no deployment was performed.

## Performance and remaining defects

Native automated real-input route at 1920x1080 on RTX 3050 6GB / Ryzen 5 7235HS.
Initial concurrent run is retained but not used for final assessment. Isolated run
passes 89 route checks, with source data in performance-isolated.json. Steady-state
corridor/pursuit/maintenance/generator p95 is approximately 9 ms; this does not
mean stall-free performance. Startup/reload maximum 12.48 s, reception 1.80 s and
pursuit 454 ms were recorded. Loading/reload and checkpoint/first-use work remain
suspects, not proven causes. No unsupported performance-improvement claim is made.
Static captures have separate measurements and do not substitute for the route.
Scare-specific and Web profiling remain outstanding. No destructive cache reset.

## Release blockers and limits

- Human headphone/speaker listening: balance, recognizability, seams, full mix peaks.
- Human fear/pacing/readability acceptance, including discoverability in darkness.
- HTTPS browser input/audio/storage and performance acceptance.
- Windows packaged runtime after installing matching templates.
- Investigation and resolution/acceptance of the recorded large stalls.
- New figures remain simple silhouettes; this pass does not establish AAA asset quality.
- No new close-range attack, window figure, voiced dialogue or arbitrary moving
  object was added. Existing safe rooms remain safe. Not every suggested scare
  category is represented by a new asset or event.

Use qa/phase9_5/RELEASE_TEST_STEPS.md for both complete ending routes and expected
results. The original ending music, credits, menu and replay are preserved.
