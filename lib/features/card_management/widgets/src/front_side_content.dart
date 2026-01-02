import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

class FrontSideContent extends ConsumerWidget {
  const FrontSideContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pciInfoAsync = ref.watch(pciInfoServiceProvider);

    return pciInfoAsync.when(
      data: (PCIInfoResponse? data) {
        if (data == null) {
          return SizedBox(
            height: 210,
            width: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return CardFrontSide(
          cardFront: CardFront(
            bankName: 'Access Bank',
            cardNumber: data.pan,
            cardHolderName: data.name,
            expiryDate: data.expiryDate,
            cvv: data.cvv,
            cardTypes: [
              'PLATINUM',
              'VIRTUAL',
            ],
          ),
        );
      },
      error: (e, stack) {
        return SizedBox(
          height: 210,
          width: double.infinity,
          child: Center(
            child: Text(
              "Failed to load card: ${e.toString()}",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        );
      },
      loading: () {
        return SizedBox(
          height: 210,
          width: double.infinity,
          child: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}
