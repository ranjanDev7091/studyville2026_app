import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

abstract class RSColor {
  static MaterialColor materialPrimaryColor = const MaterialColor(
    0xff066199, //0xff3051A0,
    const <int, Color>{
      50: Color(0xfff8d998),
      100: Color(0xfff8d283),
      200: Color(0xfff3c972),
      300: Color(0xffefc160),
      400: Color(0xffefb741),
      500: Color(0xffe6a827),
      600: Color(0xffD69A1E),
      700: Color(0xffbd8717),
      800: Color(0xffa37412),
      900: Color(0xff7c580c),
    },
  );

  MaterialColor get randomColor =>
      Colors.primaries[Random().nextInt(Colors.primaries.length)];

  static Color transparent = Color(0x00000000);
  static Color cboPrimaryDark = Color(0xff00386a);
  static Color cboPrimaryLight = Color(0xffe6a827);
  static Color cboPrimary = Color(0xffD69A1E);
  static Color primary = Color(0xffD69A1E);
  static Color primarySoft = Color(0xffa37412);
  static Color primaryExtraSoft = Color(0xFFEFF3FC);
  static Color secondarySoft = Color(0xFF9D9D9D);
  static Color secondaryExtraSoft = Color(0xFFE9E9E9);
  static Color light = Color(0xFFD3F0F8);
  static Color dark = Color(0xFF0E5367);
  static Color error = Color(0xFFD00E0E);
  static Color success = Color(0xFF16AE26);
  static Color warning = Color(0xFFEB8600);
  static Color white = Color(0xFFFFFFFF);
  static const Color fontColor = Color(0xFF003D67);
  static const Color cbtGrey = Color(0xFFABA8A8);
  static const Color cbtPrimarColor = Color(0xffe6a827);
  static Color medieum = Color(0xFF2F93AF);
  static const Color cbtBlack = Color(0xff000000);
  static const Color cbtblue = Color(0xff6C63FF);

  static Color get borderSideColor => Colors.black26;

  static Color get borderSideFocusedColor => primary;

  static Color get primaryColor => materialPrimaryColor;

  static Color? colorFromHex(String? hex) {
    if (hex?.isNotEmpty ?? false) {
      return Color(int.parse(hex!.substring(1, 7), radix: 16) + 0xFF000000);
    }
    return null;
  }

  static LinearGradient primaryGradient = const LinearGradient(
    colors: [Color(0xff2B83FF), Color(0xff0C418C)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static LinearGradient primaryGradient1 = const LinearGradient(
    colors: [Color(0xff00ffe2), Color(0xffffffff)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static LinearGradient secondaryGradient = const LinearGradient(
    colors: [Color(0xffffffff), Color(0xffffffff)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static LinearGradient secondaryGradientLR = const LinearGradient(
    colors: [Color(0xff121045), Color(0xff0B336C)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static LinearGradient accentGradient = const LinearGradient(
    colors: [Color(0xff00EBF5), Color(0xff00F3AE)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
