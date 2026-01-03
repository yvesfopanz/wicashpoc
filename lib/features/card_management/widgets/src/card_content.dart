import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class CardContent extends ConsumerStatefulWidget {
  const CardContent({super.key});

  @override
  ConsumerState<CardContent> createState() => _CardContentState();
}

class _CardContentState extends ConsumerState<CardContent> {
  final PageController _pageController = PageController(viewportFraction: 0.9);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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

    final int totalCount = (hasVirtualCard ? 1 : 0) + physicalCards.length;

    // Helper function to update selected ID using the new Provider
    void updateSelectedCard(int index) {
      int? selectedId;
      if (hasVirtualCard) {
        if (index == 0) {
          selectedId = virtualCardData.registrationAccountId;
        } else {
          final pIndex = index - 1;
          if (pIndex < physicalCards.length) {
            selectedId = int.tryParse(physicalCards[pIndex].accountId);
          }
        }
      } else {
        if (index < physicalCards.length) {
          selectedId = int.tryParse(physicalCards[index].accountId);
        }
      }

      if (selectedId != null) {
        ref.read(selectedCardProvider.notifier).setAccountId(selectedId);
      }
    }

    // Initialize Selection (Select first card by default when data loads)
    ref.listen(cardRequestServiceProvider, (prev, next) {
      if (next.hasValue && next.value?.registrationAccountId != null) {
        updateSelectedCard(0);
      }
    });

    // Empty State
    if (totalCount == 0) {
      if (cardRequestAsync.isLoading || physicalCardsState.isLoading) {
        return const SizedBox(height: 230, child: Center(child: CircularProgressIndicator()));
      }
      return const SizedBox(height: 230, child: Center(child: Text("No card details available")));
    }

    if (ref.read(selectedCardProvider) == null) {
      Future.microtask(() => updateSelectedCard(0));
    }

    return SizedBox(
      height: 230,
      child: PageView.builder(
        controller: _pageController,
        itemCount: totalCount,
        onPageChanged: (index) {
          updateSelectedCard(index);
        },
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: _buildCardItem(
              index,
              hasVirtualCard,
              virtualCardData,
              physicalCards,
              currentStatus,
              currentDesign,
              balanceState,
            ),
          );
        },
      ),
    );
  }

  Widget _buildCardItem(
    int index,
    bool hasVirtualCard,
    VirtualCardResponse? virtualCardData,
    List<PhysicalCardModel> physicalCards,
    String currentStatus,
    CardType currentDesign,
    AsyncValue<CardBalanceResponseModel?> balanceState,
  ) {
    // VIRTUAL CARD RENDER
    if (hasVirtualCard && index == 0) {
      final currentBalance = balanceState.value?.balance ?? 0.0;
      final bool isFrozen = currentStatus == 'Inactive';
      final bool isLost = currentStatus == 'LostOrStolen';

      return CardPlaceholder(
        cardType: 'WiCash | VIRTUAL',
        cardAmount: currentBalance,
        last4Digit: int.tryParse(virtualCardData?.registrationLast4Digits ?? '0000') ?? 0,
        isBalanceLoading: balanceState.isLoading,
        statusLabel: isLost ? 'LOST / STOLEN' : (isFrozen ? 'FROZEN' : null),
        isRedAlert: isLost,
        type: currentDesign,
      );
    }

    // PHYSICAL CARD RENDER
    final physicalIndex = hasVirtualCard ? (index - 1) : index;
    if (physicalIndex < 0 || physicalIndex >= physicalCards.length) {
      return const SizedBox();
    }

    final pCard = physicalCards[physicalIndex];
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
  }
}
