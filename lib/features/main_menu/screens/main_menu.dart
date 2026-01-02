import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/gimacpay/gimacpay.dart';
import 'package:wi_cash/features/home/home.dart';
import 'package:wi_cash/features/main_menu/main_menu.dart';
import 'package:wi_cash/features/payments/payments.dart';
import 'package:wi_cash/features/points/points.dart';
import 'package:wi_cash/features/yoomee/yoomee.dart';

class MainMenuPage extends ConsumerStatefulWidget {
  const MainMenuPage({super.key});

  @override
  ConsumerState<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends ConsumerState<MainMenuPage> with AppContextMixin {
  final List<Widget> screens = const [HomePage(), YoomeePage(), GimacpayPage(), PaymentsPage(), PointsPage()];

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(mainMenuIndexProvider);

    final notifier = ref.read(mainMenuIndexProvider.notifier);

    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: SizedBox(
        height: 100,
        child: BottomNavigationBar(
          backgroundColor: AppColors.white,
          elevation: 10,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: c.sizes.fontSize10,
          unselectedFontSize: c.sizes.fontSize10,
          selectedLabelStyle: outfitRegularStyle.copyWith(color: AppColors.mediumGray),
          unselectedLabelStyle: outfitRegularStyle.copyWith(color: AppColors.mediumGray),
          selectedItemColor: AppColors.mediumGray,
          unselectedItemColor: AppColors.mediumGray,
          currentIndex: currentIndex,
          onTap: (index) {
            notifier.selectPage(index);
          },
          items: bottomBarItems,
        ),
      ),
    );
  }

  final bottomBarItems = [
    BottomNavigationBarItem(icon: AppAssets.homeSvg, activeIcon: AppAssets.activeHomeSvg, label: 'Home'),
    BottomNavigationBarItem(icon: AppAssets.yooMeeSvg, activeIcon: AppAssets.activeYooMeeSvg, label: 'YooMee'),
    BottomNavigationBarItem(
      icon: AppAssets.gimacPaySvg,
      activeIcon: AppAssets.activeGimacpaySvg,
      label: 'GIMACPAY',
    ),
    BottomNavigationBarItem(
      icon: AppAssets.menuPaymentsSvg,
      activeIcon: AppAssets.activePaymentsSvg,
      label: 'Payments',
    ),
    BottomNavigationBarItem(icon: AppAssets.pointsSvg, activeIcon: AppAssets.activePointsSvg, label: 'Points'),
  ];
}
