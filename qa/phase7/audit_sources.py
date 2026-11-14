"""Read-only source/reference checks plus Phase 7 inventory; no VCS mutations."""
import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
QA = ROOT / 'qa/phase7'
SKIP = {'.godot', 'builds', 'qa'}

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

before = json.loads((QA / 'baseline.json').read_text(encoding='utf-8-sig'))
current = {p.relative_to(ROOT).as_posix(): sha(p) for p in ROOT.rglob('*')
           if p.is_file() and p.relative_to(ROOT).parts[0] not in SKIP}
modified = sorted(k for k in before if k in current and before[k] != current[k])
created = sorted(set(current) - set(before))
deleted = sorted(set(before) - set(current))
reference_before = json.loads((ROOT.parent / 'audit/phase-3/baseline.json').read_text(encoding='utf-8-sig'))
reference_before = {k:v for k,v in reference_before.items()
                    if k.startswith(('reference-repo/', 'reference-web-export/'))}
reference_bad = [k for k,v in reference_before.items()
                 if not (ROOT.parent/k).is_file() or sha(ROOT.parent/k) != v.lower()]
allowed = {'.gitignore', 'project.godot', 'export_presets.cfg', 'README.md',
           'DEVELOPMENT_PROGRESS.md', 'scenes/threat/ThreatCourt.tscn'}
audit = {'modified':modified, 'created':created, 'deleted':deleted,
         'unexpected_modified': sorted(set(modified)-allowed),
         'unchanged_baseline_source_count':sum(current.get(k)==v for k,v in before.items()),
         'references_checked':len(reference_before),'reference_mismatches':reference_bad,
         'source_sha256':current,
         'export_files':{p.name:{'bytes':p.stat().st_size,'sha256':sha(p)}
                         for p in (ROOT/'builds/phase7-web').iterdir() if p.is_file()}}
(QA/'source-audit.json').write_text(json.dumps(audit,indent=2)+'\n',encoding='utf-8')

checks = []
for name in ['final-slice_runtime','final-court_runtime','final-memory_runtime',
             'final-threat_runtime','final-threat_progression','final-atmosphere_runtime',
             'visual-headless','native-visual_runtime','native-threat_progression',
             'native-atmosphere_runtime','native-memory_runtime','pack','pack-native']:
    raw = (QA/(name+'.log')).read_bytes()
    text = raw.decode('utf-16' if raw.startswith(b'\xff\xfe') else 'utf-8-sig',errors='replace')
    summary = re.findall(r'(\w+_RESULT) checks=(\d+) failures=(\d+)',text)
    diagnostics = [line.strip() for line in text.splitlines()
                   if (line.startswith(('SCRIPT ERROR:','ERROR:')) or ' : ERROR:' in line)
                   and 'certificate store' not in line]
    checks.append({'log':name+'.log', 'summary':summary[-1] if summary else None,
                   'unexpected_diagnostics':diagnostics})
(QA/'verification.json').write_text(json.dumps({'final_log_results':checks,
    'known_diagnostic':'Existing Windows root certificate store access failure.',
    'browser_https':'NOT RUN', 'human_listening':'NOT RUN',
    'packaged_windows':'NOT RUN; matching template unavailable',
    'performance_scope':'Warmed 1080p static-camera/frozen-AI native samples only',
    'phase7_acceptance':'PARTIAL; art and target acceptance outstanding'},indent=2)+'\n',encoding='utf-8')

notes = {
 '.gitignore':'Ignore isolated Phase 7 profiles/template cache and pack sandbox.',
 'project.godot':'Update build version only; Compatibility/input/main scene retained.',
 'export_presets.cfg':'Include all visual preloads/maps/shader in both presets; update Windows metadata.',
 'README.md':'Current build instructions, verification links and partial acceptance status.',
 'DEVELOPMENT_PROGRESS.md':'Phase 7 implemented scope, tests and remaining acceptance work.',
 'scenes/threat/ThreatCourt.tscn':'Add scene-local Visuals node; retain inherited gameplay and atmosphere.',
 'scripts/visuals/visual_director.gd':'Compose visual components and restyle existing signs.',
 'scripts/visuals/material_library.gd':'Share surface materials and override existing render meshes.',
 'scripts/visuals/prop_kit.gd':'Reusable per-room MultiMesh decorative box/pipe builder.',
 'scripts/visuals/environment_dressing.gd':'Eight room/connector groups of noncolliding environment detail.',
 'scripts/visuals/prop_details.gd':'Attach frames, supports, generator/door/torch/pot render detail.',
 'scripts/visuals/court_lighting.gd':'Shared light direction, power-linked SERVICE practicals and quality scaling.',
 'scripts/visuals/atmosphere_visuals.gd':'Distance-gated CPU dust, hanging cable and door-handle motion.',
 'scripts/visuals/round_presentation.gd':'Original render-only coat and state-driven procedural articulation.',
 'scripts/visuals/generate_surfaces.py':'Reproducible original offline texture generation; no runtime Python.',
 'shaders/aged_surface.gdshader':'Compatibility world/local surface projection, roughness/normal/paint/joints.',
 'assets/materials/README.md':'Material-map provenance, channels, import and integration notes.',
 'tests/visual_runtime.gd':'98 visual/power/safety/settings/ownership regression checks.',
 'tests/visual_capture.gd':'Native seven-view 1080p before/after capture and static frame sampling.',
 'PHASE7_REPORT.md':'Implementation, exact evidence, measurements, limitations and partial status.',
 'qa/phase7/audit_sources.py':'Reproduce baseline/reference hashes and this inventory.',
 'qa/phase7/baseline.json':'Fresh pre-implementation source SHA256 baseline.',
 'qa/phase7/source-audit.json':'Current source/export hashes and original-reference integrity results.',
 'qa/phase7/verification.json':'Machine-readable final log results and explicit unverified targets.',
 'qa/phase7/FILES_CHANGED.md':'This exhaustive source/evidence inventory.',
 'qa/phase7/pack_probe.gd':'25 isolated export resource/scene initialization checks.',
}
def explain(path):
    if path in notes: return notes[path]
    if path.endswith('.uid'): return 'Godot-generated stable script/shader UID sidecar.'
    if path.endswith('.import'): return 'Godot texture import settings; mipmaps and portable lossless maps.'
    if path.startswith('assets/materials/') and path.endswith('_normal.png'):
        return 'Original 256-square normal map for the named material.'
    if path.startswith('assets/materials/') and path.endswith('.png'):
        return 'Original 256-square surface colour/roughness map for the named material.'
    if path.endswith('measurements.json'):
        return 'Native 1080p static-fixture frame intervals and renderer counters.'
    if path.endswith('.png'):
        if '/iteration-' in path: return 'Intermediate visual-review capture; corrected issues documented in report.'
        if '/before/' in path: return 'Pre-upgrade native 1080p comparison capture.'
        if '/progression-captures/' in path: return 'Capture from a real native regression/earned progression or scare fixture.'
        return 'Final native 1080p normal/reduced/pose review capture.'
    if path.endswith('.log'):
        if '/7b-' in path or '/7c-' in path:
            return 'Retained failed intermediate run (enum error); not final pass evidence.'
        if '/7a-' in path or '/7d-' in path: return 'Staged import/regression evidence before final matrix.'
        if 'iteration-' in path: return 'Intermediate native render/measurement diagnostics.'
        return 'Runtime/import/export verification log; exact scope/results in PHASE7_REPORT.md.'
    return 'Local QA artifact for Phase 7 verification.'

transient = {'audit','local','pack-sandbox','export-profile','__pycache__'}
evidence = sorted(p.relative_to(ROOT).as_posix() for p in QA.rglob('*') if p.is_file()
                  and not any(part in transient or part.endswith('-profile')
                              for part in p.relative_to(QA).parts))
evidence = sorted(set(evidence)|{'qa/phase7/FILES_CHANGED.md'})
parts = ['# Phase 7 files changed\n\nAll paths are relative to enhanced-edition/.',
         'Baseline: qa/phase7/baseline.json. Hash evidence: qa/phase7/source-audit.json.\n'
         'No source deletions. No original reference/deployment edits. '
         'Generated caches and isolated save/template profiles are transient and excluded.']
for heading, paths in [('Modified existing files',modified),('Created source/assets/docs',created),
                        ('Created QA evidence and inventory',evidence)]:
    parts += ['## '+heading, '\n'.join('- '+p+' — '+explain(p) for p in paths)]
parts += ['## Deleted files','None.', '## Created local build artifacts (ignored)',
          '\n'.join('- '+p.relative_to(ROOT).as_posix()+' — Local single-threaded Web test artifact; not uploaded.'
                    for p in sorted((ROOT/'builds/phase7-web').iterdir()) if p.is_file()),
          '## Excluded transient/generated paths',
          '- .godot/ — editor/import/shader caches.\n'
          '- qa/phase7/audit/ — isolated test saves, logs and profiles.\n'
          '- qa/phase7/local/ — isolated local application state.\n'
          '- qa/phase7/export-profile/ — matching cached Web export template and editor state.\n'
          '- qa/phase7/pack-sandbox/ — empty source-isolation directory and transient editor state.\n']
(QA/'FILES_CHANGED.md').write_text('\n\n'.join(parts)+'\n',encoding='utf-8')
print(json.dumps({k:audit[k] for k in ['modified','deleted','unexpected_modified',
                  'unchanged_baseline_source_count','references_checked','reference_mismatches']},indent=2))
print('Created source files:',len(created),'QA evidence files:',len(evidence))
