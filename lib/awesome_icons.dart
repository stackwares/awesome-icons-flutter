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
  static bool isLayered(String fontFamily) =>
      _layeredFamilies.contains(fontFamily);
}

/// A glyph in a font bundled with `awesome_icons`.
///
/// This type does not wrap Flutter [IconData], so these fonts stay out of
/// Flutter's icon tree-shaker. Paint it with [AwesomeIcon].
///
/// Duo and Duotone families expose a secondary glyph at
/// `codePoint + 0x100000`.
final class AwesomeIconData {
  /// Creates a glyph for a bundled font.
  const AwesomeIconData(
    this.codePoint, {
    required this.fontFamily,
    this.fontPackage = awesomeIconsPackage,
    this.matchTextDirection = false,
  });

  /// The primary glyph's Unicode code point.
  final int codePoint;

  /// The font family that contains this glyph.
  final String fontFamily;

  /// The package that owns [fontFamily].
  final String fontPackage;

  /// Whether this icon should flip in right-to-left layouts.
  final bool matchTextDirection;

  /// The secondary glyph code point for Duo and Duotone faces.
  int? get secondaryCodePoint =>
      AwesomeIconFonts.isLayered(fontFamily) ? codePoint + 0x100000 : null;
}

/// Renders a bundled Duo or Duotone icon with its primary and secondary layers.
///
/// Icons from any other font family are rendered as a single glyph.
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
    assert(textDirection != null || debugCheckHasDirectionality(context));
    final resolvedDirection = textDirection ?? Directionality.of(context);
    final iconTheme = IconTheme.of(context);
    final applyScaling =
        applyTextScaling ?? iconTheme.applyTextScaling ?? false;
    final tentativeSize = size ?? iconTheme.size ?? kDefaultFontSize;
    final iconSize = applyScaling
        ? MediaQuery.textScalerOf(context).scale(tentativeSize)
        : tentativeSize;

    final icon = this.icon;
    if (icon == null) {
      return Semantics(
        label: semanticLabel,
        child: SizedBox(width: iconSize, height: iconSize),
      );
    }

    final secondaryCodePoint = icon.secondaryCodePoint;
    if (secondaryCodePoint == null) {
      return _glyph(
        icon: icon,
        codePoint: icon.codePoint,
        iconSize: iconSize,
        color: color,
        iconTheme: iconTheme,
        textDirection: resolvedDirection,
        semanticLabel: semanticLabel,
      );
    }

    final baseColor = color ?? iconTheme.color;
    final secondaryLayerColor =
        secondaryColor ?? baseColor?.withValues(alpha: baseColor.a * 0.4);

    return Stack(
      alignment: Alignment.center,
      children: [
        ExcludeSemantics(
          child: _glyph(
            icon: icon,
            codePoint: secondaryCodePoint,
            iconSize: iconSize,
            color: secondaryLayerColor,
            iconTheme: iconTheme,
            textDirection: resolvedDirection,
          ),
        ),
        _glyph(
          icon: icon,
          codePoint: icon.codePoint,
          iconSize: iconSize,
          color: color,
          iconTheme: iconTheme,
          textDirection: resolvedDirection,
          semanticLabel: semanticLabel,
        ),
      ],
    );
  }

  Widget _glyph({
    required AwesomeIconData icon,
    required int codePoint,
    required double iconSize,
    required Color? color,
    required IconThemeData iconTheme,
    required TextDirection textDirection,
    String? semanticLabel,
  }) {
    final iconOpacity = iconTheme.opacity ?? 1.0;
    var iconColor = color ?? iconTheme.color;
    if (iconColor != null && iconOpacity != 1.0) {
      iconColor = iconColor.withValues(alpha: iconColor.a * iconOpacity);
    }

    Widget iconWidget = RichText(
      overflow: TextOverflow.visible,
      textDirection: textDirection,
      text: TextSpan(
        text: String.fromCharCode(codePoint),
        style: TextStyle(
          inherit: false,
          color: iconColor,
          fontSize: iconSize,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          height: 1.0,
          leadingDistribution: TextLeadingDistribution.even,
        ),
      ),
    );

    if (icon.matchTextDirection && textDirection == TextDirection.rtl) {
      iconWidget = Transform(
        transform: Matrix4.identity()..scaleByDouble(-1.0, 1.0, 1.0, 1),
        alignment: Alignment.center,
        transformHitTests: false,
        child: iconWidget,
      );
    }

    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(
        child: SizedBox(
          width: iconSize,
          height: iconSize,
          child: Center(child: iconWidget),
        ),
      ),
    );
  }
}
