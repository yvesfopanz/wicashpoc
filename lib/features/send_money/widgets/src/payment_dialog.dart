import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/main_menu/screens/main_menu.dart';

class PaymentDialog extends StatelessWidget with AppContextMixin {
  final bool isFailed;

  const PaymentDialog({super.key, this.isFailed = false});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: Padding(
          padding: c.paddings.horizontal16,
          child: Container(
            width: c.sizes.width(context),
            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(c.sizes.radius24)),
            child: Stack(
              children: [
                /// close icon
                Positioned(
                  top: c.sizes.radius14,
                  right: c.sizes.radius14,
                  child: GestureDetector(
                    onTap: () {
                      NavigationHelper.pop();
                    },
                    child: AppAssets.closeSvg,
                  ),
                ),

                /// content
                Padding(
                  padding: c.paddings.horizontal16,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ///
                      SizedBox(height: c.sizes.height(context) * 0.024),
                      isFailed ? AppAssets.pFailedSvg : AppAssets.pSuccessSvg,
                      SizedBox(height: c.sizes.height(context) * 0.03),

                      ///
                      Text(
                        isFailed ? AppStrings.paymentFailed : AppStrings.paymentSuccess,
                        style: extraBoldStyle.copyWith(
                          color: isFailed ? AppColors.darkRed : AppColors.primary,
                          fontSize: c.sizes.fontSize24,
                        ),
                      ),
                      SizedBox(height: 4.0),
                      Text(
                        isFailed ? AppStrings.paymentFailedMessage : AppStrings.paymentSuccessMessage,
                        style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize12),
                      ),
                      SizedBox(height: c.sizes.height(context) * 0.03),

                      ///
                      Row(
                        spacing: c.sizes.spacing10,
                        children: [
                          Expanded(
                            child: Material(
                              color: AppColors.transparent,
                              child: InkWell(
                                onTap: () {},
                                borderRadius: BorderRadius.circular(c.sizes.radius50),
                                child: Container(
                                  height: 40,
                                  width: c.sizes.width(context),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(c.sizes.radius50),
                                    border: Border.all(color: AppColors.lavenderBlue),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: c.sizes.spacing10,
                                    children: [
                                      AppAssets.shareSvg,
                                      Text(
                                        AppStrings.share,
                                        style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Material(
                              color: AppColors.transparent,
                              child: InkWell(
                                onTap: () {},
                                borderRadius: BorderRadius.circular(c.sizes.radius50),
                                child: Container(
                                  height: 40,
                                  width: c.sizes.width(context),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(c.sizes.radius50),
                                    border: Border.all(color: AppColors.lavenderBlue),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: c.sizes.spacing10,
                                    children: [
                                      AppAssets.printSvg,
                                      Text(
                                        AppStrings.print,
                                        style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: c.sizes.height(context) * 0.02),

                      Container(
                        width: c.sizes.width(context),
                        padding: c.paddings.all15,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(c.sizes.radius20),
                          border: Border.all(color: AppColors.lavenderBlue),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: c.sizes.spacing10,
                          children: [
                            _titleValueText(AppStrings.from, 'Sabir Khan'),
                            _titleValueText(AppStrings.to, 'Yves Fopa'),
                            _titleValueText(AppStrings.transactionId, '#123456789'),
                            _titleValueText(AppStrings.dateAndTime, '9 Sep 2025 4:20 am'),
                            _titleValueText(AppStrings.accountNumber, '**** **** **** 9587'),
                            _titleValueText(AppStrings.financialInstitute, 'Financial Institute'),
                            Divider(color: AppColors.lavenderBlue, thickness: 1.0, height: 1.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppStrings.totalAmount,
                                  style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
                                ),
                                Text(
                                  '\$45.00',
                                  style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: c.sizes.height(context) * 0.02),

                      ///
                      CButton(
                        isActive: true,
                        btnText: AppStrings.goHome,
                        onTap: () {
                          NavigationHelper.pushAndClearStack(MainMenuPage());
                        },
                      ),
                      SizedBox(height: c.sizes.height(context) * 0.016),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _titleValueText(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize12),
        ),
        Text(
          value,
          style: regularStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
        ),
      ],
    );
  }
}
