import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

final cardsBtnItems = [
  {'iconUrl': AppAssets.addMoneySvg, 'title': AppStrings.addMoney},
  {'iconUrl': AppAssets.freezeSvg, 'title': AppStrings.freeze},
  {'iconUrl': AppAssets.settingsSvg, 'title': AppStrings.settings},
];

class CardActionButtons extends StatelessWidget with AppContextMixin {
  const CardActionButtons({
    super.key,
    required this.onAddMoneyTap,
    required this.onFreezeTap,
    required this.onSettingsTap,
  });

  final VoidCallback onAddMoneyTap;
  final VoidCallback onFreezeTap;
  final VoidCallback onSettingsTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(cardsBtnItems.length, (index) {
        final item = cardsBtnItems[index];

        final addMoneyButton = item['title'] == AppStrings.addMoney;
        final freezeButton = item['title'] == AppStrings.freeze;

        return Padding(
          padding: c.paddings.right8,
          child: GestureDetector(
            onTap: addMoneyButton
                ? onAddMoneyTap
                : freezeButton
                ? onFreezeTap
                : onSettingsTap,
            child: Container(
              height: 85,
              width: 90,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(c.sizes.radius20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withAlpha(20),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  item['iconUrl'] as Widget,
                  SizedBox(height: c.sizes.spacing8),
                  Text(
                    item['title'].toString(),
                    style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize12),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
