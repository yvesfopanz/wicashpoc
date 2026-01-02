import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class NoTransactionsPlaceholder extends StatelessWidget with AppContextMixin {
  const NoTransactionsPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: c.sizes.width(context),
      padding: c.paddings.all8,
      decoration: BoxDecoration(
        color: AppColors.almostWhite,
        borderRadius: BorderRadius.circular(c.sizes.radius20),
      ),
      child: Row(
        children: [
          Container(
            height: 56,
            width: 60,
            decoration: BoxDecoration(
              color: AppColors.lightSilver,
              borderRadius: BorderRadius.circular(c.sizes.radius14),
            ),
            child: Center(child: AppAssets.noTransactionSvg),
          ),
          SizedBox(width: c.sizes.spacing12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.noTransactionYet,
                style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize14),
              ),
              SizedBox(height: c.sizes.spacing6),
              Text(
                AppStrings.noTransactionFound,
                style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
