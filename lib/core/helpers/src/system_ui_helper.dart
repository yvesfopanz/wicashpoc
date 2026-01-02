import 'package:flutter/services.dart';
import 'package:wi_cash/core/constants/app_colors.dart';

class SystemUIHelper {
  SystemUIHelper._();

  static Future<void> initializeSystemUI() async {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    SystemChrome.setSystemUIOverlayStyle(primaryOverlay());
  }

  /// Primary color overlay - WHITE icons for dark backgrounds
  static SystemUiOverlayStyle primaryOverlay() {
    return const SystemUiOverlayStyle(
      statusBarColor: AppColors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarDividerColor: AppColors.white,
      systemNavigationBarColor: AppColors.white,
      systemNavigationBarIconBrightness: Brightness.light,
    );
  }

  /// Transparent overlay - WHITE icons for dark backgrounds
  static SystemUiOverlayStyle transparentOverlay() {
    return SystemUiOverlayStyle(
      statusBarColor: AppColors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarDividerColor: AppColors.transparent,
      systemNavigationBarColor: AppColors.black.withValues(alpha: 0.01),
      systemNavigationBarIconBrightness: Brightness.light,
    );
  }

  /// White overlay - DARK icons for light backgrounds
  static SystemUiOverlayStyle whiteOverlay() {
    return const SystemUiOverlayStyle(
      statusBarColor: AppColors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarDividerColor: AppColors.lightGray,
      systemNavigationBarColor: AppColors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    );
  }
}
