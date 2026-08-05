// This helper deliberately creates IconData from caller-provided values.
// ignore_for_file: non_const_argument_for_const_parameter

import 'package:flutter/widgets.dart';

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
}

/// Icon constants used by VibeTree and backed by this package's bundled fonts.
///
/// The names mirror Font Awesome's Dart API to make migration from
/// `font_awesome_flutter` straightforward.
abstract final class AwesomeIcons {
  static const IconData arrowLeft = IconData(
    0xf060,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData arrowUpRightFromSquare = IconData(
    0xf08e,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData arrowsRotate = IconData(
    0xf021,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData bolt = IconData(
    0xf0e7,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData book = IconData(
    0xf02d,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData briefcase = IconData(
    0xf0b1,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData calendarWeek = IconData(
    0xf784,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData chartColumn = IconData(
    0xe0e3,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData chartPie = IconData(
    0xf200,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData chevronDown = IconData(
    0xf078,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData chevronLeft = IconData(
    0xf053,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData chevronRight = IconData(
    0xf054,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData chevronUp = IconData(
    0xf077,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData circleInfo = IconData(
    0xf05a,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData circlePlay = IconData(
    0xf144,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData circlePlus = IconData(
    0xf055,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData cloudArrowUp = IconData(
    0xf0ee,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData code = IconData(
    0xf121,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData codeBranch = IconData(
    0xf126,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData coins = IconData(
    0xf51e,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData desktop = IconData(
    0xf390,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData ellipsisVertical = IconData(
    0xf142,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData fileCode = IconData(
    0xf1c9,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData fillDrip = IconData(
    0xf576,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData folderPlus = IconData(
    0xf65e,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData github = IconData(
    0xf09b,
    fontFamily: AwesomeIconFonts.brands400,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData globe = IconData(
    0xf0ac,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData google = IconData(
    0xf1a0,
    fontFamily: AwesomeIconFonts.brands400,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData headphones = IconData(
    0xf025,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData instagram = IconData(
    0xf16d,
    fontFamily: AwesomeIconFonts.brands400,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData laptop = IconData(
    0xf109,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData link = IconData(
    0xf0c1,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData linkedin = IconData(
    0xf08c,
    fontFamily: AwesomeIconFonts.brands400,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData magnifyingGlass = IconData(
    0xf002,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData microphone = IconData(
    0xf130,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData mugHot = IconData(
    0xf7b6,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData music = IconData(
    0xf001,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData palette = IconData(
    0xf53f,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData paperPlane = IconData(
    0xf1d8,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData paperclip = IconData(
    0xf0c6,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData rightFromBracket = IconData(
    0xf2f5,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData shareNodes = IconData(
    0xf1e0,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData shield = IconData(
    0xf132,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData sliders = IconData(
    0xf1de,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidCalendarDays = IconData(
    0xf073,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidCamera = IconData(
    0xf030,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidCircleCheck = IconData(
    0xf058,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidCircleXmark = IconData(
    0xf057,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidClock = IconData(
    0xf017,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidCloud = IconData(
    0xf0c2,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidComment = IconData(
    0xf075,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidCopy = IconData(
    0xf0c5,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidEnvelope = IconData(
    0xf0e0,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidEye = IconData(
    0xf06e,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidFile = IconData(
    0xf15b,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidFileExcel = IconData(
    0xf1c3,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidFileLines = IconData(
    0xf15c,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidFilePdf = IconData(
    0xf1c1,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidFilePowerpoint = IconData(
    0xf1c4,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidHeart = IconData(
    0xf004,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidHouse = IconData(
    0xf015,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidIdCard = IconData(
    0xf2c2,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidImages = IconData(
    0xf302,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidMoon = IconData(
    0xf186,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidNoteSticky = IconData(
    0xf249,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidPenToSquare = IconData(
    0xf044,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidRectangleXmark = IconData(
    0xf410,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidSun = IconData(
    0xf185,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidThumbsDown = IconData(
    0xf165,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidThumbsUp = IconData(
    0xf164,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData solidTrashCan = IconData(
    0xf2ed,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData squarePen = IconData(
    0xf14b,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData store = IconData(
    0xf54e,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData tableCells = IconData(
    0xf00a,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData thumbsDown = IconData(
    0xf165,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData thumbsUp = IconData(
    0xf164,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData tiktok = IconData(
    0xe07b,
    fontFamily: AwesomeIconFonts.brands400,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData triangleExclamation = IconData(
    0xf071,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData trophy = IconData(
    0xf091,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData userGroup = IconData(
    0xf500,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData video = IconData(
    0xf03d,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData volumeXmark = IconData(
    0xf6a9,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData waveSquare = IconData(
    0xf83e,
    fontFamily: AwesomeIconFonts.duotone900,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData xTwitter = IconData(
    0xe61b,
    fontFamily: AwesomeIconFonts.brands400,
    fontPackage: awesomeIconsPackage,
  );
  static const IconData youtube = IconData(
    0xf167,
    fontFamily: AwesomeIconFonts.brands400,
    fontPackage: awesomeIconsPackage,
  );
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

/// Renders a bundled Duotone icon with its primary and secondary layers.
///
/// Icons from any other font family are rendered exactly like Flutter's
/// standard [Icon] widget, which lets the same widget safely render brands.
class AwesomeIcon extends StatelessWidget {
  /// Creates an icon, rendering both layers when [icon] uses the Duotone face.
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
    if (icon == null || icon.fontFamily != AwesomeIconFonts.duotone900) {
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
      fontFamily: AwesomeIconFonts.duotone900,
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
