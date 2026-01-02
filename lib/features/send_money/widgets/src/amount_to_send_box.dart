import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class AmountToSendBox extends StatelessWidget with AppContextMixin {
  const AmountToSendBox({
    super.key,
    required this.amountToSend,
    required this.transferFee,
    required this.totalAmount,
  });

  final String amountToSend;
  final String transferFee;
  final String totalAmount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: c.sizes.width(context),
      padding: c.paddings.all14,
      height: c.sizes.height(context) * 0.135,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(c.sizes.radius20),
        border: Border.all(color: AppColors.lavenderBlue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: c.sizes.spacing10,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.amountToSend,
                style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize12),
              ),
              Text(
                amountToSend,
                style: regularStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.transferFee,
                style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize12),
              ),
              Text(
                transferFee,
                style: regularStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
              ),
            ],
          ),
          Divider(color: AppColors.lavenderBlue, thickness: 1.0, height: 1.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.totalAmount,
                style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
              ),
              Text(
                totalAmount,
                style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
