import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

class ActionButtonsContent extends ConsumerWidget {
  const ActionButtonsContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardRequest = ref.watch(cardRequestServiceProvider);
    final statusAsync = ref.watch(cardStatusProvider);
    final isLoading = ref.watch(updateStatusServiceProvider).isLoading;

    ref.listen(updateStatusServiceProvider, (previous, next) {
      next.when(
        data: (response) {
          if (response?.code == 200) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("✅ Status updated successfully!"),
                backgroundColor: Colors.green,
              ),
            );
          } else if (response != null) {
            String errorMsg = response.error ?? response.errorDescription?.toString() ?? "Unknown error occurred";

            if (errorMsg.contains("[PA] status")) {
              errorMsg = "Card is pending activation. Please wait before freezing.";
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(errorMsg), backgroundColor: Colors.red),
            );
          }
        },
        error: (e, s) {},
        loading: () {},
      );
    });

    return cardRequest.when(
      data: (data) {
        if (data == null) return const SizedBox.shrink();

        final currentStatus = statusAsync.value ?? 'Active';
        final bool isFrozen = currentStatus != 'Active';

        if (isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),
          );
        }

        return CardActionButtons(
          onAddMoneyTap: () async {
            if (!isFrozen) {
              await NavigationHelper.push(TransferFundScreen());
              if (context.mounted && data.registrationAccountId != null) {
                ref
                    .read(cardBalanceServiceProvider.notifier)
                    .getCardBalance(
                      accountId: data.registrationAccountId!,
                    );
              }
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Card is $currentStatus. Unfreeze to use.'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          onFreezeTap: () async {
            await showDialog(
              context: context,
              builder: (context) {
                return UpdateStatusDialog(
                  onConfirmTap: (UpdateCardStatus selectedAction) async {
                    Navigator.pop(context);

                    final accountId = data.registrationAccountId!;
                    final lastDigits = data.registrationLast4Digits!;
                    const mobilePhoneNumber = "237659464416";

                    if (selectedAction == UpdateCardStatus.delete) {
                      await ref
                          .read(updateStatusServiceProvider.notifier)
                          .updateStatus(
                            accountId: accountId,
                            lastDigits: lastDigits,
                            mobilePhoneNumber: mobilePhoneNumber,
                            newCardStatus: 'Deactivated',
                          );

                      final response = ref.read(updateStatusServiceProvider).value;
                      if (response?.code == 200) {
                        await AppPrefs.clearVirtualCardData();
                        await AppPrefs.removeCardStatus();
                        ref.invalidate(cardRequestServiceProvider);
                        ref.invalidate(cardStatusProvider);
                        ref.invalidate(cardBalanceServiceProvider);
                      }
                    } else {
                      String apiStatus = '';

                      if (selectedAction == UpdateCardStatus.freeze) {
                        apiStatus = 'Inactive';
                      } else if (selectedAction == UpdateCardStatus.lostOrStolen) {
                        apiStatus = 'LostOrStolen';
                      }

                      await ref
                          .read(updateStatusServiceProvider.notifier)
                          .updateStatus(
                            accountId: accountId,
                            lastDigits: lastDigits,
                            mobilePhoneNumber: mobilePhoneNumber,
                            newCardStatus: apiStatus,
                          );

                      final response = ref.read(updateStatusServiceProvider).value;
                      if (response?.code == 200) {
                        ref.read(cardStatusProvider.notifier).setStatus(apiStatus);
                      }
                    }
                  },
                );
              },
            );
          },
          onSettingsTap: () async {
            // final accountId = data.registrationAccountId!;
            // final lastdigits = data.registrationLast4Digits!;
            //
            // ref
            //     .read(pciInfoServiceProvider.notifier)
            //     .getPCIInfo(
            //       accountId: accountId,
            //       lastdigits: lastdigits,
            //     );
            //
            // if (context.mounted) {
            //   NavigationHelper.push(MyCardsScreen());
            // }
          },
        );
      },
      error: (e, s) => const SizedBox(),
      loading: () => const SizedBox(),
    );
  }
}
