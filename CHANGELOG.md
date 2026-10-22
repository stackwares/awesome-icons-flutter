## Unreleased

- Add an offline APK/AAB/IPA and bundle font verifier. It resolves the app's
  icon dependency, rejects missing or altered font assets/registrations, and
  catches release tree-shaking caused by IconData in consuming dependencies.
- Document that consumers must never construct Flutter IconData for Awesome
  Icons font families, including in third-party widget adapters.

Breaking: `AwesomeIconData` is a font-family-qualified code point. It no
longer wraps Flutter `IconData`. Paint icons with `AwesomeIcon`. Flutter's
`Icon` widget cannot take these glyphs. Fonts ship in full, so consuming
apps do not need `--no-tree-shake-icons` for this package.

Deleted `AwesomeIconData.create`, `.primary`, and `.secondary`. Construct
`AwesomeIconData` with a code point and `fontFamily`. Duo and Duotone
secondary glyphs are `codePoint + 0x100000`.
