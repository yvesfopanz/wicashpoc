import 'package:flutter/material.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class AppPadding with AppContextMixin {
  AppPadding._();

  static final AppPadding _instance = AppPadding._();

  factory AppPadding() => _instance;

  static AppPadding get instance => _instance;

  /// All padding values
  EdgeInsetsGeometry get all2 => EdgeInsets.all(c.sizes.radius2);

  EdgeInsetsGeometry get all4 => EdgeInsets.all(c.sizes.radius4);

  EdgeInsetsGeometry get all8 => EdgeInsets.all(c.sizes.radius8);

  EdgeInsetsGeometry get all12 => EdgeInsets.all(c.sizes.radius12);

  EdgeInsetsGeometry get all14 => EdgeInsets.all(c.sizes.radius14);

  EdgeInsetsGeometry get all10 => EdgeInsets.all(c.sizes.radius10);

  EdgeInsetsGeometry get all15 => EdgeInsets.all(c.sizes.radius15);

  EdgeInsetsGeometry get all16 => EdgeInsets.all(c.sizes.radius16);

  EdgeInsetsGeometry get all18 => EdgeInsets.all(c.sizes.radius18);

  EdgeInsetsGeometry get all20 => EdgeInsets.all(c.sizes.radius20);

  /// Horizontal padding
  EdgeInsetsGeometry get horizontal4 => EdgeInsets.symmetric(horizontal: c.sizes.radius4);

  EdgeInsetsGeometry get horizontal8 => EdgeInsets.symmetric(horizontal: c.sizes.radius8);

  EdgeInsetsGeometry get horizontal12 => EdgeInsets.symmetric(horizontal: c.sizes.radius12);

  EdgeInsetsGeometry get horizontal14 => EdgeInsets.symmetric(horizontal: c.sizes.radius14);

  EdgeInsetsGeometry get horizontal16 => EdgeInsets.symmetric(horizontal: c.sizes.radius16);

  EdgeInsetsGeometry get horizontal20 => EdgeInsets.symmetric(horizontal: c.sizes.radius20);

  EdgeInsetsGeometry get horizontal24 => EdgeInsets.symmetric(horizontal: c.sizes.radius24);

  /// Vertical padding
  EdgeInsetsGeometry get vertical2 => EdgeInsets.symmetric(vertical: c.sizes.radius2);

  EdgeInsetsGeometry get vertical4 => EdgeInsets.symmetric(vertical: c.sizes.radius4);

  EdgeInsetsGeometry get vertical8 => EdgeInsets.symmetric(vertical: c.sizes.radius8);

  EdgeInsetsGeometry get vertical12 => EdgeInsets.symmetric(vertical: c.sizes.radius12);

  EdgeInsetsGeometry get vertical16 => EdgeInsets.symmetric(vertical: c.sizes.radius16);

  EdgeInsetsGeometry get vertical20 => EdgeInsets.symmetric(vertical: c.sizes.radius20);

  EdgeInsetsGeometry get vertical24 => EdgeInsets.symmetric(vertical: c.sizes.radius24);

  /// Top padding
  EdgeInsetsGeometry get top4 => EdgeInsets.only(top: c.sizes.radius4);

  EdgeInsetsGeometry get top8 => EdgeInsets.only(top: c.sizes.radius8);

  EdgeInsetsGeometry get top12 => EdgeInsets.only(top: c.sizes.radius12);

  EdgeInsetsGeometry get top16 => EdgeInsets.only(top: c.sizes.radius16);

  EdgeInsetsGeometry get top20 => EdgeInsets.only(top: c.sizes.radius20);

  /// Bottom padding
  EdgeInsetsGeometry get bottom4 => EdgeInsets.only(bottom: c.sizes.radius4);

  EdgeInsetsGeometry get bottom8 => EdgeInsets.only(bottom: c.sizes.radius8);

  EdgeInsetsGeometry get bottom10 => EdgeInsets.only(bottom: c.sizes.radius10);

  EdgeInsetsGeometry get bottom12 => EdgeInsets.only(bottom: c.sizes.radius12);

  EdgeInsetsGeometry get bottom16 => EdgeInsets.only(bottom: c.sizes.radius16);

  EdgeInsetsGeometry get bottom20 => EdgeInsets.only(bottom: c.sizes.radius20);

  /// Left padding
  EdgeInsetsGeometry get left4 => EdgeInsets.only(left: c.sizes.radius4);

  EdgeInsetsGeometry get left8 => EdgeInsets.only(left: c.sizes.radius8);

  EdgeInsetsGeometry get left12 => EdgeInsets.only(left: c.sizes.radius12);

  EdgeInsetsGeometry get left16 => EdgeInsets.only(left: c.sizes.radius16);

  EdgeInsetsGeometry get left20 => EdgeInsets.only(left: c.sizes.radius20);

  /// Right padding
  EdgeInsetsGeometry get right4 => EdgeInsets.only(right: c.sizes.radius4);

  EdgeInsetsGeometry get right8 => EdgeInsets.only(right: c.sizes.radius8);

  EdgeInsetsGeometry get right10 => EdgeInsets.only(right: c.sizes.radius10);

  EdgeInsetsGeometry get right12 => EdgeInsets.only(right: c.sizes.radius12);

  EdgeInsetsGeometry get right16 => EdgeInsets.only(right: c.sizes.radius16);

  EdgeInsetsGeometry get right20 => EdgeInsets.only(right: c.sizes.radius20);

  /// symmetric paddings
  EdgeInsetsGeometry get h6V4 => EdgeInsets.symmetric(horizontal: c.sizes.radius6, vertical: c.sizes.radius4);

  EdgeInsetsGeometry get h6V6 => EdgeInsets.symmetric(horizontal: c.sizes.radius6, vertical: c.sizes.radius8);

  EdgeInsetsGeometry get h12V14 => EdgeInsets.symmetric(horizontal: c.sizes.radius12, vertical: c.sizes.radius14);

  EdgeInsetsGeometry get h16V20 => EdgeInsets.symmetric(horizontal: c.sizes.radius16, vertical: c.sizes.radius20);

  EdgeInsetsGeometry get h16V13 => EdgeInsets.symmetric(horizontal: c.sizes.radius16, vertical: c.sizes.radius13);

  EdgeInsetsGeometry get h16V12 => EdgeInsets.symmetric(horizontal: c.sizes.radius16, vertical: c.sizes.radius12);

  EdgeInsetsGeometry get h16V8 => EdgeInsets.symmetric(horizontal: c.sizes.radius16, vertical: c.sizes.radius8);

  EdgeInsetsGeometry get h16V10 => EdgeInsets.symmetric(horizontal: c.sizes.radius16, vertical: c.sizes.radius10);

  EdgeInsetsGeometry get h20V12 => EdgeInsets.symmetric(horizontal: c.sizes.radius20, vertical: c.sizes.radius12);

  EdgeInsetsGeometry get h10V12 => EdgeInsets.symmetric(horizontal: c.sizes.radius10, vertical: c.sizes.radius12);

  EdgeInsetsGeometry get h10V16 => EdgeInsets.symmetric(horizontal: c.sizes.radius10, vertical: c.sizes.radius16);

  EdgeInsetsGeometry get h32V12 => EdgeInsets.symmetric(horizontal: c.sizes.radius32, vertical: c.sizes.radius12);

  EdgeInsetsGeometry get h22V50 => EdgeInsets.symmetric(horizontal: c.sizes.radius24, vertical: c.sizes.radius50);

  /// only paddings
  EdgeInsetsGeometry get l8T9B9R14 =>
      EdgeInsets.only(left: c.sizes.radius8, top: c.sizes.radius8, bottom: c.sizes.radius8, right: c.sizes.radius14);
}
