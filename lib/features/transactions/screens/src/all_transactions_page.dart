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
          Padding(
            padding: c.paddings.horizontal16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    PImageWidget(height: 44, width: 44),
                    SizedBox(width: c.sizes.spacing12),
                    Text(
                      '${AppStrings.hello}, Yves',
                      style: boldStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize18),
                    ),
                  ],
                ),
                AppAssets.notificationSvg,
              ],
            ),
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

                    // ///
                    // Builder(
                    //   builder: (context) {
                    //     List<CardFinanceModel> financeItems = [
                    //       CardFinanceModel(icon: AppIcons.star, iconBgColor: AppColors.primary, text: AppStrings.myBonus),
                    //       CardFinanceModel(
                    //         icon: AppIcons.finance,
                    //         iconBgColor: AppColors.amber,
                    //         text: AppStrings.financeAnalytics,
                    //       ),
                    //       CardFinanceModel(
                    //         icon: AppIcons.payment,
                    //         iconBgColor: AppColors.brightBlue,
                    //         text: AppStrings.payment,
                    //       ),
                    //       CardFinanceModel(
                    //         icon: AppIcons.graph,
                    //         iconBgColor: AppColors.magenta,
                    //         text: AppStrings.investment,
                    //       ),
                    //     ];
                    //     return FinancesWidget(
                    //       financeItems: financeItems,
                    //       onTap: (index) {
                    //         debugPrint("Finance Click at index : $index");
                    //       },
                    //     );
                    //   },
                    // ),
                    // SizedBox(height: c.sizes.height(context) * 0.02),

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
