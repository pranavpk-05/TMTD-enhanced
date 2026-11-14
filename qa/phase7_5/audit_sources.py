"""Read-only hash/regression inventory; writes evidence only inside enhanced-edition."""
import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
QA = ROOT / 'qa/phase7_5'
SKIP = {'.godot', 'builds', 'qa'}
TRANSIENT = {'audit', 'local', 'pack-sandbox', 'export-profile'}

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

before = json.loads((QA/'baseline.json').read_text(encoding='utf-8-sig'))
current = {p.relative_to(ROOT).as_posix(): sha(p) for p in ROOT.rglob('*')
           if p.is_file() and p.relative_to(ROOT).parts[0] not in SKIP}
modified = sorted(k for k in before if k in current and before[k] != current[k])
created = sorted(set(current)-set(before))
deleted = sorted(set(before)-set(current))
reference = json.loads((ROOT.parent/'audit/phase-3/baseline.json').read_text(encoding='utf-8-sig'))
reference = {k:v for k,v in reference.items() if k.startswith(('reference-repo/','reference-web-export/'))}
reference_bad = [k for k,v in reference.items() if not (ROOT.parent/k).is_file() or sha(ROOT.parent/k) != v.lower()]
allowed = {'.gitignore','README.md','DEVELOPMENT_PROGRESS.md','export_presets.cfg','project.godot',
           'scripts/visuals/visual_director.gd','scripts/visuals/environment_dressing.gd',
           'scripts/visuals/prop_details.gd','shaders/aged_surface.gdshader'}
logs = {}
for path in sorted(QA.glob('*.log')):
    raw = path.read_bytes()
    text = raw.decode('utf-16' if raw.startswith(b'\xff\xfe') else 'utf-8-sig',errors='replace')
    results = re.findall(r'(\w+_RESULT) checks=(\d+) failures=(\d+)',text)
    errors = [s.strip() for s in text.splitlines() if s.startswith(('ERROR:','SCRIPT ERROR:')) or ' : ERROR:' in s]
    logs[path.name] = {'results':results,'errors':errors}
exports = {p.relative_to(ROOT).as_posix():{'bytes':p.stat().st_size,'sha256':sha(p)}
           for folder in ['builds/phase7_5-web','builds/phase7_5-windows']
           for p in (ROOT/folder).glob('*') if p.is_file()}
audit = {'modified':modified,'created':created,'deleted':deleted,
         'unexpected_modified':sorted(set(modified)-allowed),
         'unchanged_baseline_source_count':sum(current.get(k)==v for k,v in before.items()),
         'references_checked':len(reference),'reference_mismatches':reference_bad,
         'source_sha256':current,'exports':exports,'logs':logs}
(QA/'source-audit.json').write_text(json.dumps(audit,indent=2)+'\n',encoding='utf-8')

explain = {
 '.gitignore':'Ignore isolated verification profiles and sandbox.',
 'README.md':'Current build, report and acceptance limits.',
 'DEVELOPMENT_PROGRESS.md':'Phase 7.5 progress and pending acceptance.',
 'export_presets.cfg':'Explicit new art/module resources in both presets; Windows version metadata.',
 'project.godot':'Build version only; renderer/input/thread settings retained.',
 'scripts/visuals/visual_director.gd':'Attach modular art finish systems.',
 'scripts/visuals/environment_dressing.gd':'Remove old slats/flat curtain/blanket duplicates replaced by finished geometry.',
 'scripts/visuals/prop_details.gd':'Orient photograph frames to real approach; move card stand behind print.',
 'shaders/aged_surface.gdshader':'Restrained macro/tile colour variation without new samples.',
 'PHASE7_5_REPORT.md':'Scope, verification results, risks and partial acceptance.',
}
def description(path):
    if path in explain: return explain[path]
    if path.endswith('.uid'): return 'Godot stable script identifier.'
    if path.endswith('.import'): return 'Godot import configuration; photograph capped at 512px.'
    if path.startswith('assets/art/'):
        return 'Original fictional photograph or its provenance/prompts.'
    if path.startswith('scripts/visuals/'):
        return 'Reusable render-only geometry, evidence, furniture or signage refinement.'
    if path.startswith('tests/'):
        return 'Isolated runtime art, capture, live performance or Round observation QA.'
    return 'Verification evidence, reproducible procedure, log, measurement or capture.'
lines = ['# Phase 7.5 files changed','','All paths relative to enhanced-edition/.',
         'Baseline: qa/phase7_5/baseline.json; hashes: qa/phase7_5/source-audit.json.',
         'No source deletions. Transient .godot/save/template/sandbox files excluded.','',
         '## Modified existing files','']
lines += [f'- `{k}` — {description(k)}' for k in modified]
lines += ['','## Created source/assets/docs','']
lines += [f'- `{k}` — {description(k)}' for k in created]
lines += ['','## Created QA evidence and procedures','']
for p in sorted(QA.rglob('*')):
    if not p.is_file() or any(part in TRANSIENT or part.endswith('profile') for part in p.relative_to(QA).parts): continue
    lines.append(f'- `{p.relative_to(ROOT).as_posix()}` — {description(p.relative_to(ROOT).as_posix())}')
lines += ['','## Generated staging artifacts','']
lines += [f'- `{k}` — {v["bytes"]:,} bytes; separate local staging output, not deployed.' for k,v in exports.items()]
lines += ['','A Windows PCK is not a standalone executable. Windows release export is blocked by missing templates.',
          'Original reference files checked: '+str(len(reference))+'. Mismatches: '+str(len(reference_bad))+'.',
          'Unchanged baseline source files: '+str(audit['unchanged_baseline_source_count'])+'.',
          'Old gameplay/AI/audio/scare scripts, old tests and Tara drawing must remain hash-identical.','']
(QA/'FILES_CHANGED.md').write_text('\n'.join(lines),encoding='utf-8')
print(json.dumps({k:audit[k] for k in ['modified','created','deleted','unexpected_modified','references_checked','reference_mismatches','unchanged_baseline_source_count']},indent=2))
