"""Offline regression checks for the release font gate."""
import json
from pathlib import Path
import tempfile
import unittest
from zipfile import ZipFile

from verify_release_fonts import FontVerificationError, main, package_root, verify


class ReleaseFontsTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.base = Path(self.temp.name)
        self.root = self.base / 'icons'
        (self.root / 'assets/fonts').mkdir(parents=True)
        self.fonts = {'packages/awesome_icons/assets/fonts/first.otf': b'full first font',
                      'packages/awesome_icons/assets/fonts/second.otf': b'full second font'}
        lines = ['name: awesome_icons', 'flutter:', '  fonts:']
        self.manifest = []
        for index, (asset, data) in enumerate(self.fonts.items()):
            relative = asset.removeprefix('packages/awesome_icons/')
            (self.root / relative).write_bytes(data)
            lines.extend([f'    - family: Font {index}', f'      fonts: [{{asset: {relative}}}]'])
            self.manifest.append({'family': f'packages/awesome_icons/Font {index}',
                                  'fonts': [{'asset': asset}]})
        (self.root / 'pubspec.yaml').write_text('\n'.join(lines) + '\n')

    def archive(self, prefix='assets/flutter_assets/', fonts=None, manifest=None, extension='apk'):
        target = self.base / ('app.' + extension)
        with ZipFile(target, 'w') as archive:
            archive.writestr(prefix + 'FontManifest.json', json.dumps(
                self.manifest if manifest is None else manifest))
            for asset, data in (self.fonts if fonts is None else fonts).items():
                archive.writestr(prefix + asset, data)
        return target

    def test_supported_store_archives(self):
        for extension, prefix in [('apk', 'assets/flutter_assets/'),
                                  ('aab', 'base/assets/flutter_assets/'),
                                  ('ipa', 'Payload/Runner.app/Frameworks/App.framework/flutter_assets/')]:
            with self.subTest(extension=extension):
                self.assertEqual(verify(self.archive(prefix=prefix, extension=extension), self.root), 2)

    def test_bundle_directory(self):
        bundle = self.base / 'flutter_assets'
        bundle.mkdir()
        (bundle / 'FontManifest.json').write_text(json.dumps(self.manifest))
        for asset, data in self.fonts.items():
            path = bundle / asset
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        self.assertEqual(verify(bundle, self.root), 2)

    def test_stripped_font_fails(self):
        fonts = dict(self.fonts)
        fonts[next(iter(fonts))] = b'subset'
        with self.assertRaisesRegex(FontVerificationError, 'changed or stripped'):
            verify(self.archive(fonts=fonts), self.root)

    def test_same_size_corruption_fails(self):
        fonts = dict(self.fonts)
        fonts[next(iter(fonts))] = b'x' * len(next(iter(fonts.values())))
        with self.assertRaisesRegex(FontVerificationError, 'changed or stripped'):
            verify(self.archive(fonts=fonts), self.root)

    def test_missing_file_fails(self):
        fonts = dict(self.fonts)
        del fonts[next(iter(fonts))]
        with self.assertRaisesRegex(FontVerificationError, 'file missing'):
            verify(self.archive(fonts=fonts), self.root)

    def test_missing_registration_fails(self):
        with self.assertRaisesRegex(FontVerificationError, 'registration missing'):
            verify(self.archive(manifest=self.manifest[:1]), self.root)

    def test_missing_manifest_fails(self):
        target = self.base / 'empty.apk'
        with ZipFile(target, 'w'):
            pass
        with self.assertRaisesRegex(FontVerificationError, 'No Flutter FontManifest'):
            verify(target, self.root)

    def test_invalid_manifest_fails(self):
        with self.assertRaisesRegex(FontVerificationError, 'invalid font manifest'):
            verify(self.archive(manifest={}), self.root)

    def test_resolves_app_dependency_instead_of_script_location(self):
        project = self.base / 'app'
        config = project / '.dart_tool/package_config.json'
        config.parent.mkdir(parents=True)
        config.write_text(json.dumps({'packages': [{'name': 'awesome_icons', 'rootUri': '../../icons'}]}))
        self.assertEqual(package_root(project), self.root.resolve())
        self.assertEqual(main(['--project', str(project), str(self.archive())]), 0)

    def test_unresolved_dependency_fails(self):
        project = self.base / 'app'
        config = project / '.dart_tool/package_config.json'
        config.parent.mkdir(parents=True)
        config.write_text(json.dumps({'packages': []}))
        with self.assertRaisesRegex(FontVerificationError, 'not resolved'):
            package_root(project)


if __name__ == '__main__':
    unittest.main()
