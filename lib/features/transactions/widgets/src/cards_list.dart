import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class CardsList extends ConsumerWidget with AppContextMixin {
  const CardsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. Watch Providers
    final cardRequestAsync = ref.watch(cardRequestServiceProvider);
    final balanceState = ref.watch(cardBalanceServiceProvider);
    final physicalCardsState = ref.watch(physicalCardsProvider);

    final designAsync = ref.watch(cardDesignProvider);

    // 2. Prepare Data
    final virtualData = cardRequestAsync.value;
    final physicalCards = physicalCardsState.value ?? [];

    final currentVirtualDesign = designAsync.value ?? CardType.premium;

    final bool hasVirtual = virtualData != null;
    final List<CardsModel> displayList = [];

    // 3. Map Virtual Card
    if (hasVirtual) {
      final balance = balanceState.value?.balance ?? 0.0;
      final last4 = virtualData.registrationLast4Digits ?? '0000';

      displayList.add(
        CardsModel(
          logoUrl: AppIcons.master,
          cardType: 'Virtual',
          amount: balance.toStringAsFixed(2),
          cardNumber: '**** $last4',
          type: currentVirtualDesign,
        ),
      );
    }

    // 4. Map Physical Cards
    for (var pCard in physicalCards) {
      // Logic to get last 4 digits safely
      final String last4 = pCard.accountId.length > 4
          ? pCard.accountId.substring(pCard.accountId.length - 4)
          : pCard.accountId;

      displayList.add(
        CardsModel(
          logoUrl: AppIcons.master,
          cardType: 'Physical',
          amount: pCard.balance.toStringAsFixed(2),
          cardNumber: '**** $last4',
          type: CardType.gold,
        ),
      );
    }

    // 5. Handle Empty State (Show "Get Card" Button)
    if (displayList.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.cards,
              style: semiBoldStyle.copyWith(color: AppColors.darkSlateGray, fontSize: c.sizes.fontSize16),
            ),
            SizedBox(height: c.sizes.spacing10),
            GestureDetector(
              onTap: () => NavigationHelper.push(const CardDetailsPage()),
              child: Container(
                height: c.sizes.height(context) * 0.18,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(c.sizes.radius20),
                  border: Border.all(color: AppColors.primary),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_card, size: 40, color: AppColors.primary),
                    SizedBox(height: 8),
                    Text(
                      "Get your WiCash Card",
                      style: mediumStyle.copyWith(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    //  Show Cards List
    return CardsWidget(
      cards: displayList,
      onCardTap: (index) {
        NavigationHelper.push(const CardDetailsPage());
      },
    );
  }
}
