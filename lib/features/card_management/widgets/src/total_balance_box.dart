import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

class TotalBalanceBox extends ConsumerWidget with AppContextMixin {
  const TotalBalanceBox({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. Watch Providers
    final balanceState = ref.watch(cardBalanceServiceProvider);
    final physicalCardsState = ref.watch(physicalCardsProvider);

    // 2. Calculate Total Balance
    double totalBalance = 0.0;

    // Add Virtual Card Balance
    if (balanceState.value != null) {
      totalBalance += balanceState.value!.balance ?? 0.0;
    }

    // Add Physical Cards Balance
    if (physicalCardsState.value != null) {
      for (var card in physicalCardsState.value!) {
        totalBalance += card.balance;
      }
    }
    return Padding(
      padding: c.paddings.horizontal16,
      child: SizedBox(
        height: c.sizes.height(context) * 0.16,
        width: c.sizes.width(context),
        child: Stack(
          children: [
            Container(
              height: c.sizes.height(context) * 0.16,
              width: c.sizes.width(context),
              padding: c.paddings.h16V20,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(c.sizes.radius24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.totalBalance,
                    style: mediumStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize18),
                  ),
                  SizedBox(height: c.sizes.spacing10),
                  Text(
                    '\$${totalBalance.toStringAsFixed(2)}',
                    style: semiBoldStyle.copyWith(color: AppColors.white, fontSize: c.sizes.fontSize40),
                  ),
                ],
              ),
            ),
            Positioned(
              right: -220,
              top: -100,
              child: Container(
                height: 300,
                width: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.darkPurple, width: 2.0),
                ),
              ),
            ),

            Positioned(
              right: -180,
              top: -130,
              child: Container(
                height: 300,
                width: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.darkPurple, width: 2.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
