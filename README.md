# awesome_icons

Private reusable Font Awesome icon-font assets for Flutter.

## Install locally

Place this package alongside a Flutter project and add the following to that
project's `pubspec.yaml`:

```yaml
dependencies:
  awesome_icons:
    path: ../awesome_icons
```

## Use an icon

```dart
import 'package:awesome_icons/awesome_icons.dart';

final userIcon = AwesomeIconData.create(
  0xf2b9,
  fontFamily: AwesomeIconFonts.solid900,
);

// Example: Icon(userIcon)
```

Use a codepoint from the Font Awesome metadata that matches the selected
typeface. This package deliberately does not guess glyph names or codepoints.

## License and distribution

This package contains nonstandard Font Awesome style families. It is marked
`publish_to: none` and is intended for private local use only. Confirm your
Font Awesome license before copying, publishing, or redistributing these font
assets.
