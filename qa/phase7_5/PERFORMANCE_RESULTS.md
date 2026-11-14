# Live gameplay performance evidence

Godot native runtime, automated real collision/input/AI route; no fixed-fps CLI,
time scale 1, VSync off and uncapped. No screenshot readback in the measured route.
Frame intervals are process-frame wall intervals, not GPU-only timings or a human playtest.

## Normal

AMD Ryzen 5 7235HS; NVIDIA GeForce RTX 3050 6GB Laptop GPU; Windows 10.0.26200; 1920x1080; render scale 1.0.
Wall duration 83.372s, 43,637 sampled frames; route checks 89, failures 0.

| Scenario | Frames | Seconds | Average FPS | Mean ms | P95 ms | P99 ms | Max ms | >50ms | Moving frames | Dust frames |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| startup_or_reload | 4 | 2.023 | 2.0 | 505.67 | 1362.63 | 1362.63 | 1362.63 | 2 | 0 | 4 |
| reception | 2834 | 9.166 | 309.2 | 3.23 | 4.53 | 6.00 | 465.43 | 2 | 2406 | 2834 |
| inspection | 637 | 1.381 | 461.3 | 2.17 | 4.63 | 12.60 | 16.76 | 0 | 0 | 449 |
| corridor | 2721 | 7.653 | 355.6 | 2.81 | 4.58 | 5.88 | 9.20 | 0 | 1951 | 255 |
| round_pursuit | 6650 | 16.315 | 407.6 | 2.45 | 3.60 | 4.48 | 143.20 | 3 | 6115 | 2349 |
| annex | 5686 | 11.267 | 504.7 | 1.98 | 2.92 | 3.55 | 7.29 | 0 | 487 | 5686 |
| apartment | 1418 | 3.009 | 471.3 | 2.12 | 3.22 | 3.93 | 9.05 | 0 | 1418 | 1417 |
| maintenance | 7727 | 10.494 | 736.3 | 1.36 | 2.20 | 2.90 | 6.57 | 0 | 3945 | 6876 |
| generator | 15960 | 18.988 | 840.5 | 1.19 | 1.81 | 2.51 | 8.85 | 0 | 5721 | 15960 |

Largest recorded intervals:

| Elapsed seconds | Frame ms | Scenario | Actor state | Player position |
| ---: | ---: | --- | --- | --- |
| 2.014 | 1362.63 | startup_or_reload | dormant | (0.0, -0.024985, 3.5) |
| 0.651 | 651.25 | startup_or_reload | dormant | (0.0, -0.0, 3.5) |
| 5.620 | 465.43 | reception | dormant | (0.070061, -0.024163, -0.478335) |
| 19.396 | 143.20 | round_pursuit | pursuing | (-5.447458, -0.024936, -19.4384) |
| 16.275 | 112.09 | round_pursuit | pursuing | (-0.060229, -0.024932, -14.97085) |
| 17.350 | 72.21 | round_pursuit | pursuing | (-0.060229, -0.024178, -18.14418) |
| 2.918 | 66.72 | reception | dormant | (2.415, -0.024934, 3.5) |
| 7.210 | 49.67 | reception | dormant | (-3.223361, -0.024935, 0.069994) |

## Reduced

AMD Ryzen 5 7235HS; NVIDIA GeForce RTX 3050 6GB Laptop GPU; Windows 10.0.26200; 1920x1080; render scale 0.75.
Wall duration 82.983s, 47,081 sampled frames; route checks 89, failures 0.

| Scenario | Frames | Seconds | Average FPS | Mean ms | P95 ms | P99 ms | Max ms | >50ms | Moving frames | Dust frames |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| startup_or_reload | 4 | 1.263 | 3.2 | 315.69 | 679.39 | 679.39 | 679.39 | 2 | 0 | 1 |
| reception | 3372 | 8.936 | 377.3 | 2.65 | 4.09 | 5.28 | 267.34 | 2 | 2871 | 0 |
| inspection | 649 | 1.380 | 470.4 | 2.13 | 4.03 | 12.30 | 22.75 | 0 | 0 | 0 |
| corridor | 3829 | 7.522 | 509.1 | 1.96 | 3.35 | 4.20 | 9.42 | 0 | 2643 | 0 |
| round_pursuit | 7696 | 13.689 | 562.2 | 1.78 | 2.83 | 3.58 | 45.82 | 0 | 7364 | 0 |
| annex | 6225 | 11.159 | 557.9 | 1.79 | 2.81 | 3.63 | 6.82 | 0 | 521 | 0 |
| apartment | 342 | 0.702 | 487.3 | 2.05 | 3.14 | 3.73 | 8.19 | 0 | 342 | 0 |
| maintenance | 10568 | 15.055 | 702.0 | 1.42 | 2.32 | 2.99 | 7.03 | 0 | 6587 | 0 |
| generator | 14396 | 19.065 | 755.1 | 1.32 | 2.16 | 2.92 | 9.70 | 0 | 5215 | 0 |

Largest recorded intervals:

| Elapsed seconds | Frame ms | Scenario | Actor state | Player position |
| ---: | ---: | --- | --- | --- |
| 0.679 | 679.39 | startup_or_reload | dormant | (0.0, -0.0, 3.5) |
| 1.256 | 576.30 | startup_or_reload | dormant | (0.0, -0.024985, 3.5) |
| 4.618 | 267.34 | reception | dormant | (0.069462, -0.02481, -0.508981) |
| 8.315 | 56.19 | reception | dormant | (0.374082, -0.024928, -3.413187) |
| 16.055 | 45.82 | round_pursuit | pursuing | (-0.049804, -0.024969, -18.05408) |
| 18.901 | 45.68 | round_pursuit | pursuing | (-7.171269, -0.024174, -20.08356) |

## Interpretation and limits

Normal means the highest currently exposed visual setting: haze, dust, room shadows and decorative motion enabled, scale 1.0.
Reduced uses the existing .75 scale and suppresses those effects. Geometry remains the same.
Each scenario is time spent in that area during one route, including movement and waits; durations are unequal.
Round pursuit overrides location classification, and UI inspection has a separate bucket. Dust counts mean at least one enabled emitter, not visible-pixel measurements.
Startup/reload covers the first four frames after the observed scene changes. Later loading/first-use stalls remain in the gameplay buckets; none are removed as outliers.
The route includes actual A–E progression, generator restoration, traps/countermeasures and west approach. A fast original real-time run avoided C; the QA-only route now waits in the genuine sightline, without forcing actor state.
The initial failed route and pre-final measurements remain in JSON/log files. Its initial 12,449ms cold interval is a real observed diagnostic; cause not proven.
Final runtime differs from the preceding pair only by a rear card-support placement correction; the pair was repeated after that correction.
High average FPS does not establish stable frame pacing. Initial/load and intermittent gameplay stalls require profiling and a cold packaged-build retest.
No GPU profiler, VRAM measurement, battery/thermal/power-mode logging, long soak, packaged EXE timing, browser timing, or human listening was performed.
No claim of stable 60 FPS or full production performance acceptance follows from these numbers.
