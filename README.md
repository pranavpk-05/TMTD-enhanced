# Phase 8 ? The Final Night

Build 0.8.0-phase8: integrated drawing-route puzzle, accountable recorder choices,
master isolation, playable west escape and two endings with credits/menu/replay.
See PHASE8_REPORT.md and qa/phase8/FILES_CHANGED.md. Acceptance PARTIAL pending
human presentation/listening and actual HTTPS browser checks. No Phase 9.

---

# Current build: Phase 7.5 / Visual polish and acceptance

Build 0.7.5-phase7_5, Godot 4.7.2 Compatibility. Open project.godot and press F5.
Added finished furniture/fabric, original fictional evidence photographs, printed
records and clearer enamel apartment signs. Existing gameplay, audio and Round
AI remain intact. The original Tara drawing is preserved.

See [PHASE7_5_REPORT.md](PHASE7_5_REPORT.md),
[files changed](qa/phase7_5/FILES_CHANGED.md),
[live gameplay measurements](qa/phase7_5/PERFORMANCE_RESULTS.md) and
[release test steps](qa/phase7_5/RELEASE_TEST_STEPS.md).

**Phase 7 remains PARTIAL.** Native gameplay regressions pass; high average FPS
coexists with loading/gameplay stalls. Human art/animation and audio acceptance,
cold packaged Windows testing and actual separate HTTPS browser testing remain
pending. Local staging Web output is builds/phase7_5-web/. Windows EXE export
requires matching missing templates; the exported Windows PCK alone is not a
standalone build. No original repository/site changed; no Phase 8 work started.

---

# Historical build: Phase 7 / Cinematic visual upgrade

Build 0.7.0-phase7, Godot 4.7.2 Compatibility. Open project.godot and press F5.
ThreatCourt retains the existing playable route, evidence, audio, traps and AI.
Its scene-local Visuals layer adds original aged material maps, room dressing,
fluorescent fixtures, cool/warm lighting, SERVICE-dependent practicals, local dust,
door hardware motion and an articulated faceless inspection coat for the Round.

Esc menu's existing reduced-effects option also removes new haze, dust, decorative
motion and room shadows, retaining its .75 render scale. Normal mode uses 1.0.
Controls, camera FOV, collision, attack timing and safe routes are unchanged.

Implementation and native/pack regression coverage are documented in
[PHASE7_REPORT.md](PHASE7_REPORT.md). See [qa/phase7/FILES_CHANGED.md](qa/phase7/FILES_CHANGED.md)
for every changed file and [qa/phase7/final/](qa/phase7/final/) for 1080p captures
and measured static-fixture frame times. Live gameplay/performance claims are
limited to the tests actually exercised. The look remains procedural, with some
simple props/evidence presentation requiring further art review.

**Phase 7 is partially complete, pending full art acceptance and target verification.**
Single-threaded Web packaging is checked; actual HTTPS browser rendering, input
and audio are unverified. Phase 6.5 human listening is still outstanding. Use
[PHASE6_5_WEB_VERIFICATION.md](PHASE6_5_WEB_VERIFICATION.md) with the new
builds/phase7-web/ output and its own hashes. No original site was deployed or changed.
No Phase 8 or final ending work has started. Historical guidance follows.

---

# Historical build: Phase 6 / Recurring threat

Open project.godot in Godot 4.7.2 and press F5. The main scene is now
`scenes/threat/ThreatCourt.tscn`, inheriting all previous areas and evidence.
WASD/mouse/E/F/R/Tab/Space/Esc retain their existing functions; Shift runs.
The Round hears glass, shelf impacts, sprinting, winding and selected machinery.
Use the labeled safe-edge controls before crossing hazards. Break sight and
retreat to reception, the isolated annex or lower SERVICE. Reading pauses the
threat. Capture offers Reload checkpoint with discoveries retained.

See PHASE6_REPORT.md and the four threat design documents for rules and evidence.
The west gate remains the escape approach milestone; the ending is unfinished.
Web packaging has a resource smoke check; browser runtime and packaged Windows
remain unvalidated. The sections below are retained historical Phase 3/5 guidance.

---

# Current build: Phase 5 / The Building Remembers

Open project.godot with Godot 4.7.2 and press F5. Current main scene inherits the
existing court and reception. Tab reopens the unchanged drawing; Space turns it.
Investigate the staff photograph at reception, walker in 101, annex behind 101,
and documents in 102. After SERVICE restoration, compare trace and local record
in the lower plant room. Avoid amber hazard zones or use their labeled controls.
The final west gate remains the endpoint, not the finished ending.

See PHASE5_REPORT.md and the four design/implementation documents for current
coverage and limits. All earlier controls/checkpoint behavior below are retained.

# Independent Enhanced Edition - Phase 3

Godot **4.7.2.stable.official.ed1daf0bf**, GDScript, Compatibility renderer.
Open `project.godot` and press **F5**. The main scene is
`scenes/slice/Reception.tscn`. The previous bootstrap is retained as phase history.

## Play

WASD moves, Shift runs, mouse looks, E uses the centered prompt. F toggles the
collected torch; hold R to wind it. Inspect the paper and press Space or click
Turn over to see its reverse. E/Esc puts it away. Tab reopens the carried drawing.
Esc releases the mouse and opens the checkpoint menu; Close/Resume recaptures it.
Click the game window to capture the mouse when required by a browser gesture.

Start just inside reception. Take the brass torch proxy on the left of the desk,
inspect the sheet in the right tray, then inspect the register on the west wall.
The clue triggers a brief recorded-procedure warning, bell/motor and light dip.
Walk around the desk, open the north door and follow the corridor's handrail to
reach the completion screen. Its Return button loads the saved reception state.

## Ownership and structure

- `scenes/player/Player.tscn`: reusable capsule, camera, ray and torch component.
- `scripts/player/`: collision movement/look, occluded interaction ray and torch.
- `scripts/interaction/`: evidence contract and animated physical door.
- `scripts/systems/`: local slice sequence and separate validated checkpoint store.
- `scripts/ui/`: inspection/pause/objective display and completion screen.
- `scenes/slice/`: authored reception/corridor and separate completion scene.
- `assets/SLICE_ASSETS.md`: provenance and replacement guidance for primitive
  environment/prop visuals, drawing vector and temporary WAV sounds.
- `docs/narrative/`: reviewed story bible. Full story, AI and later rooms are not implemented.
- `tests/slice_runtime.gd`: real physics/input/interaction/transition regression route.

There are no autoloads, plugins, native extensions or original-game dependencies.
The slice flow owns only this local sequence. It does not implement the whole game.

## Checkpoint behavior

`user://slice-checkpoint.json`, schema 1, stores torch/charge, drawing, clue,
one-shot warning, door and completion state. Reload starts at the safe reception
entry, rather than saving arbitrary positions inside moving doors. Progress and
door changes autosave; Esc menu supports manual Save/Reload and explicitly labeled
New visit (erases this slice checkpoint). A backup precedes replacement; corrupt
or unknown-version files are preserved and require explicit New visit to reset.
This is not a guarantee of crash-proof storage or browser persistence.

## Reproduce checks

From the workspace root, use an isolated profile so tests cannot touch normal saves:

```powershell
$phaseGodot = 'C:\Users\prana\Downloads\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe'
$env:APPDATA = Join-Path $PWD 'audit\phase-3\test-profile'
$env:LOCALAPPDATA = Join-Path $PWD 'audit\phase-3\test-local'
New-Item -ItemType Directory -Force $env:APPDATA,$env:LOCALAPPDATA | Out-Null
& $phaseGodot --headless --path enhanced-edition --fixed-fps 60 --script res://tests/slice_runtime.gd
# Native rendering and mouse-look scenario:
& $phaseGodot --path enhanced-edition --fixed-fps 60 --script res://tests/slice_runtime.gd
```

The suite refuses to run if its user-data directory is outside `audit/phase-3/`.
Final results: 45 headless checks, 46 native checks, zero assertion failures.
Native captures were visually reviewed. Listening and human comfort testing remain
unperformed; audio streams were exercised. Certificate-store access is still denied
by the managed environment; that diagnostic is retained in the logs.

## Local export

Presets include reception and completion with dependencies, excluding tests/docs.
Matching Godot 4.7.2 templates are required. From the project directory:

```powershell
New-Item -ItemType Directory -Force builds/phase3-web,builds/windows | Out-Null
& $phaseGodot --headless --path . --export-release Web builds/phase3-web/index.html
& $phaseGodot --headless --path . --export-release 'Windows Desktop'
python -m http.server 8000 --bind 127.0.0.1 --directory builds/phase3-web
```

Web is single-threaded Compatibility. Packaging passes; actual browser runtime,
pointer lock/audio gestures and browser save persistence remain blocked/untested
in this environment. Windows templates remain unavailable; native editor runtime
was tested, not a packaged Windows EXE. No export was published.

See `../VERTICAL_SLICE_REPORT.md` for full evidence and coverage limits.
