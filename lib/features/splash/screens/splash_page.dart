import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/auth/screens/phone_number.dart';
import 'package:wi_cash/features/splash/splash.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    _startSplashSequence();
  }

  Future<void> _startSplashSequence() async {
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      NavigationHelper.pushAndClearStack(const PhoneNumberPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSecondSplash = ref.watch(splashProvider);

    final SystemUiOverlayStyle overlayStyle = isSecondSplash
        ? SystemUIHelper.transparentOverlay()
        : SystemUIHelper.whiteOverlay();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: isSecondSplash ? AppColors.splashBgColor : AppColors.white,
        body: Center(
          child: isSecondSplash ? AppAssets.appLogo1 : AppAssets.appLogo,
        ),
      ),
    );
  }
}
