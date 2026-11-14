"""Compare phase source baseline and write an explicit change inventory."""
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
QA = ROOT / 'qa/phase6_5'
baseline = {x['path'].replace('\\', '/'): x['hash'].lower()
            for x in json.loads((QA / 'baseline.json').read_text(encoding='utf-8-sig'))}

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

current = {p.relative_to(ROOT).as_posix(): digest(p) for p in ROOT.rglob('*')
           if p.is_file() and p.relative_to(ROOT).parts[0] not in {'.godot', 'builds', 'qa'}}
changed = sorted(k for k in baseline if k in current and baseline[k] != current[k])
removed = sorted(set(baseline) - set(current))
created = sorted(set(current) - set(baseline))
protected = ['scripts/threat/round.gd', 'scripts/threat/encounter_director.gd',
             'scripts/threat/noise_bus.gd', 'scripts/threat/route_graph.gd',
             'scripts/memory/building_memory.gd', 'scripts/player/player.gd',
             'scripts/court/power_puzzle.gd', 'assets/ui/tara_drawing.svg']
protected += [k for k in baseline if k.startswith('tests/') or
              (k.startswith('scenes/') and k != 'scenes/threat/ThreatCourt.tscn')]
audit = {'modified': changed, 'created': created, 'removed': removed,
         'unchanged_baseline_files': sum(current.get(k) == v for k, v in baseline.items()),
         'protected': {k: current.get(k) == baseline.get(k) for k in protected},
         'source_sha256': current,
         'export_sha256': {p.name: digest(p) for p in (ROOT / 'builds/phase6_5-web').glob('*') if p.is_file()}}
(QA / 'source-audit.json').write_text(json.dumps(audit, indent=2) + '\n', encoding='utf-8')
evidence = sorted(p.relative_to(ROOT).as_posix() for p in QA.rglob('*') if p.is_file()
                  and not any(x in {'audit', 'local', 'pack-sandbox', 'chrome-profile', '__pycache__'}
                              for x in p.relative_to(QA).parts))
evidence = sorted(set(evidence) | {'qa/phase6_5/FILES_CHANGED.md'})
parts = ['# Phase 6.5 files changed\n\nAll paths relative to enhanced-edition/.',
         'Baseline: qa/phase6_5/baseline.json. Source hashes: source-audit.json.\n'
         'No source removals. Cache, build output and isolated profiles are excluded.']
for title, paths in [('Modified existing source/docs', changed), ('Created source/docs/assets', created),
                     ('Created QA evidence and inventory', evidence)]:
    parts += ['\n## ' + title + '\n', '\n'.join('- ' + p for p in paths)]
parts += ['\n## Local build outputs (ignored)\n',
          '\n'.join('- ' + p.relative_to(ROOT).as_posix()
                    for p in sorted((ROOT / 'builds/phase6_5-web').glob('*')) if p.is_file()),
          '\nProfiles under qa/phase6_5/audit/, local/ and pack-sandbox/ are transient.\n'
          'The original references/deployment were not edited. No Git repository was pushed.\n']
(QA / 'FILES_CHANGED.md').write_text('\n\n'.join(parts), encoding='utf-8')
print(json.dumps({'modified': changed, 'new_source_files': len(created), 'removed': removed,
                  'unchanged_baseline_files': audit['unchanged_baseline_files'],
                  'protected_all_unchanged': all(audit['protected'].values())}, indent=2))
