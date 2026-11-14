# Phase 9 audio update

ThreatCourt adds Atmosphere/Score: original drone (31 s), metal (37 s) and pressure
(41 s) PCM loops on Music, generated offline by tools/generate_score.py. Existing
assets were retained during resume. The score reads seven Round states without
changing AI, increases gains at 9 dB/s, releases at 5 dB/s and hushes at 28 dB/s.
Safe rooms cap each stem at -35 dB; final route mapping adds bounded metal tension.
Authored scares receive anticipatory silence after resume grace and quiet aftermath.
Inspection pauses playback and freezes gains; isolation fades/stops stems and
ending stops them before credits. Existing Music mute and Web unlock are reused.
Export resource lists include the score. Listening/browser acceptance is pending.
See PHASE9_REPORT.md. The implementation history below describes Phase 6.5.

# Phase 6.5 audio implementation

## Ownership and assets

ThreatCourt adds scene-local Atmosphere children: Mix, Ambience, Scares, Effects,
ThreatAudio. It inherits the existing gameplay scene and controllers. Legacy
Reception/MarigoldCourt/RememberingCourt keep their original sound behaviour.
ThreatCourt disables the inherited roomtone autoplay and starts new beds once.

13 original deterministic synthesized mono PCM WAVs, 22,050 Hz / 16 bit, were
actually generated into assets/audio/atmosphere/. Source generator:
scripts/atmosphere/generate_audio.py (Python standard library; build-time only).
No runtime Python, native extension, downloaded sample, licence dependency or
procedural browser synthesis is required. Total WAV source size: 3,005,986 bytes.

| Asset | Seconds | Use |
| --- | ---: | --- |
| reception.wav | 8 | Electrical room bed |
| corridor.wav | 8 | Structural room bed |
| apartment.wav | 8 | Domestic room bed |
| maintenance.wav | 8 | Mechanical room bed |
| generator.wav | 8 | Powered mains/mechanical bed |
| annex.wav | 8 | Low air/room bed |
| wind.wav | 8 | Spatial low-window air |
| knock.wav | 2 | Muffled triple impact |
| pipe.wav | 2.5 | Decaying metal resonance |
| creak.wav | 3 | Building/door and quiet actor search rustle |
| shift.wav | 1.8 | Small object scrape/impact |
| interruption.wav | 2.2 | Unvoiced intercom static |
| soft_step.wav | .65 | Thin domestic scuff |

These are original functional synthetic assets, not final field recordings.
The seven original Round state/attack sounds and its step WAV remain in place.
The existing transcript and historical bell/motor remain unchanged; no new speech
asset is claimed. Production voice performances remain placeholders.

## Routing, settings and lifetime

Mix creates missing Ambience, Effects, Threat and Music buses feeding Master once.
Existing warning/crank/door/relay route to Effects; actor cue/steps to Threat.
Room beds and window/detail sources route to Ambience. Music is reserved, with
no new score. Escape menu has four 0–100% sliders with true zero mute and a
reduced-disturbance/lower-render-scale toggle. Settings save separately to
user://atmosphere-settings.cfg and survive checkpoint reset; default gains .75.
Reduced mode disables scare visuals and sets 3D render scale to .75 (normal 1.0).

Nonspatial AudioStreamPlayers crossfade six beds. Two spatial ambience emitters
cover window/detail sound; one spatial event emitter prevents identical scare
overlap. Source volumes: details -19 dB, wind -23 dB, event -15 dB, search cloth
-24 dB. Event unit_size 3 m / max_distance 23 m; detail 3 m / 16 m; window 9 m.
Controlled detail pitch cycles .96/1.02/1.0. No bus effect/reverb is required.

Reading pauses beds, detail, wind and real threat/relay playback. Authored scares
cancel immediately. Scene teardown stops streams and restores modified visuals.
Bounded sources have no fire-and-forget timers/tweens. Quiet aftermath ducks beds
14 dB. During real threat activity the beds duck 5 dB. ThreatAudio follows the
actual actor for searching cloth, raises real pursuing footsteps from -8 to -4 dB,
and stops cancelled reach-warning playback when actor windup returns to zero.
State timing, perception, cadence, pursuit and capture code are unchanged.

## Web delivery

Compatibility renderer and single-threaded Web preset retained; no extensions.
Use generated HTML/JS/WASM/PCK/worklets together, preserving filenames. Both
Windows and Web resource presets explicitly include every new WAV and catalogue,
because script-preloaded sounds were omitted by this engine's resource selection.
An isolated initial pack failed; the corrected pack passes all 18 resource/startup
checks. This is native-engine pack validation, not browser runtime validation.

On Web, a full-screen entry button defers ambience until a user click and captures
the mouse inside the button callback. Existing mouse-click recapture and focus-loss
pause remain. Native gameplay starts immediately. Existing default Web sample
playback is retained; no unsupported effects are assumed. Godot's export guidance
describes sample-mode positional limitations and gesture requirements:
https://docs.godotengine.org/en/latest/tutorials/export/exporting_for_web.html
This is a version-sensitive reference; the tested engine is 4.7.2.

Current export: builds/phase6_5-web/index.html (local only). PCK 922,872 bytes;
WASM 39,514,754 bytes. New audio adds no textures. No original GitHub deployment
was touched. The Web gesture path, panning, browser volume, pointer lock, keyboard,
focus/background behaviour and IndexedDB persistence remain untested. Browser
launch/local server was rejected by automatic approval review; no separate HTTPS
staging destination was supplied. Do not call this export Web-verified.

## Listening status

No actual listening pass was performed. `playing`, stream state, packaging,
waveform generation and native rendering are not evidence of perceived loudness,
spatial accuracy, loop quality or frightening pacing. A human must check headphones
and speakers on Windows and an HTTPS-served Web export. Browser/Windows audible
differences are unknown. Expected implementation difference: Web click-to-enter
versus immediate native start; browser sample backend versus native audio backend.
