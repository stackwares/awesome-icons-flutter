import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

const _metadataPath = 'tool/fontawesome-7.3.0-icons.json';
const _outputPath = 'lib/src/generated_awesome_icons.dart';
const _libraryPath = 'lib/awesome_icons.dart';

const _layeredFontFields = <String>{
  'duotone900',
  'duotoneLight300',
  'duotoneRegular400',
  'duotoneThin100',
  'jellyDuoRegular400',
  'notdogDuoSolid900',
  'sharpDuotoneLight300',
  'sharpDuotoneRegular400',
  'sharpDuotoneSolid900',
  'sharpDuotoneThin100',
  'slabDuoRegular400',
  'slabPressDuoRegular400',
  'utilityDuoSemibold600',
};

const _fonts = <_FontSpec>[
  _FontSpec('brands400', 'assets/fonts/fa-brands-400.otf', 'brands'),
  _FontSpec(
    'chiselRegular400',
    'assets/fonts/fa-chisel-regular-400.otf',
    'chiselRegular',
  ),
  _FontSpec('duotone900', 'assets/fonts/fa-duotone-900.otf', 'duotone'),
  _FontSpec(
    'duotoneLight300',
    'assets/fonts/fa-duotone-light-300.otf',
    'duotoneLight',
  ),
  _FontSpec(
    'duotoneRegular400',
    'assets/fonts/fa-duotone-regular-400.otf',
    'duotoneRegular',
  ),
  _FontSpec(
    'duotoneThin100',
    'assets/fonts/fa-duotone-thin-100.otf',
    'duotoneThin',
  ),
  _FontSpec('etchSolid900', 'assets/fonts/fa-etch-solid-900.otf', 'etchSolid'),
  _FontSpec(
    'graphiteThin100',
    'assets/fonts/fa-graphite-thin-100.otf',
    'graphiteThin',
  ),
  _FontSpec(
    'jellyDuoRegular400',
    'assets/fonts/fa-jelly-duo-regular-400.otf',
    'jellyDuoRegular',
  ),
  _FontSpec(
    'jellyFillRegular400',
    'assets/fonts/fa-jelly-fill-regular-400.otf',
    'jellyFillRegular',
  ),
  _FontSpec(
    'jellyRegular400',
    'assets/fonts/fa-jelly-regular-400.otf',
    'jellyRegular',
  ),
  _FontSpec('light300', 'assets/fonts/fa-light-300.otf', 'light'),
  _FontSpec(
    'mosaicSolid900',
    'assets/fonts/fa-mosaic-solid-900.otf',
    'mosaicSolid',
  ),
  _FontSpec(
    'notdogDuoSolid900',
    'assets/fonts/fa-notdog-duo-solid-900.otf',
    'notdogDuoSolid',
  ),
  _FontSpec(
    'notdogSolid900',
    'assets/fonts/fa-notdog-solid-900.otf',
    'notdogSolid',
  ),
  _FontSpec(
    'pixelRegular400',
    'assets/fonts/fa-pixel-regular-400.otf',
    'pixelRegular',
  ),
  _FontSpec('regular400', 'assets/fonts/fa-regular-400.otf', 'regular'),
  _FontSpec(
    'sharpDuotoneLight300',
    'assets/fonts/fa-sharp-duotone-light-300.otf',
    'sharpDuotoneLight',
  ),
  _FontSpec(
    'sharpDuotoneRegular400',
    'assets/fonts/fa-sharp-duotone-regular-400.otf',
    'sharpDuotoneRegular',
  ),
  _FontSpec(
    'sharpDuotoneSolid900',
    'assets/fonts/fa-sharp-duotone-solid-900.otf',
    'sharpDuotoneSolid',
  ),
  _FontSpec(
    'sharpDuotoneThin100',
    'assets/fonts/fa-sharp-duotone-thin-100.otf',
    'sharpDuotoneThin',
  ),
  _FontSpec(
    'sharpLight300',
    'assets/fonts/fa-sharp-light-300.otf',
    'sharpLight',
  ),
  _FontSpec(
    'sharpRegular400',
    'assets/fonts/fa-sharp-regular-400.otf',
    'sharpRegular',
  ),
  _FontSpec(
    'sharpSolid900',
    'assets/fonts/fa-sharp-solid-900.otf',
    'sharpSolid',
  ),
  _FontSpec('sharpThin100', 'assets/fonts/fa-sharp-thin-100.otf', 'sharpThin'),
  _FontSpec(
    'slabDuoRegular400',
    'assets/fonts/fa-slab-duo-regular-400.otf',
    'slabDuoRegular',
  ),
  _FontSpec(
    'slabPressDuoRegular400',
    'assets/fonts/fa-slab-press-duo-regular-400.otf',
    'slabPressDuoRegular',
  ),
  _FontSpec(
    'slabPressRegular400',
    'assets/fonts/fa-slab-press-regular-400.otf',
    'slabPressRegular',
  ),
  _FontSpec(
    'slabRegular400',
    'assets/fonts/fa-slab-regular-400.otf',
    'slabRegular',
  ),
  _FontSpec('solid900', 'assets/fonts/fa-solid-900.otf', 'solid'),
  _FontSpec('thin100', 'assets/fonts/fa-thin-100.otf', 'thin'),
  _FontSpec(
    'thumbprintLight300',
    'assets/fonts/fa-thumbprint-light-300.otf',
    'thumbprintLight',
  ),
  _FontSpec(
    'utilityDuoSemibold600',
    'assets/fonts/fa-utility-duo-semibold-600.otf',
    'utilityDuoSemibold',
  ),
  _FontSpec(
    'utilityFillSemibold600',
    'assets/fonts/fa-utility-fill-semibold-600.otf',
    'utilityFillSemibold',
  ),
  _FontSpec(
    'utilitySemibold600',
    'assets/fonts/fa-utility-semibold-600.otf',
    'utilitySemibold',
  ),
  _FontSpec(
    'vellumSolid900',
    'assets/fonts/fa-vellum-solid-900.otf',
    'vellumSolid',
  ),
  _FontSpec(
    'whiteboardSemibold600',
    'assets/fonts/fa-whiteboard-semibold-600.otf',
    'whiteboardSemibold',
  ),
];

void main() {
  final metadata =
      jsonDecode(File(_metadataPath).readAsStringSync())
          as Map<String, dynamic>;
  final namesByCodePoint = <int, String>{};
  for (final entry in metadata.entries) {
    final unicode = (entry.value as Map<String, dynamic>)['unicode'] as String?;
    if (unicode != null) {
      namesByCodePoint.putIfAbsent(
        int.parse(unicode, radix: 16),
        () => entry.key,
      );
    }
  }

  final buffer = StringBuffer(
    '''// GENERATED CODE - DO NOT MODIFY BY HAND.\n// Run: dart run tool/generate_icons.dart\n\npart of '../awesome_icons.dart';\n\n/// Style-qualified icon constants generated from Font Awesome 7.3 metadata.\n@staticIconProvider\nabstract final class AwesomeIcons {\n''',
  );
  var count = 0;
  for (final font in _fonts) {
    final codePoints =
        _readCodePoints(File(font.assetPath).readAsBytesSync())
            .where(
              (codePoint) =>
                  codePoint < 0x100000 &&
                  namesByCodePoint.containsKey(codePoint),
            )
            .toList()
          ..sort();
    final isLayered = _layeredFontFields.contains(font.fontField);
    for (final codePoint in codePoints) {
      final name = '${font.prefix}${_upperCamel(namesByCodePoint[codePoint]!)}';
      if (isLayered) {
        buffer.writeln(
          '  static const AwesomeIconData $name = AwesomeIconData(',
        );
        buffer.writeln('    IconData(');
        buffer.writeln('      0x${codePoint.toRadixString(16)},');
        buffer.writeln('      fontFamily: AwesomeIconFonts.${font.fontField},');
        buffer.writeln('      fontPackage: awesomeIconsPackage,');
        buffer.writeln('    ),');
        buffer.writeln('    secondary: IconData(');
        buffer.writeln('      0x${(codePoint + 0x100000).toRadixString(16)},');
        buffer.writeln('      fontFamily: AwesomeIconFonts.${font.fontField},');
        buffer.writeln('      fontPackage: awesomeIconsPackage,');
        buffer.writeln('    ),');
        buffer.writeln('  );');
      } else {
        buffer.writeln(
          '  static const AwesomeIconData $name = AwesomeIconData(',
        );
        buffer.writeln('    IconData(');
        buffer.writeln('      0x${codePoint.toRadixString(16)},');
        buffer.writeln('      fontFamily: AwesomeIconFonts.${font.fontField},');
        buffer.writeln('      fontPackage: awesomeIconsPackage,');
        buffer.writeln('    ),');
        buffer.writeln('  );');
      }
      count++;
    }
  }
  buffer.writeln('}');
  Directory('lib/src').createSync(recursive: true);
  File(_outputPath).writeAsStringSync(buffer.toString());
  _replaceLegacyCatalog();
  stdout.writeln('Generated $count style-qualified icon constants.');
}

String _upperCamel(String value) => value
    .split('-')
    .map(
      (part) =>
          part.isEmpty ? '' : '${part[0].toUpperCase()}${part.substring(1)}',
    )
    .join();

void _replaceLegacyCatalog() {
  final file = File(_libraryPath);
  final source = file.readAsStringSync();
  const generatedPart = "part 'src/generated_awesome_icons.dart';";
  if (source.contains(generatedPart)) return;
  const startMarker = '/// Icon constants used by VibeTree';
  const endMarker =
      '/// Creates [IconData] values backed by fonts bundled with `awesome_icons`.';
  final start = source.indexOf(startMarker);
  final end = source.indexOf(endMarker);
  if (start < 0 || end < 0 || end <= start) {
    throw StateError('Could not find the legacy AwesomeIcons catalog markers.');
  }
  final withoutCatalog =
      '${source.substring(0, start)}${source.substring(end)}';
  const importDirective = "import 'package:flutter/widgets.dart';";
  final importEnd =
      withoutCatalog.indexOf(importDirective) + importDirective.length;
  if (importEnd < importDirective.length) {
    throw StateError('Could not find the Flutter import.');
  }
  file.writeAsStringSync(
    '${withoutCatalog.substring(0, importEnd)}\n\n$generatedPart${withoutCatalog.substring(importEnd)}',
  );
}

Set<int> _readCodePoints(Uint8List bytes) {
  final data = ByteData.sublistView(bytes);
  final tableCount = data.getUint16(4);
  var cmapOffset = -1;
  for (var index = 0; index < tableCount; index++) {
    final offset = 12 + index * 16;
    if (String.fromCharCodes(bytes.sublist(offset, offset + 4)) == 'cmap') {
      cmapOffset = data.getUint32(offset + 8);
      break;
    }
  }
  if (cmapOffset < 0) throw StateError('Font has no cmap table.');
  final recordCount = data.getUint16(cmapOffset + 2);
  final codePoints = <int>{};
  for (var index = 0; index < recordCount; index++) {
    final record = cmapOffset + 4 + index * 8;
    final subtable = cmapOffset + data.getUint32(record + 4);
    switch (data.getUint16(subtable)) {
      case 4:
        codePoints.addAll(_readFormat4(data, subtable));
        break;
      case 12:
        codePoints.addAll(_readFormat12(data, subtable));
        break;
    }
  }
  return codePoints;
}

Set<int> _readFormat4(ByteData data, int offset) {
  final segmentCount = data.getUint16(offset + 6) ~/ 2;
  final endCodes = offset + 14;
  final startCodes = endCodes + segmentCount * 2 + 2;
  final deltas = startCodes + segmentCount * 2;
  final rangeOffsets = deltas + segmentCount * 2;
  final codePoints = <int>{};
  for (var segment = 0; segment < segmentCount; segment++) {
    final start = data.getUint16(startCodes + segment * 2);
    final end = data.getUint16(endCodes + segment * 2);
    final delta = data.getInt16(deltas + segment * 2);
    final rangeOffset = data.getUint16(rangeOffsets + segment * 2);
    for (var codePoint = start; codePoint <= end; codePoint++) {
      final glyph = rangeOffset == 0
          ? (codePoint + delta) & 0xffff
          : _glyphAt(
              data,
              rangeOffsets +
                  segment * 2 +
                  rangeOffset +
                  (codePoint - start) * 2,
              delta,
            );
      if (glyph != 0) {
        codePoints.add(codePoint);
      }
    }
  }
  return codePoints;
}

int _glyphAt(ByteData data, int offset, int delta) {
  final glyph = data.getUint16(offset);
  return glyph == 0 ? 0 : (glyph + delta) & 0xffff;
}

Set<int> _readFormat12(ByteData data, int offset) {
  final groupCount = data.getUint32(offset + 12);
  final codePoints = <int>{};
  for (var group = 0; group < groupCount; group++) {
    final groupOffset = offset + 16 + group * 12;
    final start = data.getUint32(groupOffset);
    final end = data.getUint32(groupOffset + 4);
    for (var codePoint = start; codePoint <= end; codePoint++) {
      codePoints.add(codePoint);
    }
  }
  return codePoints;
}

class _FontSpec {
  const _FontSpec(this.fontField, this.assetPath, this.prefix);

  final String fontField;
  final String assetPath;
  final String prefix;
}
