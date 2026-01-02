import "package:flutter/material.dart";

class AppSizes {
  double height(BuildContext context) {
    return MediaQuery.sizeOf(context).height;
  }

  double width(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  static const double _baseUnit = 4.0;
  static const double _unit1_5 = 1.5;
  static const double _unit2 = 2.0;
  static const double _unit2_5 = 2.5;
  static const double _unit3 = 3.0;
  static const double _unit3_25 = 3.25;
  static const double _unit3_5 = 3.5;
  static const double _unit3_75 = 3.75;
  static const double _unit4_25 = 4.25;
  static const double _unit4_5 = 4.5;
  static const double _unit5 = 5.0;
  static const double _unit6 = 6.0;
  static const double _unit7 = 7.0;
  static const double _unit7_5 = 7.5;
  static const double _unit8 = 8.0;
  static const double _unit8_5 = 8.5;
  static const double _unit9 = 9.0;
  static const double _unit10 = 10.0;
  static const double _unit10_5 = 10.5;
  static const double _unit12 = 12.0;
  static const double _unit12_5 = 12.5;
  static const double _unit18 = 18.0;

  /// Font Sizes
  double fontSize8 = _baseUnit * _unit2;
  double fontSize10 = _baseUnit * _unit2_5;
  double fontSize12 = _baseUnit * _unit3;
  double fontSize13 = _baseUnit * _unit3_25;
  double fontSize14 = _baseUnit * _unit3_5;
  double fontSize15 = _baseUnit * _unit3_75;
  double fontSize16 = _baseUnit * _baseUnit;
  double fontSize17 = _baseUnit * _unit4_25;
  double fontSize18 = _baseUnit * _unit4_5;
  double fontSize20 = _baseUnit * _unit5;
  double fontSize24 = _baseUnit * _unit6;
  double fontSize28 = _baseUnit * _unit7;
  double fontSize32 = _baseUnit * _unit8;
  double fontSize34 = _baseUnit * _unit8_5;
  double fontSize36 = _baseUnit * _unit9;
  double fontSize40 = _baseUnit * _unit10;
  double fontSize42 = _baseUnit * _unit10_5;
  double fontSize48 = _baseUnit * _unit12;

  /// Icon Sizes
  double iconSize10 = _baseUnit * _unit2_5;
  double iconSize12 = _baseUnit * _unit3;
  double iconSize14 = _baseUnit * _unit3_5;
  double iconSize16 = _baseUnit * _baseUnit;
  double iconSize20 = _baseUnit * _unit5;
  double iconSize24 = _baseUnit * _unit6;
  double iconSize28 = _baseUnit * _unit7;
  double iconSize32 = _baseUnit * _unit8;
  double iconSize72 = _baseUnit * _unit18;

  /// Border Radius
  double radius2 = _baseUnit / _unit2;
  double radius4 = _baseUnit;
  double radius6 = _baseUnit * _unit1_5;
  double radius8 = _baseUnit * _unit2;
  double radius10 = _baseUnit * _unit2_5;
  double radius12 = _baseUnit * _unit3;
  double radius13 = _baseUnit * _unit3_25;
  double radius14 = _baseUnit * _unit3_5;
  double radius15 = _baseUnit * _unit3_75;
  double radius16 = _baseUnit * _baseUnit;
  double radius18 = _baseUnit * _unit4_5;
  double radius20 = _baseUnit * _unit5;
  double radius24 = _baseUnit * _unit6;
  double radius30 = _baseUnit * _unit7_5;
  double radius32 = _baseUnit * _unit8;
  double radius40 = _baseUnit * _unit10;
  double radius50 = _baseUnit * _unit12_5;

  /// Spacing
  double spacing6 = _baseUnit * _unit1_5;
  double spacing8 = _baseUnit * _unit2;
  double spacing10 = _baseUnit * _unit2_5;
  double spacing12 = _baseUnit * _unit3;
  double spacing14 = _baseUnit * _unit3_5;
  double spacing16 = _baseUnit * _baseUnit;
  double spacing20 = _baseUnit * _unit5;
  double spacing34 = _baseUnit * _unit8_5;

  /// Responsive helper methods
  double responsiveWidth(BuildContext context, double percentage) {
    return width(context) * (percentage / 100);
  }

  double responsiveHeight(BuildContext context, double percentage) {
    return height(context) * (percentage / 100);
  }
}
