#!/usr/bin/env python3
"""Replay the fixed sextic certificates on GitHub-hosted runners."""
from argparse import ArgumentParser
from pathlib import Path
import json
import os
import re
import subprocess
import tarfile

import verify_task as verify

ROOTS = ('0023120', '1023020', '1023120')
BATCHES = Path('FivePointEnergy/Tasks/G6/Batches')
LIB = Path('.lake/build/lib/lean')
PREBUILD = ('+Verification.AxiomAudit', '+FivePointEnergy.Tasks.G6.Batch')


def paths(root):
    directory = BATCHES / f'g6_root0_{root}'
    modules = sorted(directory.glob('Replay*.lean'))
    assert modules and all(re.fullmatch(r'Replay[0-9]+', p.stem) for p in modules)
    return directory, modules


def namespace(path):
    return path.with_suffix('').as_posix().replace('/', '.')


def lake(*args):
    subprocess.run(['lake', *args], check=True)


def plan():
    jobs = []
    for root in ROOTS:
        _, modules = paths(root)
        for start in range(0, len(modules), 36):
            jobs.append(dict(root=root, start=start))
    with open(os.environ['GITHUB_OUTPUT'], 'a', encoding='utf-8') as output:
        print('shards=' + json.dumps(jobs), file=output)


def replay(root, start):
    directory, modules = paths(root)
    selected = modules[start:start + 36]
    assert selected and start % 36 == 0
    prefix = re.escape(namespace(directory))
    for p in selected:
        source = p.read_text(encoding='utf-8')
        rewritten = re.sub(r'^public import ' + prefix + r'\.Replay[0-9]+\n',
                           '', source, flags=re.M)
        p.write_text(rewritten, encoding='utf-8')
    lake('build', *('+' + namespace(p) + ':olean' for p in selected))
    with tarfile.open('cloud-replay.tar.gz', 'w:gz') as archive:
        for p in selected:
            compiled = LIB / p.with_suffix('.olean')
            assert compiled.is_file(), compiled
            for suffix in ('', '.private', '.server'):
                blob = compiled.with_name(compiled.name + suffix)
                if blob.is_file():
                    archive.add(blob, arcname=blob.as_posix())


def certify(root):
    directory, modules = paths(root)
    name = namespace(directory)
    extra = set()
    for file in modules:
        for module in re.findall(r"^(?:(?:public|private) )?import (?:all )?([A-Za-z0-9_.]+)",
                                 file.read_text(encoding='utf-8'), re.M):
            if not module.startswith(name + '.Replay'):
                extra.add('+' + module)
    lake('build', *PREBUILD, *sorted(extra))
    for archive in sorted(Path('cloud-artifacts').glob('*/cloud-replay.tar.gz')):
        with tarfile.open(archive) as proofs:
            for member in proofs.getmembers():
                path = Path(member.name)
                assert member.isfile() and path.parent == LIB / directory
                assert re.fullmatch(r'Replay[0-9]+\.olean(?:\.(?:private|server))?', path.name), path
            proofs.extractall(filter='data')
    assert all((LIB / p.with_suffix('.olean')).is_file() for p in modules)
    data = directory / 'Data.lean'
    body = data.read_text(encoding='utf-8')
    prefix = re.escape(name)
    body = re.sub(r'^import ' + prefix + r'\.Replay[0-9]+\n', '', body, flags=re.M)
    anchor = f'public import {name}.Base\n'
    assert anchor in body
    imports = ''.join(f'import {namespace(p)}\n' for p in modules)
    data.write_text(body.replace(anchor, anchor + imports, 1), encoding='utf-8')
    for source in (data, directory.with_suffix('.lean')):
        compiled = LIB / source.with_suffix('.olean')
        lake('env', 'lean', '-o', str(compiled), str(source))
    selection = f'batch-g6-root0-{root}'
    checks = verify.g6_batch_checks('G6-8', selection)
    verify.run_lean(verify.find_lake(), verify.lean_source(checks))
    print(f'G6-8 {selection}: verified full StrictOnBlock, path decode and transitive axioms')


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=('plan', 'replay', 'certify'))
    parser.add_argument('--root', choices=ROOTS)
    parser.add_argument('--start', type=int)
    arguments = parser.parse_args()
    if arguments.mode == 'plan':
        plan()
    elif arguments.mode == 'replay':
        replay(arguments.root, arguments.start)
    else:
        certify(arguments.root)
