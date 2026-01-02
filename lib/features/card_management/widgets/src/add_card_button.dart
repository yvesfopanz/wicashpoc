import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/card_management/providers/src/physical_card_service.dart';
import 'package:wi_cash/features/card_management/providers/src/physical_cards.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class AddCardButton extends ConsumerStatefulWidget {
  const AddCardButton({super.key});

  @override
  ConsumerState createState() => _AddCardButtonState();
}

class _AddCardButtonState extends ConsumerState<AddCardButton> {
  Future<void> _onAddTap() async {
    final cardState = ref.read(cardRequestServiceProvider);
    final bool hasActiveVirtualCard = cardState.value != null;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return SelectCardDialog(
          disableVirtualCards: hasActiveVirtualCard,
          onConfirmTap: (cardType, physicalCardNumber) async {
            CardType selectedType = CardType.values.firstWhere(
              (e) => e.name == cardType,
              orElse: () => CardType.premium,
            );

            // --- PHYSICAL CARD LOGIC ---
            if (selectedType == CardType.physicalCard) {
              if (physicalCardNumber == null || physicalCardNumber.length < 7 || physicalCardNumber.length > 10) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please enter a valid ID (7-10 digits)")),
                );
                throw Exception("Invalid input");
              }

              try {
                // 1. API Call
                final balance = await ref.read(physicalCardServiceProvider.notifier).checkAndLinkCard(physicalCardNumber);

                // 2. Local Save
                print("DEBUG: Calling addCard provider...");
                await ref.read(physicalCardsProvider.notifier).addCard(physicalCardNumber, balance);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Physical Card Linked Successfully!")),
                  );
                }
              } catch (e) {
                print("DEBUG: Add Card Failed: $e");
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Failed to link: ${e.toString()}")),
                  );
                }
                rethrow;
              }
              return;
            }

            try {
              await ref
                  .read(cardRequestServiceProvider.notifier)
                  .createVirtualCard(
                    cardType: selectedType,
                  );
            } catch (e) {
              rethrow;
            }
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cardState = ref.watch(cardRequestServiceProvider);
    final bool isCardCreated = cardState.value != null;
    return Builder(
      builder: (context) {
        return GestureDetector(
          onTap: cardState.isLoading ? null : _onAddTap,
          child: cardState.isLoading ? loadingIndicator() : AppAssets.addCardSvg,
        );
      },
    );
  }

  Widget loadingIndicator() {
    return const SizedBox(
      height: 24,
      width: 24,
      child: CircularProgressIndicator(color: AppColors.white, strokeWidth: 2),
    );
  }
}
