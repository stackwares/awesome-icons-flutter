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

  test('custom icon data remains package-qualified', () {
    const icon = AwesomeIconData(
      IconData(
        0xf005,
        fontFamily: AwesomeIconFonts.jellyRegular400,
        fontPackage: awesomeIconsPackage,
      ),
    );

    expect(icon.codePoint, 0xf005);
    expect(icon.fontFamily, AwesomeIconFonts.jellyRegular400);
    expect(icon.fontPackage, awesomeIconsPackage);
    expect(icon.secondary, isNull);
  });

  test('AwesomeIconData.create helper creates valid IconData', () {
    final icon = AwesomeIconData.create(
      0xf005,
      fontFamily: AwesomeIconFonts.jellyRegular400,
    );

    expect(icon.codePoint, 0xf005);
    expect(icon.fontFamily, AwesomeIconFonts.jellyRegular400);
    expect(icon.fontPackage, awesomeIconsPackage);
    expect(icon.secondary, isNull);
  });

  test('layered icon data carries a secondary glyph', () {
    const icon = AwesomeIconData(
      IconData(
        0xf005,
        fontFamily: AwesomeIconFonts.jellyDuoRegular400,
        fontPackage: awesomeIconsPackage,
      ),
      secondary: IconData(
        0x10f005,
        fontFamily: AwesomeIconFonts.jellyDuoRegular400,
        fontPackage: awesomeIconsPackage,
      ),
    );

    expect(icon.codePoint, 0xf005);
    expect(icon.secondary!.codePoint, 0x10f005);
    expect(icon.secondary!.fontFamily, AwesomeIconFonts.jellyDuoRegular400);
    expect(icon.secondary!.fontPackage, awesomeIconsPackage);
  });

  testWidgets('standard Flutter Icon widget accepts AwesomeIconData.primary', (
    tester,
  ) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Icon(AwesomeIcons.jellyRegularStar.primary),
      ),
    );

    expect(find.byType(Icon), findsOneWidget);
    final iconWidget = tester.widget<Icon>(find.byType(Icon));
    expect(iconWidget.icon, equals(AwesomeIcons.jellyRegularStar.primary));
  });

  testWidgets('AwesomeIcon renders a normal face as one icon', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: AwesomeIcon(AwesomeIcons.jellyRegularStar),
      ),
    );

    expect(find.byType(Stack), findsNothing);
    expect(find.byType(Icon), findsOneWidget);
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

    final icons = tester.widgetList<Icon>(find.byType(Icon)).toList();
    expect(find.byType(Stack), findsOneWidget);
    expect(icons, hasLength(2));
    expect(icons.first.icon!.codePoint, 0x10f005);
    expect(icons.first.color, secondary);
    expect(icons.last.icon, AwesomeIcons.duotoneRegularStar.primary);
    expect(icons.last.color, primary);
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

    final icons = tester.widgetList<Icon>(find.byType(Icon)).toList();
    expect(
      AwesomeIconFonts.isLayered(AwesomeIconFonts.jellyDuoRegular400),
      isTrue,
    );
    expect(icons, hasLength(2));
    expect(icons.first.icon!.fontFamily, AwesomeIconFonts.jellyDuoRegular400);
    expect(icons.first.icon!.codePoint, 0x10f005);
  });
}
