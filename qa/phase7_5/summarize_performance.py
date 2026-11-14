"""Summarize measured real-time gameplay JSON without changing source/tests."""
import json
from pathlib import Path
QA = Path(__file__).resolve().parent
data = {mode:json.loads((QA/f'gameplay-{mode}.json').read_text()) for mode in ['normal','reduced']}
lines = ['# Live gameplay performance evidence','','Godot native runtime, automated real collision/input/AI route; no fixed-fps CLI,',
         'time scale 1, VSync off and uncapped. No screenshot readback in the measured route.',
         'Frame intervals are process-frame wall intervals, not GPU-only timings or a human playtest.','']
for mode,d in data.items():
    lines += [f'## {mode.title()}', '',f"{d['cpu']}; {d['gpu']}; Windows {d['os']}; {d['resolution']}; render scale {d['render_scale']}.",
              f"Wall duration {d['wall_seconds']:.3f}s, {d['sampled_frames']:,} sampled frames; route checks {d['route_checks']}, failures {len(d['route_failures'])}.",
              '', '| Scenario | Frames | Seconds | Average FPS | Mean ms | P95 ms | P99 ms | Max ms | >50ms | Moving frames | Dust frames |',
              '| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |']
    for s in d['scenarios']:
        lines.append(f"| {s['scenario']} | {s['frames']} | {s['seconds']:.3f} | {s['average_fps']:.1f} | {s['mean_ms']:.2f} | {s['p95_ms']:.2f} | {s['p99_ms']:.2f} | {s['max_ms']:.2f} | {s['over_50_ms']} | {s['moving_frames']} | {s['dust_frames']} |")
    lines += ['', 'Largest recorded intervals:', '', '| Elapsed seconds | Frame ms | Scenario | Actor state | Player position |', '| ---: | ---: | --- | --- | --- |']
    for s in d['significant_spikes'][:8]:
        lines.append(f"| {s['elapsed_s']:.3f} | {s['ms']:.2f} | {s['scenario']} | {s['state']} | {s['player']} |")
    lines += ['']
lines += ['## Interpretation and limits','',
 'Normal means the highest currently exposed visual setting: haze, dust, room shadows and decorative motion enabled, scale 1.0.',
 'Reduced uses the existing .75 scale and suppresses those effects. Geometry remains the same.',
 'Each scenario is time spent in that area during one route, including movement and waits; durations are unequal.',
 'Round pursuit overrides location classification, and UI inspection has a separate bucket. Dust counts mean at least one enabled emitter, not visible-pixel measurements.',
 'Startup/reload covers the first four frames after the observed scene changes. Later loading/first-use stalls remain in the gameplay buckets; none are removed as outliers.',
 'The route includes actual A–E progression, generator restoration, traps/countermeasures and west approach. A fast original real-time run avoided C; the QA-only route now waits in the genuine sightline, without forcing actor state.',
 'The initial failed route and pre-final measurements remain in JSON/log files. Its initial 12,449ms cold interval is a real observed diagnostic; cause not proven.',
 'Final runtime differs from the preceding pair only by a rear card-support placement correction; the pair was repeated after that correction.',
 'High average FPS does not establish stable frame pacing. Initial/load and intermittent gameplay stalls require profiling and a cold packaged-build retest.',
 'No GPU profiler, VRAM measurement, battery/thermal/power-mode logging, long soak, packaged EXE timing, browser timing, or human listening was performed.',
 'No claim of stable 60 FPS or full production performance acceptance follows from these numbers.','']
(QA/'PERFORMANCE_RESULTS.md').write_text('\n'.join(lines),encoding='utf-8')
print('\n'.join(lines))
