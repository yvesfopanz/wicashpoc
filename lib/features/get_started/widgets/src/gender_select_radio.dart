import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class GenderSelectRadio extends StatelessWidget with AppContextMixin {
  final VoidCallback onTap;
  final bool isSelected;
  final String title;

  const GenderSelectRadio({super.key, required this.onTap, required this.isSelected, required this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: c.sizes.height(context) * 0.11,
        child: Row(
          spacing: c.sizes.spacing6,
          children: [
            isSelected
                ? AppAssets.checkCircleSvg
                : Container(
                    height: 18,
                    width: 18,
                    padding: c.paddings.all2,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.white,
                      border: Border.all(color: AppColors.subtitle, width: 1.2),
                    ),
                  ),
            Text(
              title,
              style: regularStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
            ),
          ],
        ),
      ),
    );
  }
}
