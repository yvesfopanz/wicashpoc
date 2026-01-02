import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class CardContent extends ConsumerWidget {
  const CardContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch Providers
    final cardRequestAsync = ref.watch(cardRequestServiceProvider);
    final balanceState = ref.watch(cardBalanceServiceProvider);
    final statusAsync = ref.watch(cardStatusProvider);
    final designAsync = ref.watch(cardDesignProvider);
    final physicalCardsState = ref.watch(physicalCardsProvider);

    // Extract Data
    final currentStatus = statusAsync.value ?? 'Active';
    final currentDesign = designAsync.value ?? CardType.premium;
    final physicalCards = physicalCardsState.value ?? [];
    final virtualCardData = cardRequestAsync.value;
    final bool hasVirtualCard = virtualCardData != null;

    // DEBUG LOGS
    if (kDebugMode) {
      print("--- UI REBUILD ---");
      print("Has Virtual Card: $hasVirtualCard");
      print("Physical Cards Count: ${physicalCards.length}");
      if (physicalCards.isNotEmpty) {
        print("First Physical Card ID: ${physicalCards.first.accountId}");
      }
    }

    final int totalCount = (hasVirtualCard ? 1 : 0) + physicalCards.length;
    if (kDebugMode) print("Total List Items: $totalCount");

    // Empty State
    if (totalCount == 0) {
      if (cardRequestAsync.isLoading || physicalCardsState.isLoading) {
        return const SizedBox(
          height: 230,
          child: Center(child: CircularProgressIndicator()),
        );
      }
      return const SizedBox(
        height: 230,
        child: Center(child: Text("No card details available")),
      );
    }

    return SizedBox(
      height: 230,
      child: ListView.separated(
        itemCount: totalCount,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          if (kDebugMode) print("Building Item Index: $index");

          // VIRTUAL CARD RENDER
          if (hasVirtualCard && index == 0) {
            final currentBalance = balanceState.value?.balance ?? 0.0;
            final bool isFrozen = currentStatus == 'Inactive';
            final bool isLost = currentStatus == 'LostOrStolen';

            return CardPlaceholder(
              cardType: 'WiCash | VIRTUAL',
              cardAmount: currentBalance,
              last4Digit: int.tryParse(virtualCardData.registrationLast4Digits ?? '0000') ?? 0,
              isBalanceLoading: balanceState.isLoading,
              statusLabel: isLost ? 'LOST / STOLEN' : (isFrozen ? 'FROZEN' : null),
              isRedAlert: isLost,
              type: currentDesign,
            );
          }

          // PHYSICAL CARD RENDER
          final physicalIndex = hasVirtualCard ? (index - 1) : index;
          if (physicalIndex < 0 || physicalIndex >= physicalCards.length) {
            if (kDebugMode) print("❌ Error: Index out of bounds for physical cards");
            return const SizedBox();
          }

          final pCard = physicalCards[physicalIndex];

          // Parse Last 4
          int pLast4 = 0;
          if (pCard.accountId.length > 4) {
            pLast4 = int.tryParse(pCard.accountId.substring(pCard.accountId.length - 4)) ?? 0;
          } else {
            pLast4 = int.tryParse(pCard.accountId) ?? 0;
          }

          return CardPlaceholder(
            cardType: 'WiCash | PHYSICAL',
            cardAmount: pCard.balance,
            last4Digit: pLast4,
            isBalanceLoading: false,
            statusLabel: null,
            isRedAlert: false,
            type: CardType.gold,
          );
        },
      ),
    );
  }
}
