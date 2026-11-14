# Phase 7 — cinematic visual upgrade

2026-11-10. Build `0.7.0-phase7`. Godot
`4.7.2.stable.official.ed1daf0bf`, GDScript, Compatibility renderer.

**Status: partially complete.** The integrated visual layer, native regression
checks, screenshot review and Web resource-pack checks are implemented. Full
production art acceptance, broad live performance testing and actual HTTPS
browser verification remain open. This is not a claim of photorealism or a
release-ready build. Phase 6.5 human listening/browser acceptance remains pending.
No Phase 8, final gate release or ending was implemented.

## Direction and audit

The implementation uses dirty cream plaster, a muted green lower paint band,
faded yellow handrails, grey terrazzo, worn brown timber and restrained oxidized
metal. Cold corridor/plant fill contrasts with warmer reception/apartment and
amber clearance-route lights. Existing navigation, clue placement and room
relationships take precedence over dressing. Canon remains the 2008 evacuation,
the omitted 101A household and the bounded evacuation imprint; no new history,
resident, supernatural rule or clue text was invented.

The pre-change project used mainly flat-colour BoxMesh surfaces, four reception/
corridor lights, six court lights, an annex clearance light and the player torch.
The Round used a cylinder coat, sphere head and box arm. There is no separate
playable stairwell in the current geometry: the existing lower SERVICE route is
a ramp, which was preserved and dressed. No extra floor, stair or route was added.

Fresh source hashes were captured before implementation in
`qa/phase7/baseline.json`. Before/after native photographs use the same seven
viewpoints. Existing Phase 6.5 report, narrative bible, evidence/memory layout,
AI, door, interaction, power, settings and regression owners were inspected.
All four requested skills were read and applied: Godot 4 development, horror
level design, horror narrative design and Godot QA.

## Environment changes

The main `ThreatCourt.tscn` adds one scene-local `Visuals` node. It inherits and
preserves the existing game. Historical Reception/MarigoldCourt/RememberingCourt
scenes remain available with their legacy presentation. No gameplay scene was
replaced. There are eight room/connector dressing groups:

| Area | Implemented treatment |
| --- | --- |
| Reception | Panelled counter face, slatted bench detail, skirting/cornice, framed register, key cabinet, date-stamp shape, paper stack, conduits, twin-tube fixtures and brass wind-up torch pickup model |
| Main corridor | Aged two-tone wall material, terrazzo joints, thin wall conduits/brackets, door frames, kickplates and fixture housings |
| Apartment 101 | Warm practical colour, mattress/blanket/pillow layers, bed rails, table edge, wall box and walker foot detail; existing walker geometry/clues retained |
| Maintenance/storage | Workbench edge/tool shapes, wall switch box, conduits, fixture, stand behind the existing acceptance card; original loose shelf and countermeasures retained |
| Junction and SERVICE ramp | Connected ceiling fixtures, high conduit runs, sloping faded-yellow wall rails and brackets following the existing ramp |
| Generator room | Concrete-like floor treatment, exhaust/conduit runs, ventilation slots, front gauge/SERVICE plate, recorder/trace supports and powered practicals |
| Annex 101A | Ceiling surface, cold low-window treatment, curtain strips/rod, bedding, hotplate shape and rounded red pot/soil/rim in its original location |
| West approach | Trim and overhead fixture; existing barrier/final gate progression and endpoint unchanged |

Three existing photographic evidence proxies gain narrow frames without changing
their source colours, targets, text or story. Their printed photographic art is
still simplified. The original Tara drawing SVG and inspection presentation are
unchanged. Functional evidence, hazards and pickups retain their owners and shapes.

`PropKit` batches decorative boxes and 12-sided pipes by material **per room**.
The eight static groups contain 160 detail instances, plus separate attached prop
details. New dressing has no CollisionObject3D/CollisionShape3D, does not enter
the hearing bus and cannot block ray interaction or AI paths. Existing body
meshes receive material overrides; source materials/resources are retained.

## Materials and shader

Five original surface/normal pairs were generated with the offline standard-library
script `scripts/visuals/generate_surfaces.py`: plaster, terrazzo, timber, metal and
cloth. All ten PNGs are 256 x 256, total **392,874 source bytes**. Mipmaps are
enabled. RGB stores colour; surface alpha stores roughness. These are original
procedural assets, not scanned materials or externally licensed downloads.
There is no Python or paid/native dependency at runtime.

`shaders/aged_surface.gdshader` implements dominant-axis projection, colour
variation, roughness, restrained normal relief, lower paint/damp edge and floor
joints. World projection gives stationary wall sections consistent scale; local
projection keeps the new coat and moving legacy door/shelf surface treatment
attached during animation. MaterialLibrary shares cached materials and duplicates
only when instance-specific ownership is necessary. The shader has two texture
samples and does not read the screen/depth buffer.

Sign text remains on its physical plane; number signs face into the corridor.
Standalone hazard warnings billboard to stay readable. Existing safe-route hints
are retained with smaller, muted lettering. The reception title has a larger
distance range. This improves hierarchy, but many inherited labels still look
like tutorial overlays rather than fully authored diegetic signage.

Shader API choices were checked against the
[Godot 4.7 spatial shader reference](https://docs.godotengine.org/en/4.7/tutorials/shaders/shader_reference/spatial_shader.html).
Native OpenGL compilation/rendering was exercised; WebGL shader compilation has
not been observed in a browser.

## Lighting and power ownership

CourtLighting duplicates the scene Environment, selects explicit cool colour
ambient fill and restrained distance haze, and tunes existing light colour,
specular and falloff. No SDFGI, SSAO, SSR, full-screen blur, motion blur or
volumetric fog is used. Depth haze provides distance separation; it does not
simulate physical light shafts. The
[Godot 4.7 Environment reference](https://docs.godotengine.org/en/4.7/classes/class_environment.html)
was consulted for renderer-specific features.

Two existing room lights (ReceptionLight and HubLight) cast shadows in normal
mode, alongside the pre-existing shadowed player torch. Added SERVICE practicals
are two short-range, shadowless lights. Existing practical lights represent
clearance/emergency supply; the generator's new tube material and SERVICE
indicators emit only when the existing `Court.state.power` is true. Their off/on
behaviour is directly tested. Court retains ownership of its original ServiceLight
energy; Phase 3 and Phase 6.5 retain their existing reception/corridor light dips.
The new lighting code does not overwrite those animated energies.

There is no baked lightmap in this pass. Much of the inherited architecture and
new dressing is built at runtime and lacks an authored UV2 bake workflow; the
bounded existing-light approach avoids introducing a second environment pipeline.
Static baking remains a possible later optimization, not an implemented claim.
No new continuous light flicker was added: the existing authored scares supply
the occasional fixture interruption and keep their pacing/cancellation rules.

## Atmosphere, animation and presentation

Three local CPU dust emitters are placed at reception, annex and plant practicals,
18 tiny quads each. Distance gating permits at most one of those separated pools
within its 9-metre activation radius. Distant/reduced pools stop, hide and suspend
simulation. Dust and a loose storage cable freeze during inspection. CPU particles
avoid a new GPU simulation requirement; see
[Godot 4.7 CPUParticles3D](https://docs.godotengine.org/en/4.7/classes/class_cpuparticles3d.html).

The existing animated corridor door gains attached panels, kickplate and a lever
that dips with its original toggle timing. It still uses the original physics
tween/collision and noise signal. One hanging cable has very small angular motion.
Curtain strips are static; there is no global wind animation, particle storm or
unjustified electrical spark. No new camera shake, head bob, forced cutscene,
FOV change or loss of exploration control was introduced. Composition is supplied
by materials, light contrast, framing and readable routes rather than a new camera
controller. Existing HUD inspection/input and evidence content are preserved.

The existing reduced-effects/settings owner is unchanged. Its toggle still saves
to `user://atmosphere-settings.cfg`, retains .75 render scale (normal 1.0), and now
also removes added haze, dust, room shadows and decorative idle/handle/cable sway.
State-significant Round poses remain readable. Four audio sliders and all Phase
6.5 ambience/scare settings continue to work in the tested native fixtures.

## The Round presentation

RoundPresentation is a render-only child of the real actor. It builds an original
pleated/tapered coat, lapels/buttons, a featureless recessed face, upper/lower
arms, a directing hand/fingers and legs/boots. Legacy proxy meshes are retained
but hidden. The capsule, body transform, movement, line-of-sight, hearing,
waypoints, CUES, warnings, 1.2-second attack timing and retry remain unchanged.

It reads dormant/listening/investigating/searching/pursuing/lost/cooldown states
and existing windup. Investigation maintains the guiding arm; searching turns
the head and lowers it; pursuit adds stride and forward arm pose; the real
windup extends both arms. Lost/cooldown relax the directing arm. Small coat sway
is suppressed by reduced effects; locked-player inspection freezes the rig.
No emissive eyes, location-revealing particles, fake actor or teleport was added.

This is procedural articulation rather than a skinned human animation pipeline.
Hands, cloth, boots and face still have deliberately simple geometry. It is a
coherent replacement silhouette, not a claim of finished realistic character art.
No rigging/Mixamo dependency or new enemy behaviour was introduced.

## Actual QA results

| Scenario | Exact final result | Evidence under qa/phase7/ |
| --- | --- | --- |
| Phase 3 original playable route, headless | 45 checks / 0 failures, exit 0 | final-slice_runtime.log |
| Phase 4 court/generator, headless | 69 / 0, exit 0 | final-court_runtime.log |
| Phase 5 drawing/clues/traps/checkpoint, headless | 128 / 0, exit 0 | final-memory_runtime.log |
| Phase 6 seven-state AI/hearing/attack/retry, headless | 77 / 0, exit 0 | final-threat_runtime.log |
| Integrated A–E survival/SERVICE/west progression, headless | 88 / 0, exit 0 | final-threat_progression.log |
| Phase 6.5 ambience/scare rules, headless | 55 / 0, exit 0 | final-atmosphere_runtime.log |
| New visual integration, headless | 98 / 0, exit 0 | visual-headless.log |
| New visual integration, rendered Windows native | 98 / 0, exit 0 | native-visual_runtime.log |
| Integrated A–E survival route, rendered native | 88 / 0, exit 0 | native-threat_progression.log |
| Phase 6.5 ambience/scare fixture, rendered native | 55 / 0, exit 0 | native-atmosphere_runtime.log |
| Legacy Phase 5/input regression, rendered native | 129 / 0, exit 0 | native-memory_runtime.log |
| Seven 1080p views, normal/reduced and Round close poses | Captured and inspected; exit 0 | final-native.log, final/*.png |
| Matching-template single-threaded Web release | Exported locally, exit 0 | export-web.log |
| Isolated exported pack, headless native engine | 25 / 0, exit 0 | pack.log |
| Same isolated pack, rendered native engine | 25 / 0, exit 0 | pack-native.log |
| Actual HTTPS browser runtime/performance/audio | NOT RUN | Prior verification guide remains pending |
| Packaged Windows EXE | NOT RUN — matching template unavailable | Native tests use installed engine |
| Human listening / subjective horror playtest | NOT RUN | Phase 6.5 limitation remains |

The 98 focused checks cover dressing bounds/no colliders, actor capsule/body
preservation, coat texture attachment, power emission and practicals, shadow
budget, reduced haze/dust/render scale, existing scare-light ownership/restore,
seven state inputs and windup, inspection freeze, four audio mutes, ray reach and
camera FOV. Existing suites were not weakened or rewritten.

Controlled stages were tested: initial material/dressing pass retained the
88-check survival route; later integrated presentation passed 77/88/55 checks
before the full final matrix. An early reflected-source enum typo caused parse
errors in `7b-atmosphere.log`/`7c-ai.log`; their passing assertion counts are **not**
valid visual-pass evidence. The enum was corrected before final checks. A new
capsule fixture initially used exact float equality; it was corrected to compare
unchanged radius/height with float tolerance. First visual review also caught
over-contrasted textures, a cylinder transform error and billboard sign clipping;
all were corrected and recaptured. Iteration evidence is retained.

Final logs retain the pre-existing certificate-store diagnostic. No final
gameplay/visual script, shader compilation or missing-resource error was found
in the exercised native/pack scenarios. This is not universal bug-freedom.

## Screenshot review

`qa/phase7/before/` contains the original seven views. `qa/phase7/final/` contains
reception, corridor, apartment, maintenance, generator, annex and the Round at
1920 x 1080, each with reduced-mode comparison, plus four close pose captures.
All required areas were inspected. Fixtures hold the camera/AI and set power
explicitly; their initial reception objective and SERVICE notice are fixture
state, not proof of earned progression. Separate `progression-captures/` comes
from the actual native survival route, including first sighting, drawing A/C,
safe annex and maintenance boundary.

Review confirmed that the material/colour scheme is consistent, paths remain
visible, tubes/conduits have correct orientation and the coat silhouette is
visible at the authored sighting. Remaining visible limitations include simple
box furniture, placeholder photo/document surfaces and inherited text overlays.
Screenshots do not establish motion quality, sound quality or a production art
sign-off. Further human art review is required before claiming the requested
finished cinematic/realistic standard.

## Measured performance and limits

Native OpenGL 3.3 / NVIDIA driver 591.66 / RTX 3050 6GB Laptop GPU, as logged by
the actual runtime. CPU model and total RAM were not independently measured;
the user's Ryzen 5/16 GB specification remains the target reference.

`tests/visual_capture.gd` uses an actual 1920 x 1080 window, VSync disabled,
uncapped rendering, 45 warmup frames and 120 consecutive wall-clock frame
interval samples per view. The same powered static-camera/frozen-AI fixtures
were captured before and after. Values are **median / p95 milliseconds**:

| View | Before | Phase 7 normal | Phase 7 reduced | Normal draw calls |
| --- | --- | --- | --- | ---: |
| Reception | 1.183 / 1.721 | 2.142 / 4.198 | 1.847 / 3.708 | 192 |
| Corridor | 1.010 / 1.773 | 1.743 / 3.085 | 1.601 / 2.258 | 145 |
| Apartment | 0.840 / 1.228 | 1.283 / 2.226 | 1.139 / 1.814 | 69 |
| Maintenance | 0.775 / 1.379 | 0.965 / 1.549 | 0.952 / 1.710 | 28 |
| Generator | 0.894 / 1.482 | 1.000 / 1.729 | 0.996 / 1.570 | 28 |
| Annex | 0.738 / 1.061 | 1.140 / 2.045 | 1.397 / 2.070 | 30 |
| Round | 1.056 / 1.726 | 2.480 / 3.869 | 1.623 / 2.567 | 254 |

The upgrade has a measurable rendering cost. These short warmed samples are
within a 16.7 ms frame budget, but **do not establish sustained 60 FPS gameplay**.
AI is frozen, first-use compilation is outside the sample, and no thermal soak,
battery-power, broad live-route frame tracing or browser performance run occurred.
Reduced mode is not faster in every small sample; do not generalize noise or
CPU-limited fixtures into an optimization claim. Raw data: before/measurements.json
and final/measurements.json.

The renderer's reported video-memory counter was 36,568,235 bytes before and
45,913,465 bytes in normal Phase 7 views. It reported 55,244,665 after switching
to reduced in the same process. This is an engine counter, not an external peak
dedicated-VRAM measurement; retained targets/allocations were not investigated.
No claim of lower reduced-mode VRAM use is made. Repeat separate-process/live
profiling before making target-wide memory claims. Shared maps, per-room batching,
bounded lights and tiny local particles are implemented cost controls, not proof
against shader stalls or driver differences on other machines.

## Windows and Web delivery

Windows native engine rendering/input and the listed routes pass. The Windows
export preset remains configured, with updated version metadata, but no packaged
EXE was tested because a matching Windows export template is unavailable.

Compatibility and `variant/thread_support=false` are preserved. New modules,
shader and all ten maps are explicitly included in **both** export presets to
avoid the previous script-preload omission. The isolated Web PCK loads from an
empty sandbox with no source fallback; it builds all room dressing and the actor
presentation. Native loading of a Web pack does not test browser rendering or
audio. No external dependencies, multithreading or unsupported renderer features
were added.

Local output: `builds/phase7-web/index.html` and its six sibling resources.
Final PCK: **1,351,052 bytes**; WASM: **39,514,754 bytes**. All exported files and
hashes are recorded in `qa/phase7/source-audit.json`. The new PCK is roughly
428 KB larger than the Phase 6.5 pack. QA captures/profiles and the offline Python
generator are not runtime dependencies. There was no upload/deployment.

Actual HTTPS WebGL rendering, audio unlock/spatial playback, focus, pointer lock,
storage and performance remain unverified. Follow PHASE6_5_WEB_VERIFICATION.md
using the Phase 7 output and current hashes on a **separate** HTTPS staging site.
No staging URL was available; the earlier browser/server execution restriction
was not bypassed. Do not mark Web compatibility complete.

## Preservation and remaining work before Phase 8

`qa/phase7/source-audit.json` compares every baseline source file. The Round AI,
encounter director, hearing/navigation, audio/scare scripts/assets, old tests,
collision scenes, controller, door, checkpoint, puzzles, narrative docs and Tara
drawing remain unchanged. The only integration scene edit adds the Visuals child.
Reference files are separately compared with the original 47-file baseline.
No original repository push, workflow dispatch, remote write or deployment occurred.

Remaining Phase 7 acceptance work:

1. Human review and refinement of procedural character/furniture, photographic
   evidence art, curtain/bedding shape and inherited tutorial-like signage to the
   requested production-quality standard. Avoid changing evidence or safe routes.
2. Actual HTTPS browser tests of the new shader, particles, settings, controls and
   existing sound; complete the still-pending human listening pass.
3. Sustained live 1080p profiling, cold first-encounter/shader-stall checks, thermal
   and memory measurement, and packaged Windows verification when templates exist.

All major playable rooms have a consistent implemented material/dressing/light
pass and existing functionality passes the exercised regressions. Because the
remaining art and required target verification are substantive, **Phase 7 is
partially complete, not fully accepted**. Stop here; no Phase 8/ending work started.

## Reproduce native checks

From enhanced-edition/ in PowerShell:

```powershell
$phaseGodot = 'C:/Users/prana/Downloads/Godot_v4.7.2-stable_win64.exe/Godot_v4.7.2-stable_win64_console.exe'
$env:APPDATA = "$PWD/qa/phase7/audit/phase-3/profile"
$env:LOCALAPPDATA = "$PWD/qa/phase7/local"
& $phaseGodot --headless --fixed-fps 60 --path . --script res://tests/visual_runtime.gd
# Legacy suites: slice_runtime, court_runtime, memory_runtime, threat_runtime,
# threat_progression, atmosphere_runtime. Omit --headless for native checks.
$env:TMTD_QA_CAPTURE = "$PWD/qa/phase7/final"
New-Item -ItemType Directory -Force $env:TMTD_QA_CAPTURE | Out-Null
& $phaseGodot --path . --script res://tests/visual_capture.gd
```

The test fixtures reset only isolated checkpoints and refuse normal save profiles.
The capture script deliberately overrides camera/AI/power for photographs and
measurements; use the separate progression suite to verify actual play.
