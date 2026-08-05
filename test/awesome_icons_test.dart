import 'package:awesome_icons/awesome_icons.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('catalog families are stable and package-qualified', () {
    final icon = AwesomeIconData.create(
      0xf2b9,
      fontFamily: AwesomeIconFonts.solid900,
    );

    expect(AwesomeIconFonts.brands400, 'Awesome Icons Brands 400');
    expect(icon.fontFamily, AwesomeIconFonts.solid900);
    expect(icon.fontPackage, awesomeIconsPackage);
    expect(icon.codePoint, 0xf2b9);
  });

  test('compatibility catalog resolves Duotone and brand font faces', () {
    expect(AwesomeIcons.github.fontFamily, AwesomeIconFonts.brands400);
    expect(AwesomeIcons.solidHeart.fontFamily, AwesomeIconFonts.duotone900);
    expect(AwesomeIcons.paperPlane.fontFamily, AwesomeIconFonts.duotone900);
    expect(AwesomeIcons.xTwitter.fontPackage, awesomeIconsPackage);
  });
}
