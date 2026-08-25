## Unreleased

Breaking: `AwesomeIconData` is a font-family-qualified code point. It no
longer wraps Flutter `IconData`. Paint icons with `AwesomeIcon`. Flutter's
`Icon` widget cannot take these glyphs. Fonts ship in full, so consuming
apps do not need `--no-tree-shake-icons` for this package.

Deleted `AwesomeIconData.create`, `.primary`, and `.secondary`. Construct
`AwesomeIconData` with a code point and `fontFamily`. Duo and Duotone
secondary glyphs are `codePoint + 0x100000`.

## 0.0.1

* TODO: Describe initial release.
