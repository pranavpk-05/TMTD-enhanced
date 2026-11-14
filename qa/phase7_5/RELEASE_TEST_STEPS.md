# Phase 7.5 separate release testing

Build 0.7.5-phase7_5, Godot 4.7.2 stable Compatibility. Acceptance remains pending.
Use together with ../../PHASE6_5_WEB_VERIFICATION.md; its historical hashes and
build directory do not identify this export. No original repository, Pages site,
workflow, domain or branch may be edited or deployed.

## Export preparation

1. Work in `C:\Users\prana\TMTD-Enhanced-Work\enhanced-edition`.
2. Obtain matching **4.7.2 stable** export templates using Godot's template manager
   or the [official archive](https://godotengine.org/download/archive/4.7.2-stable/).
   Do not substitute a Windows editor executable for a release template.
3. Extract the TPZ ZIP's `templates/` contents into
   `qa/phase7_5/export-profile/Godot/export_templates/4.7.2.stable/`.
   Required files include `web_nothreads_release.zip`, `windows_debug_x86_64.exe`,
   `windows_release_x86_64.exe` and `version.txt`. Cached Web templates are already
   available in that directory.
4. From PowerShell run `./qa/phase7_5/prepare_release.ps1` (or pass `-Godot` with
   the matching console executable). Inspect all three export logs. A failed
   Windows export plus successful PCK is **not** a packaged Windows build.
5. Keep renderer `gl_compatibility`, Web thread/extension support false, and both
   release presets' explicit resource lists. Do not enable SharedArrayBuffer,
   native dependencies or Forward+ to resolve a staging problem.
6. Record `release-artifacts.json` hashes with the test record. After successful
   Windows export, keep the EXE and matching PCK together in a ZIP. Run that EXE
   on the target PC, independently of Godot/editor files; repeat the route below.

## Independent HTTPS Web staging

1. Use a **new, separate GitHub repository**, for example
   `tmtd-enhanced-phase7-5-staging`. Confirm it is not the original repository.
   No deployment was performed by this phase.
2. Upload the entire contents of `builds/phase7_5-web/` at repository root,
   including `.nojekyll` and all seven generated `index.*` files. Preserve names
   and relative paths; do not upload only HTML/PCK or ZIP the files on the site.
3. In that new repository only, Settings > Pages > Deploy from branch > `main`
   > `/ (root)`. Enable Enforce HTTPS. Wait for its own deployment to finish.
4. Open `https://<account>.github.io/tmtd-enhanced-phase7-5-staging/` as a top-level
   tab. Do not use file://, an HTTP URL, or a preview iframe as acceptance evidence.
5. DevTools Network: all assets 200, `.wasm` served as `application/wasm`, `.pck`
   present and correct size, no mixed content/404/CORS errors. Check Console for
   shader/resource/WebGL errors. This single-threaded build should not require
   COOP/COEP headers or cross-origin isolation. Disable unrelated service workers
   for this new staging origin/path if present. Do not alter the original site.
6. Use a clean browser profile/cache. Record exact HTTPS URL, tested hashes,
   browser/version, OS/GPU/driver, resolution, device pixel ratio, render scale,
   audio device, date and tester. Repeat in Chrome/Edge and Firefox where available.

## Runtime acceptance route and expected results

- Before entry click: no unwanted audio or active movement. Click the existing
  entry button: sound starts, mouse captures and movement unlocks. A browser
  rejection of ready-time capture must not prevent click-time entry.
- WASD/Shift, E, F, hold R, Tab, Space and Esc: all work without page scroll,
  stranded focus or stuck keys. Exit pointer lock, click canvas to recapture,
  switch tabs/alt-tab and return. Menus and inspections pause threat/audio as
  designed; no movement behind a modal or accumulated attack occurs.
- Explore reception, main corridor, 101 apartment, maintenance, generator, annex
  and west approach. Inspect family/staff photographs: correct image + unchanged
  text; close, open Tara drawing and reverse: original drawing restored. Check
  sealed 103 sign, read records, collect key/fuse/link and operate countermeasures.
- Restore generator: correct existing lights/power, trace and objective unlocks.
  Resolve A–E naturally, break sight, retreat to reception/annex/lower SERVICE.
  Inspect investigating/searching/pursuit gait, silhouette and attack warning;
  leave reach during warning, then separately test caught/retry with saved clues.
  Safe routes must remain safe. Stop at existing west approach, no ending expected.
- Listen with headphones: all six room identities, spatial wind/detail direction
  while turning, attenuation with distance, genuine Round cues versus ambient
  misdirection, loop seams, generator transitions, silence/recovery after scares,
  cancellation on inspections/death/pause/retry. No stuck loops, clipping, repeated
  scare, false imminent attack or objective obstruction. Test all four sliders
  at zero/mid/full; bus mute must work in the browser's actual playback mode.
- Repeat normal/max effects (1.0 scale) and reduced effects (.75): haze/dust/motion
  and room shadows reduce as intended; clues, navigation and sounds stay usable.
  Record 1080p traversal and real pursuit frame times, cold startup plus warm
  repeats, not just stationary screenshots. Include largest stalls and power mode.
- Native starts audio without Web's entry gate. Browser user-gesture/pointer-lock
  requirements, sample playback latency/spatial behaviour and browser focus can
  differ. These are unverified risks until this route is listened to and played.

## Acceptance record

Save screenshots/video and browser console/network evidence in a new tester
subdirectory. Record each item PASS/FAIL/NOT TESTED, steps and actual result,
frame-time statistics, sound observations and device details. Sign off separately
on production art, Round animation, native packaged build, frame pacing, HTTPS
Web/input/audio and human listening. Any missing item keeps Phase 7 partial.
