"""Preserve an immutable source snapshot, real saves, and a verified ZIP.

Run `stage` first, test the separate restore directory, then run `archive`.
No gameplay files or existing saves are modified by this tool.
"""
import datetime
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parents[1]
STATE = ROOT / 'qa' / 'checkpoint-session.json'
BACKUPS = Path(r'C:\Users\prana\TMTD-Enhanced-Backups')
DOCS = ['GAME_STATE_CHECKPOINT.md', 'NIGHTFALL_HANDOFF.md', 'AGENTS.md', 'tools/checkpoint_validate.py', 'tools/checkpoint_project.py']

def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()

def excluded(rel):
    parts = rel.parts
    if any(p in {'.git', '.godot', '__pycache__', 'shader_cache', 'node_modules'} for p in parts):
        return True
    if parts[0] in {'builds', 'exports', '.aws', '.codex', '.agents'}:
        return True
    if any(p.endswith('-profile') for p in parts) or 'source-before' in parts:
        return True
    if rel.name.startswith('.env') or rel.suffix.lower() in {'.zip', '.tmp', '.log', '.avi', '.mp4', '.pem', '.key'}:
        return True
    if parts[0] == 'qa' and (rel.suffix.lower() in {'.png', '.wav'} or 'Godot' in parts or 'profile' in parts):
        return True
    if rel.name == 'checkpoint-session.json':
        return True
    return False

def git(*args):
    return subprocess.check_output(['git', *args], cwd=ROOT)

if sys.argv[1] == 'stage':
    stamp = datetime.datetime.now().strftime('%Y%m%d-%H%M')
    base = Path(tempfile.mkdtemp(prefix='TMTD-M28-'))
    project = base / 'project'
    audit = base / 'checkpoint-audit'
    audit.mkdir()
    records = []
    omitted = []
    for directory, dirs, files in os.walk(ROOT):
        parent = Path(directory)
        dirs[:] = [d for d in dirs if not excluded((parent / d).relative_to(ROOT))]
        for name in files:
            path = parent / name
            rel = path.relative_to(ROOT)
            if excluded(rel):
                omitted.append(str(rel))
                continue
            target = project / rel
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(path, target)
            records.append({'path': rel.as_posix(), 'bytes': path.stat().st_size, 'sha256': digest(path)})
    (audit / 'source-manifest.json').write_text(json.dumps(records, indent=2), encoding='utf-8')
    (audit / 'omitted-files.json').write_text(json.dumps(omitted, indent=2), encoding='utf-8')
    (audit / 'initial-git-status.txt').write_bytes(git('status', '--short', '--untracked-files=all'))
    (audit / 'initial-source-diff.patch').write_bytes(git('diff', '--binary', '--', '.', ':!qa'))
    (audit / 'initial-head.txt').write_bytes(git('rev-parse', 'HEAD'))
    bundle = subprocess.run(['git', 'bundle', 'create', str(audit / 'history.bundle'), '--all'], cwd=ROOT, capture_output=True)
    (audit / 'git-bundle-result.txt').write_bytes(bundle.stdout + bundle.stderr)
    save_source = Path(os.environ['APPDATA']) / 'TMTD-Enhanced-Edition'
    save_records = []
    if save_source.exists():
        for path in save_source.iterdir():
            if path.is_file() and path.suffix.lower() in {'.json', '.bak', '.cfg', '.tmp'}:
                dest = base / 'gameplay-saves' / 'existing-user-profile' / path.name
                dest.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(path, dest)
                save_records.append({'source': str(path), 'name': path.name, 'sha256': digest(path), 'bytes': path.stat().st_size})
    (audit / 'existing-saves-manifest.json').write_text(json.dumps(save_records, indent=2), encoding='utf-8')
    state = {'stamp': stamp, 'base': str(base), 'project': str(project), 'archive': str(BACKUPS / f'TMTD-Enhanced-M2.8-Checkpoint-{stamp}.zip'), 'save_source': str(save_source)}
    STATE.write_text(json.dumps(state, indent=2), encoding='utf-8')
    print(json.dumps(state, indent=2))
    print(f'Preserved {len(records)} project files, {sum(r["bytes"] for r in records)} bytes; {len(save_records)} real save/settings files; Git bundle exit={bundle.returncode}')

elif sys.argv[1] == 'archive':
    state = json.loads(STATE.read_text())
    base = Path(state['base'])
    project = Path(state['project'])
    audit = base / 'checkpoint-audit'
    # Tests may create imports/cache/output in the restored copy; include only
    # the original immutable source list, plus the finalized checkpoint docs.
    records = json.loads((audit / 'source-manifest.json').read_text())
    for name in DOCS:
        shutil.copy2(ROOT / name, project / name)
    paths = {record['path'] for record in records} | set(DOCS)
    for record in records:
        if record['path'] not in DOCS:
            assert digest(project / record['path']) == record['sha256'], 'Restoration changed source: ' + record['path']
            assert digest(ROOT / record['path']) == record['sha256'], 'Working source changed: ' + record['path']
    for name in DOCS:
        paths.add(name)
    final = [{'path': p, 'bytes': (project / p).stat().st_size, 'sha256': digest(project / p)} for p in sorted(paths)]
    for saved in json.loads((audit / 'existing-saves-manifest.json').read_text()):
        assert digest(Path(saved['source'])) == saved['sha256'], 'Original user save changed: ' + saved['source']
        assert digest(base / 'gameplay-saves/existing-user-profile' / saved['name']) == saved['sha256']
    save_manifest = [{'path': p.relative_to(base).as_posix(), 'bytes': p.stat().st_size, 'sha256': digest(p)} for p in (base / 'gameplay-saves').rglob('*') if p.is_file()]
    (audit / 'all-preserved-saves-manifest.json').write_text(json.dumps(save_manifest, indent=2), encoding='utf-8')
    (audit / 'archive-source-manifest.json').write_text(json.dumps(final, indent=2), encoding='utf-8')
    (audit / 'final-git-status.txt').write_bytes(git('status', '--short', '--untracked-files=all'))
    (audit / 'final-head.txt').write_bytes(git('rev-parse', 'HEAD'))
    initial_head = (audit / 'initial-head.txt').read_text().strip()
    incremental = subprocess.run(['git', 'bundle', 'create', str(audit / 'checkpoint-commits.bundle'), initial_head + '..HEAD'], cwd=ROOT, capture_output=True)
    assert incremental.returncode == 0, incremental.stderr.decode(errors='replace')
    target = Path(state['archive'])
    assert not target.exists(), 'Refusing to overwrite existing checkpoint'
    with zipfile.ZipFile(target, 'x', zipfile.ZIP_DEFLATED, compresslevel=6) as archive:
        for record in final:
            archive.write(project / record['path'], 'project/' + record['path'])
        for folder in ['checkpoint-audit', 'gameplay-saves']:
            for path in (base / folder).rglob('*'):
                if path.is_file():
                    archive.write(path, path.relative_to(base).as_posix())
    with zipfile.ZipFile(target) as archive:
        assert archive.testzip() is None, 'ZIP CRC failure'
        assert 'project/project.godot' in archive.namelist()
        assert 'project/scenes/slice/NightfallOpening.tscn' in archive.namelist()
        for record in final:
            assert hashlib.sha256(archive.read('project/' + record['path'])).hexdigest() == record['sha256'], record['path']
        for record in save_manifest:
            assert hashlib.sha256(archive.read(record['path'])).hexdigest() == record['sha256'], record['path']
        report = {'archive': str(target), 'bytes': target.stat().st_size, 'sha256': digest(target), 'entries': len(archive.namelist()), 'project_files': len(final), 'crc': 'PASS', 'all_project_hashes': 'PASS', 'working_source_unchanged': 'PASS'}
    (audit / 'zip-verification.json').write_text(json.dumps(report, indent=2), encoding='utf-8')
    Path(str(target) + '.verification.json').write_text(json.dumps(report, indent=2), encoding='utf-8')
    print(json.dumps(report, indent=2))
else:
    raise SystemExit('Use stage or archive')
