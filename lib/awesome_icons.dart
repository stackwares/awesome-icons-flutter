// This helper deliberately creates IconData from caller-provided values.
// ignore_for_file: non_const_argument_for_const_parameter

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

/// Creates [IconData] values backed by fonts bundled with `awesome_icons`.
///
/// The [codePoint] must be obtained from the metadata for the chosen font.
abstract final class AwesomeIconData {
  /// Creates an icon in [fontFamily] from a Unicode [codePoint].
  static IconData create(int codePoint, {required String fontFamily}) {
    return IconData(
      codePoint,
      fontFamily: fontFamily,
      fontPackage: awesomeIconsPackage,
    );
  }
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
  final IconData? icon;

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
    if (icon == null || !AwesomeIconFonts.isLayered(icon.fontFamily)) {
      return Icon(
        icon,
        size: size,
        color: color,
        semanticLabel: semanticLabel,
        textDirection: textDirection,
        applyTextScaling: applyTextScaling,
      );
    }

    final baseColor = color ?? IconTheme.of(context).color;
    final secondary =
        secondaryColor ?? baseColor?.withValues(alpha: baseColor.a * 0.4);
    final secondaryIcon = IconData(
      icon.codePoint + 0x100000,
      fontFamily: icon.fontFamily,
      fontPackage: awesomeIconsPackage,
    );

    return Stack(
      alignment: Alignment.center,
      children: [
        ExcludeSemantics(
          child: Icon(
            secondaryIcon,
            size: size,
            color: secondary,
            textDirection: textDirection,
            applyTextScaling: applyTextScaling,
          ),
        ),
        Icon(
          icon,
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
