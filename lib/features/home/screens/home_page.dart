import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/home/home.dart';
import 'package:wi_cash/features/profile/profile.dart';

class HomePage extends StatelessWidget with AppContextMixin {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// icons
          Padding(
            padding: c.paddings.horizontal16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppAssets.menuSvg,
                Row(
                  spacing: c.sizes.spacing8,
                  children: [
                    AppAssets.notificationSvg,
                    GestureDetector(
                      onTap: () {
                        NavigationHelper.push(ProfilePage());
                      },
                      child: Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(image: AssetImage(AppImages.person), fit: BoxFit.cover),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: c.sizes.height(context) * 0.03),

          /// TabBar
          Consumer(
            builder: (_, ref, _) {
              final List<TabItem> homeTabs = [
                TabItem(title: AppStrings.dashboard, value: 'dashboard'),
                TabItem(title: AppStrings.investment, value: 'investment'),
                TabItem(title: AppStrings.analytics, value: 'analytics'),
              ];

              final homeTabsIndexNotifier = ref.watch(homeTabIndexProvider.notifier);
              final homeTabsIndex = ref.watch(homeTabIndexProvider);

              return CustomTabBar(
                tabs: homeTabs,
                selectedIndex: homeTabsIndex,
                onTabChanged: (index, value) {
                  homeTabsIndexNotifier.onTabSelected(index);
                },
              );
            },
          ),
          SizedBox(height: c.sizes.height(context) * 0.03),

          /// Tab Content
          Expanded(
            child: CMainContainer(
              padding: c.paddings.all16,
              child: Consumer(
                builder: (_, ref, _) {
                  final homeTabsIndex = ref.watch(homeTabIndexProvider);
                  return _buildTabContent(homeTabsIndex);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return DashboardView();
      case 1:
        return InvestmentView();
      case 2:
        return AnalyticsView();
      default:
        return DashboardView();
    }
  }
}
