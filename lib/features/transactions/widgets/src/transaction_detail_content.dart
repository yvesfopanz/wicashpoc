import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class TransactionDetailContent extends StatelessWidget with AppContextMixin {
  const TransactionDetailContent({
    super.key,
    required this.transactionDesc,
    required this.transactionDate,
    required this.transactionTime,
    required this.totalAmount,
    required this.baseAmount,
    required this.runningBalance,
    required this.referenceInfo,
  });

  final String transactionDesc;
  final String transactionDate;
  final String transactionTime;
  final double totalAmount;
  final double baseAmount;
  final double runningBalance;
  final String referenceInfo;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        _detailsIndicator(
          title: 'Transaction Description:',
          value: transactionDesc,
        ),
        _detailsIndicator(
          title: 'Transaction Date:',
          value: transactionDate,
        ),
        _detailsIndicator(
          title: 'Transaction Time:',
          value: transactionTime,
        ),
        _detailsIndicator(
          title: 'Transaction Amount:',
          value: totalAmount.toString(),
        ),
        _detailsIndicator(
          title: 'Base Amount:',
          value: baseAmount.toString(),
        ),
        _detailsIndicator(
          title: 'Running Balance:',
          value: runningBalance.toString(),
        ),
        _detailsIndicator(
          title: 'Reference Info:',
          value: referenceInfo,
        ),
      ],
    );
  }

  Widget _detailsIndicator({
    required String title,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 16,
      children: [
        Text(
          title,
          style: mediumStyle.copyWith(
            fontSize: c.sizes.fontSize12,
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: mediumStyle.copyWith(
              color: AppColors.black,
              fontSize: c.sizes.fontSize16,
            ),
          ),
        ),
      ],
    );
  }
}
