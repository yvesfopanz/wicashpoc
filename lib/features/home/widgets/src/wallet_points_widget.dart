import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/home/home.dart';

class WalletPointsWidget extends StatelessWidget with AppContextMixin {
  final List<WalletPoints> walletPoints;
  final Function(String tabName) onTap;

  const WalletPointsWidget({super.key, required this.walletPoints, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(walletPoints.length, (index) {
        final item = walletPoints[index];
        return GestureDetector(
          onTap: () {
            onTap(item.text);
          },
          child: Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(c.sizes.radius20),
              border: Border.all(color: AppColors.transparent),
              boxShadow: [BoxShadow(color: AppColors.black.withAlpha(20), blurRadius: 40, offset: const Offset(0, 20))],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(item.iconUrl),
                SizedBox(height: c.sizes.height(context) * 0.008),
                Text(
                  item.text,
                  style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize12),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
