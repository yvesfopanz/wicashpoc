import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class TransactionsContent extends StatelessWidget with AppContextMixin {
  const TransactionsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: c.paddings.horizontal16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.transactions,
                style: semiBoldStyle.copyWith(color: AppColors.darkSlateGray, fontSize: c.sizes.fontSize16),
              ),
              Text(
                AppStrings.seeAll,
                style: mediumStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize10),
              ),
            ],
          ),
        ),
        SizedBox(height: c.sizes.spacing10),
        TransactionsPlaceholder(),
      ],
    );
  }
}
