import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class ExpenseBoxWidget extends StatelessWidget with AppContextMixin {
  final double totalAmount;
  final double percentage;
  final List<ChartSegment> segments;

  const ExpenseBoxWidget({super.key, required this.totalAmount, required this.percentage, required this.segments});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: c.paddings.all10,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(c.sizes.radius24),
        boxShadow: [BoxShadow(color: AppColors.black.withAlpha(20), blurRadius: 40, offset: const Offset(0, 20))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: c.paddings.left4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: c.sizes.spacing10),
                    Text(
                      AppStrings.totalExpense,
                      style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize16),
                    ),
                    SizedBox(height: c.sizes.spacing10),
                    Row(
                      children: [
                        Text(
                          '\$$totalAmount',
                          style: semiBoldStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize42),
                        ),
                        SizedBox(width: c.sizes.spacing6),
                        Container(
                          height: 32,
                          width: 32,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.almostWhite),
                          child: Center(child: AppAssets.hideSvg),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                height: c.sizes.height(context) * 0.06,
                width: c.sizes.height(context) * 0.06,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(c.sizes.radius16),
                  border: Border.all(color: AppColors.lavenderBlue),
                ),
                child: Center(child: AppAssets.graphSvg),
              ),
            ],
          ),
          SizedBox(height: c.sizes.height(context) * 0.03),

          ///
          DonutChartWidget(
            totalAmount: totalAmount,
            percentage: percentage,
            segments: segments,
            size: c.sizes.height(context) * 0.3,
          ),
          SizedBox(height: c.sizes.spacing10),
        ],
      ),
    );
  }
}
