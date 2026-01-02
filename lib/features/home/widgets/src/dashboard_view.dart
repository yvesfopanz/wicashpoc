import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/home/home.dart';
import 'package:wi_cash/features/send_money/send_money.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class DashboardView extends StatelessWidget with AppContextMixin {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// wallet Balance box
          Container(
            width: c.sizes.width(context),
            height: c.sizes.height(context) * 0.295,
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(c.sizes.radius24)),
            child: Stack(
              children: [
                ///
                Positioned(
                  right: -100,
                  top: -50,
                  child: Container(
                    height: c.sizes.height(context) * 0.32,
                    width: c.sizes.height(context) * 0.32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.darkPurple,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: -20,
                  top: -110,
                  bottom: 70,
                  child: Container(
                    height: c.sizes.height(context) * 0.36,
                    width: c.sizes.height(context) * 0.36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.darkPurple),
                    ),
                  ),
                ),

                Positioned(
                  left: 10,
                  top: 10,
                  right: 10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ///
                      Padding(
                        padding: c.paddings.left8,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  spacing: c.sizes.spacing6,
                                  children: [
                                    Text(
                                      AppStrings.walletBalance,
                                      style: mediumStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize18),
                                    ),
                                    Container(
                                      width: 32,
                                      height: 22,
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius: BorderRadius.circular(c.sizes.radius50),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '4%',
                                          style: mediumStyle.copyWith(
                                            color: AppColors.primary,
                                            fontSize: c.sizes.fontSize14,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  onTap: () {
                                    NavigationHelper.push(AllTransactionsPage());
                                  },
                                  child: Container(
                                    height: 55,
                                    width: 55,
                                    decoration: BoxDecoration(
                                      color: AppColors.white.withAlpha(50),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Center(child: AppAssets.cardSvg),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '\$2,455.0',
                              style: semiBoldStyle.copyWith(fontSize: c.sizes.fontSize48, color: AppColors.white),
                            ),
                            Text(
                              '${AppStrings.updated}: 9/3/2025',
                              style: mediumStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize12),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: c.sizes.height(context) * 0.02),

                      ///
                      Container(
                        width: c.sizes.width(context),
                        padding: c.paddings.h32V12,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(c.sizes.radius24),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  NavigationHelper.push(TransactionPage());
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '\$343.0',
                                      style: boldStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize18),
                                    ),
                                    SizedBox(height: 4.0),
                                    Text(
                                      AppStrings.accountBalance,
                                      style: mediumStyle.copyWith(fontSize: c.sizes.fontSize12, color: AppColors.subtitle),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: c.sizes.height(context) * 0.05,
                              child: VerticalDivider(thickness: 1.0, width: 1.0, color: AppColors.black.withAlpha(50)),
                            ),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '\$1,500.0',
                                    style: boldStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize18),
                                  ),
                                  SizedBox(height: 4.0),
                                  Text(
                                    AppStrings.cardsBalance,
                                    style: mediumStyle.copyWith(fontSize: c.sizes.fontSize12, color: AppColors.subtitle),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: c.sizes.height(context) * 0.016),

          ///
          Consumer(
            builder: (_, ref, _) {
              List<WalletPoints> walletPoints = [
                WalletPoints(iconUrl: AppIcons.topUp, text: AppStrings.topUp),
                WalletPoints(iconUrl: AppIcons.received, text: AppStrings.receive),
                WalletPoints(iconUrl: AppIcons.send, text: AppStrings.send),
                WalletPoints(iconUrl: AppIcons.payment, text: AppStrings.payment),
              ];
              return WalletPointsWidget(
                walletPoints: walletPoints,
                onTap: (title) {
                  NavigationHelper.push(tabPage(title));
                },
              );
            },
          ),
          SizedBox(height: c.sizes.height(context) * 0.016),

          ///
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.transactions,
                style: semiBoldStyle.copyWith(color: AppColors.darkSlateGray, fontSize: c.sizes.fontSize20),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  AppStrings.seeAll,
                  style: mediumStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize10),
                ),
              ),
            ],
          ),
          SizedBox(height: c.sizes.height(context) * 0.012),

          ///
          Consumer(
            builder: (_, ref, _) {
              List<TransactionItem> tItems = [
                TransactionItem(
                  iconUrl: AppImages.mailChamp,
                  title: 'Mailchimp',
                  date: '9/1/2025',
                  price: 88,
                  isPaymentIn: false,
                ),
                TransactionItem(iconUrl: AppImages.figma, title: 'Figma', date: '9/1/2025', price: 12, isPaymentIn: false),
              ];
              return Column(
                children: tItems.map((item) {
                  return Padding(
                    padding: c.paddings.bottom8,
                    child: Container(
                      width: c.sizes.width(context),
                      padding: c.paddings.l8T9B9R14,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(c.sizes.radius20),
                        boxShadow: [
                          BoxShadow(color: AppColors.black.withAlpha(20), blurRadius: 40, offset: const Offset(0, 20)),
                        ],
                      ),
                      child: Row(
                        children: [
                          SizedBox(height: 55, width: 55, child: Image.asset(item.iconUrl)),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize14),
                                ),
                                SizedBox(height: 6.0),
                                Text(
                                  item.date,
                                  style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize10),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            item.isPaymentIn ? '+\$${item.price}' : '-\$${item.price}',
                            style: semiBoldStyle.copyWith(
                              fontSize: c.sizes.fontSize14,
                              color: item.isPaymentIn ? AppColors.parrot : AppColors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget tabPage(String title) {
    switch (title) {
      case AppStrings.send:
        return SendMoneyPage();
      default:
        return Scaffold(backgroundColor: AppColors.white);
    }
  }
}
