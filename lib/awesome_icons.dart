import 'package:flutter/widgets.dart';

part 'src/generated_awesome_icons.dart';

/// The package name used when resolving bundled icon fonts.
const String awesomeIconsPackage = 'awesome_icons';

/// Font families bundled by the `awesome_icons` package.
///
/// Use one of these values with [AwesomeIconData] to create an icon from a
/// Unicode codepoint supplied by the matching Font Awesome metadata.
abstract final class AwesomeIconFonts {
  static const brands400 = 'Awesome Icons Brands 400';
  static const chiselRegular400 = 'Awesome Icons Chisel Regular 400';
  static const duotone900 = 'Awesome Icons Duotone 900';
  static const duotoneLight300 = 'Awesome Icons Duotone Light 300';
  static const duotoneRegular400 = 'Awesome Icons Duotone Regular 400';
  static const duotoneThin100 = 'Awesome Icons Duotone Thin 100';
  static const etchSolid900 = 'Awesome Icons Etch Solid 900';
  static const graphiteThin100 = 'Awesome Icons Graphite Thin 100';
  static const jellyDuoRegular400 = 'Awesome Icons Jelly Duo Regular 400';
  static const jellyFillRegular400 = 'Awesome Icons Jelly Fill Regular 400';
  static const jellyRegular400 = 'Awesome Icons Jelly Regular 400';
  static const light300 = 'Awesome Icons Light 300';
  static const mosaicSolid900 = 'Awesome Icons Mosaic Solid 900';
  static const notdogDuoSolid900 = 'Awesome Icons Notdog Duo Solid 900';
  static const notdogSolid900 = 'Awesome Icons Notdog Solid 900';
  static const pixelRegular400 = 'Awesome Icons Pixel Regular 400';
  static const regular400 = 'Awesome Icons Regular 400';
  static const sharpDuotoneLight300 = 'Awesome Icons Sharp Duotone Light 300';
  static const sharpDuotoneRegular400 =
      'Awesome Icons Sharp Duotone Regular 400';
  static const sharpDuotoneSolid900 = 'Awesome Icons Sharp Duotone Solid 900';
  static const sharpDuotoneThin100 = 'Awesome Icons Sharp Duotone Thin 100';
  static const sharpLight300 = 'Awesome Icons Sharp Light 300';
  static const sharpRegular400 = 'Awesome Icons Sharp Regular 400';
  static const sharpSolid900 = 'Awesome Icons Sharp Solid 900';
  static const sharpThin100 = 'Awesome Icons Sharp Thin 100';
  static const slabDuoRegular400 = 'Awesome Icons Slab Duo Regular 400';
  static const slabPressDuoRegular400 =
      'Awesome Icons Slab Press Duo Regular 400';
  static const slabPressRegular400 = 'Awesome Icons Slab Press Regular 400';
  static const slabRegular400 = 'Awesome Icons Slab Regular 400';
  static const solid900 = 'Awesome Icons Solid 900';
  static const thin100 = 'Awesome Icons Thin 100';
  static const thumbprintLight300 = 'Awesome Icons Thumbprint Light 300';
  static const utilityDuoSemibold600 = 'Awesome Icons Utility Duo Semibold 600';
  static const utilityFillSemibold600 =
      'Awesome Icons Utility Fill Semibold 600';
  static const utilitySemibold600 = 'Awesome Icons Utility Semibold 600';
  static const vellumSolid900 = 'Awesome Icons Vellum Solid 900';
  static const whiteboardSemibold600 = 'Awesome Icons Whiteboard Semibold 600';

  static const Set<String> _layeredFamilies = <String>{
    duotone900,
    duotoneLight300,
    duotoneRegular400,
    duotoneThin100,
    jellyDuoRegular400,
    notdogDuoSolid900,
    sharpDuotoneLight300,
    sharpDuotoneRegular400,
    sharpDuotoneSolid900,
    sharpDuotoneThin100,
    slabDuoRegular400,
    slabPressDuoRegular400,
    utilityDuoSemibold600,
  };

  /// Whether [fontFamily] has a primary and secondary icon layer.
  static bool isLayered(String? fontFamily) =>
      _layeredFamilies.contains(fontFamily);
}

/// Describes an icon backed by a font bundled with `awesome_icons`.
///
/// Layered [AwesomeIconFonts] families carry both a primary glyph and a
/// secondary glyph. Single-style families carry only [primary].
final class AwesomeIconData {
  /// Creates icon data for a bundled font.
  ///
  /// [secondary] is optional and represents the secondary glyph for Duo and
  /// Duotone layered families.
  const AwesomeIconData(this.primary, {this.secondary});

  /// Creates an icon data instance with an explicit [codePoint] and [fontFamily].
  ///
  /// Note: Dynamically created [IconData] cannot be tracked by Flutter's
  /// compile-time icon tree-shaker. Prefer using static constant members
  /// from [AwesomeIcons] when possible.
  factory AwesomeIconData.create(
    int codePoint, {
    required String fontFamily,
    String fontPackage = awesomeIconsPackage,
    bool matchTextDirection = false,
    IconData? secondary,
  }) {
    return AwesomeIconData(
      IconData(
        // ignore: non_const_argument_for_const_parameter
        codePoint,
        // ignore: non_const_argument_for_const_parameter
        fontFamily: fontFamily,
        // ignore: non_const_argument_for_const_parameter
        fontPackage: fontPackage,
        matchTextDirection: matchTextDirection,
      ),
      secondary: secondary,
    );
  }

  /// The primary glyph.
  final IconData primary;

  /// The secondary glyph for Duo and Duotone faces.
  final IconData? secondary;

  /// The primary glyph's Unicode code point.
  int get codePoint => primary.codePoint;

  /// The primary glyph's font family.
  String? get fontFamily => primary.fontFamily;

  /// The package that owns the primary glyph's font.
  String? get fontPackage => primary.fontPackage;

  /// Whether this icon should match text direction.
  bool get matchTextDirection => primary.matchTextDirection;
}

/// Renders a bundled Duo or Duotone icon with its primary and secondary layers.
///
/// Icons from any other font family are rendered exactly like Flutter's
/// standard [Icon] widget, which lets the same widget safely render brands.
class AwesomeIcon extends StatelessWidget {
  /// Creates an icon, rendering both layers for a bundled layered face.
  const AwesomeIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
    this.textDirection,
    this.applyTextScaling,
  });

  /// The icon to display.
  final AwesomeIconData? icon;

  /// The icon's size.
  final double? size;

  /// The primary icon color.
  final Color? color;

  /// The secondary Duotone-layer color.
  final Color? secondaryColor;

  /// The semantic description announced for the icon.
  final String? semanticLabel;

  /// The icon text direction.
  final TextDirection? textDirection;

  /// Whether this icon follows the ambient text scaler.
  final bool? applyTextScaling;

  @override
  Widget build(BuildContext context) {
    final icon = this.icon;
    if (icon == null) {
      return Icon(
        null,
        size: size,
        color: color,
        semanticLabel: semanticLabel,
        textDirection: textDirection,
        applyTextScaling: applyTextScaling,
      );
    }

    if (!AwesomeIconFonts.isLayered(icon.fontFamily)) {
      return Icon(
        icon.primary,
        size: size,
        color: color,
        semanticLabel: semanticLabel,
        textDirection: textDirection,
        applyTextScaling: applyTextScaling,
      );
    }

    final secondary = icon.secondary ?? icon.primary;
    final baseColor = color ?? IconTheme.of(context).color;
    final secondaryLayerColor =
        secondaryColor ?? baseColor?.withValues(alpha: baseColor.a * 0.4);

    return Stack(
      alignment: Alignment.center,
      children: [
        ExcludeSemantics(
          child: Icon(
            secondary,
            size: size,
            color: secondaryLayerColor,
            textDirection: textDirection,
            applyTextScaling: applyTextScaling,
          ),
        ),
        Icon(
          icon.primary,
          size: size,
          color: color,
          semanticLabel: semanticLabel,
          textDirection: textDirection,
          applyTextScaling: applyTextScaling,
        ),
      ],
    );
  }
}
