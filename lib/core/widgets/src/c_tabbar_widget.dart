import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';

class TabItem {
  final String title;
  final dynamic value;

  TabItem({required this.title, required this.value});
}

class CustomTabBar extends StatelessWidget with AppContextMixin {
  final Function(int index, dynamic value) onTabChanged;
  final int selectedIndex;
  final Color borderColor;
  final List<TabItem> tabs;

  const CustomTabBar({
    super.key,
    required this.onTabChanged,
    required this.tabs,
    this.selectedIndex = 0,
    this.borderColor = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: c.sizes.width(context),
      padding: c.paddings.all4,
      margin: c.paddings.horizontal16,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(c.sizes.radius50),
        border: Border.all(color: borderColor),
      ),
      child: Row(children: List.generate(tabs.length, (index) => _buildTabItem(context, index, tabs[index]))),
    );
  }

  Widget _buildTabItem(BuildContext context, int index, TabItem tabItem) {
    final bool isSelected = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTabChanged(index, tabItem.value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.white,
            borderRadius: BorderRadius.circular(c.sizes.radius50),
          ),
          child: Center(
            child: Text(
              tabItem.title,
              style: mediumStyle.copyWith(
                color: isSelected ? AppColors.white : AppColors.subtitle,
                fontSize: c.sizes.fontSize14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
