import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class TransactionPage extends StatelessWidget with AppContextMixin {
  const TransactionPage({super.key});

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
                GestureDetector(
                  onTap: () {
                    NavigationHelper.pop();
                  },
                  child: AppAssets.backSvg,
                ),
                AppAssets.notificationSvg,
              ],
            ),
          ),
          SizedBox(height: c.sizes.height(context) * 0.03),

          ///
          Container(
            height: c.sizes.height(context) * 0.06,
            margin: c.paddings.horizontal16,
            child: Row(
              spacing: c.sizes.spacing10,
              children: [
                Expanded(
                  child: Container(
                    width: c.sizes.width(context),
                    height: c.sizes.height(context) * 0.06,
                    padding: c.paddings.all4,
                    decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(c.sizes.radius50)),
                    child: Row(
                      children: [
                        Container(
                          height: 44,
                          width: 44,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary),
                          child: Center(child: AppAssets.dateSvg),
                        ),
                        SizedBox(width: c.sizes.spacing10),
                        Expanded(
                          child: Text(
                            'Sept 02 - Sept 10',
                            style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                          ),
                        ),
                        AppAssets.dropdownSvg,
                        SizedBox(width: c.sizes.spacing8),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: c.sizes.height(context) * 0.06,
                  padding: c.paddings.all15,
                  decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(c.sizes.radius50)),
                  child: Text(
                    AppStrings.month,
                    style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: c.sizes.height(context) * 0.03),

          ///
          Expanded(
            child: CMainContainer(
              child: SingleChildScrollView(
                padding: c.paddings.horizontal16,
                child: Builder(
                  builder: (context) {
                    final segments = [
                      ChartSegment(label: AppStrings.other, value: 15, color: AppColors.amber),
                      ChartSegment(label: AppStrings.food, value: 20, color: AppColors.brightBlue),
                      ChartSegment(label: AppStrings.education, value: 20, color: AppColors.magenta),
                      ChartSegment(label: AppStrings.business, value: 45, color: AppColors.primary),
                    ];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: c.sizes.spacing16),
                        ExpenseBoxWidget(totalAmount: 8221.0, segments: segments, percentage: 42),

                        ///
                        SizedBox(height: c.sizes.spacing10),
                        Container(
                          width: c.sizes.width(context),
                          padding: c.paddings.all20,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(c.sizes.radius24),
                            boxShadow: [
                              BoxShadow(color: AppColors.black.withAlpha(20), blurRadius: 40, offset: const Offset(0, 20)),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ///
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppStrings.recentTransactions,
                                          style: semiBoldStyle.copyWith(
                                            color: AppColors.darkSlateGray,
                                            fontSize: c.sizes.fontSize16,
                                          ),
                                        ),
                                        SizedBox(height: 4.0),
                                        Text(
                                          AppStrings.yesterday,
                                          style: mediumStyle.copyWith(
                                            color: AppColors.subtitle,
                                            fontSize: c.sizes.fontSize12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  StackedAvatars(avatarCount: 4, overflowCount: 12),
                                ],
                              ),
                              SizedBox(height: c.sizes.height(context) * 0.024),

                              ///
                              Builder(
                                builder: (context) {
                                  final tPrices = [100, 250, 400, 550];
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: List.generate(tPrices.length, (index) {
                                      return Container(
                                        height: 45,
                                        width: c.sizes.height(context) * 0.08,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(c.sizes.radius50),
                                          border: Border.all(color: AppColors.lavenderBlue),
                                        ),
                                        child: Center(
                                          child: Text(
                                            '\$${tPrices[index]}',
                                            style: mediumStyle.copyWith(
                                              color: AppColors.subtitle,
                                              fontSize: c.sizes.fontSize14,
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: c.sizes.height(context) * 0.1),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
