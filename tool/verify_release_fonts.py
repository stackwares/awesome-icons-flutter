#!/usr/bin/env python3
"""Verify Awesome Icons fonts in existing Flutter APK/AAB/IPA files or bundles.

Uses only the Python standard library. Does not build, extract, or upload apps.
"""
import argparse
import json
from pathlib import Path, PurePosixPath
import re
import sys
from urllib.parse import unquote, urljoin, urlparse
from zipfile import BadZipFile, ZipFile


class FontVerificationError(ValueError):
    pass


def package_root(project):
    config = project.resolve() / '.dart_tool/package_config.json'
    data = json.loads(config.read_text())
    package = next((p for p in data['packages'] if p['name'] == 'awesome_icons'), None)
    if package is None:
        raise FontVerificationError('awesome_icons is not resolved for this project.')
    uri = urlparse(urljoin(config.as_uri(), package['rootUri']))
    if uri.scheme != 'file':
        raise FontVerificationError('awesome_icons must resolve to a local package.')
    return Path(unquote(uri.path))


def expected_fonts(root):
    # Read the package's font declarations without requiring a YAML dependency.
    # Fail closed if the package switches away from these asset declarations.
    source = (root / 'pubspec.yaml').read_text()
    families = re.findall(
        r'^\s*- family:\s*([^\n]+)\n(.*?)(?=^\s*- family:|\Z)',
        source, re.MULTILINE | re.DOTALL,
    )
    result = {}
    for family, block in families:
        assets = re.findall(r'\basset:\s*[\'\"]?(assets/fonts/[\w.-]+\.(?:otf|ttf))', block)
        if not assets:
            raise FontVerificationError(f'Cannot read font assets for {family}.')
        family = 'packages/awesome_icons/' + family.strip(' \t\'\"')
        result[family] = {'packages/awesome_icons/' + asset: (root / asset).read_bytes()
                          for asset in assets}
    if not result:
        raise FontVerificationError('No Awesome Icons font declarations found.')
    return result


def verify(artifact, root):
    expected = expected_fonts(root)
    archive = None
    if artifact.is_dir():
        names = [p.relative_to(artifact).as_posix() for p in artifact.rglob('FontManifest.json')]
        read = lambda name: (artifact / name).read_bytes()
    else:
        archive = ZipFile(artifact)
        names = archive.namelist()
        read = archive.read
    try:
        manifests = [n for n in names if PurePosixPath(n).name == 'FontManifest.json']
        if not manifests:
            raise FontVerificationError('No Flutter FontManifest.json found in artifact.')
        errors = []
        checked = 0
        for manifest in manifests:
            prefix = manifest.removesuffix('FontManifest.json')
            entries = json.loads(read(manifest))
            if not isinstance(entries, list):
                raise FontVerificationError(f'{manifest}: invalid font manifest.')
            by_family = {e['family']: e['fonts'] for e in entries}
            for family, assets in expected.items():
                registered = {f['asset'] for f in by_family.get(family, [])}
                for asset, original in assets.items():
                    if asset not in registered:
                        errors.append(f'{manifest}: font registration missing: {family} / {asset}')
                    try:
                        bundled = read(prefix + asset)
                    except (KeyError, FileNotFoundError):
                        errors.append(f'{prefix + asset}: font file missing')
                        continue
                    if bundled != original:
                        errors.append(f'{prefix + asset}: font changed or stripped '
                                      f'({len(bundled):,} bytes; expected {len(original):,})')
                    checked += 1
        if errors:
            raise FontVerificationError('\n'.join(errors))
        return checked
    finally:
        if archive is not None:
            archive.close()


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('artifact', type=Path, help='Existing APK, AAB, IPA, or Flutter bundle directory')
    parser.add_argument('--project', type=Path, default=Path.cwd(),
                        help='App project with resolved .dart_tool/package_config.json (default: current directory)')
    args = parser.parse_args(argv)
    try:
        count = verify(args.artifact, package_root(args.project))
    except (FontVerificationError, OSError, BadZipFile, ValueError, KeyError, TypeError) as error:
        print(f'FAIL: {error}', file=sys.stderr)
        return 1
    print(f'PASS: {count} Awesome Icons fonts match the app\'s resolved package in {args.artifact}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
