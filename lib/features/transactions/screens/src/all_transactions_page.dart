import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class AllTransactionsPage extends StatelessWidget with AppContextMixin {
  const AllTransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  BackButton(
                    color: AppColors.white,
                  ),
                  PImageWidget(height: 44, width: 44),
                  SizedBox(width: c.sizes.spacing12),
                  Text(
                    '${AppStrings.hello}, Yves',
                    style: boldStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize18),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: AppAssets.notificationSvg,
              ),
            ],
          ),
          SizedBox(height: c.sizes.height(context) * 0.03),

          ///
          Expanded(
            child: CMainContainer(
              child: SingleChildScrollView(
                padding: c.paddings.vertical16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Total Balance Box
                    TotalBalanceBox(),
                    SizedBox(height: c.sizes.height(context) * 0.02),

                    ///
                    CardsList(),
                    SizedBox(height: c.sizes.height(context) * 0.02),

                    ///
                    TransactionsContent(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
