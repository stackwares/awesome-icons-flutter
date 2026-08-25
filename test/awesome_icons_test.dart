import 'dart:io';

import 'package:awesome_icons/awesome_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('catalog is package-qualified for every bundled font family', () {
    final representatives = <(AwesomeIconData, String)>[
      (AwesomeIcons.brandsGithub, AwesomeIconFonts.brands400),
      (AwesomeIcons.chiselRegularStar, AwesomeIconFonts.chiselRegular400),
      (AwesomeIcons.duotoneStar, AwesomeIconFonts.duotone900),
      (AwesomeIcons.duotoneLightStar, AwesomeIconFonts.duotoneLight300),
      (AwesomeIcons.duotoneRegularStar, AwesomeIconFonts.duotoneRegular400),
      (AwesomeIcons.duotoneThinStar, AwesomeIconFonts.duotoneThin100),
      (AwesomeIcons.etchSolidStar, AwesomeIconFonts.etchSolid900),
      (AwesomeIcons.graphiteThinStar, AwesomeIconFonts.graphiteThin100),
      (AwesomeIcons.jellyDuoRegularStar, AwesomeIconFonts.jellyDuoRegular400),
      (AwesomeIcons.jellyFillRegularStar, AwesomeIconFonts.jellyFillRegular400),
      (AwesomeIcons.jellyRegularStar, AwesomeIconFonts.jellyRegular400),
      (AwesomeIcons.lightStar, AwesomeIconFonts.light300),
      (AwesomeIcons.mosaicSolidStar, AwesomeIconFonts.mosaicSolid900),
      (AwesomeIcons.notdogDuoSolidStar, AwesomeIconFonts.notdogDuoSolid900),
      (AwesomeIcons.notdogSolidStar, AwesomeIconFonts.notdogSolid900),
      (AwesomeIcons.pixelRegularStar, AwesomeIconFonts.pixelRegular400),
      (AwesomeIcons.regularStar, AwesomeIconFonts.regular400),
      (
        AwesomeIcons.sharpDuotoneLightStar,
        AwesomeIconFonts.sharpDuotoneLight300,
      ),
      (
        AwesomeIcons.sharpDuotoneRegularStar,
        AwesomeIconFonts.sharpDuotoneRegular400,
      ),
      (
        AwesomeIcons.sharpDuotoneSolidStar,
        AwesomeIconFonts.sharpDuotoneSolid900,
      ),
      (AwesomeIcons.sharpDuotoneThinStar, AwesomeIconFonts.sharpDuotoneThin100),
      (AwesomeIcons.sharpLightStar, AwesomeIconFonts.sharpLight300),
      (AwesomeIcons.sharpRegularStar, AwesomeIconFonts.sharpRegular400),
      (AwesomeIcons.sharpSolidStar, AwesomeIconFonts.sharpSolid900),
      (AwesomeIcons.sharpThinStar, AwesomeIconFonts.sharpThin100),
      (AwesomeIcons.slabDuoRegularStar, AwesomeIconFonts.slabDuoRegular400),
      (
        AwesomeIcons.slabPressDuoRegularStar,
        AwesomeIconFonts.slabPressDuoRegular400,
      ),
      (AwesomeIcons.slabPressRegularStar, AwesomeIconFonts.slabPressRegular400),
      (AwesomeIcons.slabRegularStar, AwesomeIconFonts.slabRegular400),
      (AwesomeIcons.solidStar, AwesomeIconFonts.solid900),
      (AwesomeIcons.thinStar, AwesomeIconFonts.thin100),
      (AwesomeIcons.thumbprintLightStar, AwesomeIconFonts.thumbprintLight300),
      (
        AwesomeIcons.utilityDuoSemiboldStar,
        AwesomeIconFonts.utilityDuoSemibold600,
      ),
      (
        AwesomeIcons.utilityFillSemiboldStar,
        AwesomeIconFonts.utilityFillSemibold600,
      ),
      (AwesomeIcons.utilitySemiboldStar, AwesomeIconFonts.utilitySemibold600),
      (AwesomeIcons.vellumSolidStar, AwesomeIconFonts.vellumSolid900),
      (
        AwesomeIcons.whiteboardSemiboldStar,
        AwesomeIconFonts.whiteboardSemibold600,
      ),
    ];

    for (final representative in representatives) {
      expect(representative.$1.fontFamily, representative.$2);
      expect(representative.$1.fontPackage, awesomeIconsPackage);
    }
  });

  test('legacy unqualified constants are not generated', () {
    final catalog = File(
      'lib/src/generated_awesome_icons.dart',
    ).readAsStringSync();

    expect(catalog, isNot(contains('static const IconData music =')));
    expect(catalog, isNot(contains('static const IconData github =')));
  });

  test('package sources do not construct Flutter IconData', () {
    final catalog = File(
      'lib/src/generated_awesome_icons.dart',
    ).readAsStringSync();
    final library = File('lib/awesome_icons.dart').readAsStringSync();
    final flutterIconData = RegExp(r'(?<![A-Za-z])IconData\(');

    expect(catalog, isNot(contains('@staticIconProvider')));
    expect(library, isNot(contains('@staticIconProvider')));
    expect(flutterIconData.hasMatch(catalog), isFalse);
    expect(flutterIconData.hasMatch(library), isFalse);
  });

  test('custom icon data remains package-qualified', () {
    const icon = AwesomeIconData(
      0xf005,
      fontFamily: AwesomeIconFonts.jellyRegular400,
    );

    expect(icon.codePoint, 0xf005);
    expect(icon.fontFamily, AwesomeIconFonts.jellyRegular400);
    expect(icon.fontPackage, awesomeIconsPackage);
    expect(icon.secondaryCodePoint, isNull);
  });

  test('layered icon data derives a secondary glyph', () {
    const icon = AwesomeIconData(
      0xf005,
      fontFamily: AwesomeIconFonts.jellyDuoRegular400,
    );

    expect(icon.codePoint, 0xf005);
    expect(icon.secondaryCodePoint, 0x10f005);
    expect(icon.fontFamily, AwesomeIconFonts.jellyDuoRegular400);
    expect(icon.fontPackage, awesomeIconsPackage);
  });

  testWidgets('AwesomeIcon renders a normal face as one glyph', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: AwesomeIcon(AwesomeIcons.jellyRegularStar),
      ),
    );

    expect(find.byType(Stack), findsNothing);
    expect(find.byType(Icon), findsNothing);
    expect(find.byType(RichText), findsOneWidget);
    final richText = tester.widget<RichText>(find.byType(RichText));
    final span = richText.text as TextSpan;
    expect(
      span.text,
      String.fromCharCode(AwesomeIcons.jellyRegularStar.codePoint),
    );
    expect(
      span.style!.fontFamily,
      'packages/$awesomeIconsPackage/${AwesomeIconFonts.jellyRegular400}',
    );
  });

  testWidgets('AwesomeIcon renders Duotone primary and secondary layers', (
    tester,
  ) async {
    const primary = Color(0xff7c3aed);
    const secondary = Color(0xffc4b5fd);
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: AwesomeIcon(
          AwesomeIcons.duotoneRegularStar,
          color: primary,
          secondaryColor: secondary,
        ),
      ),
    );

    final spans = tester
        .widgetList<RichText>(find.byType(RichText))
        .map((richText) => richText.text as TextSpan)
        .toList();
    expect(find.byType(Stack), findsOneWidget);
    expect(find.byType(Icon), findsNothing);
    expect(spans, hasLength(2));
    expect(spans.first.text, String.fromCharCode(0x10f005));
    expect(spans.first.style!.color, secondary);
    expect(spans.last.text, String.fromCharCode(0xf005));
    expect(spans.last.style!.color, primary);
  });

  testWidgets('AwesomeIcon renders Duo families as layered icons', (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: AwesomeIcon(AwesomeIcons.jellyDuoRegularStar),
      ),
    );

    final spans = tester
        .widgetList<RichText>(find.byType(RichText))
        .map((richText) => richText.text as TextSpan)
        .toList();
    expect(
      AwesomeIconFonts.isLayered(AwesomeIconFonts.jellyDuoRegular400),
      isTrue,
    );
    expect(spans, hasLength(2));
    expect(
      spans.first.style!.fontFamily,
      'packages/$awesomeIconsPackage/${AwesomeIconFonts.jellyDuoRegular400}',
    );
    expect(spans.first.text, String.fromCharCode(0x10f005));
  });
}
