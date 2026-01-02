import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

class TransferFundScreen extends ConsumerStatefulWidget {
  const TransferFundScreen({super.key});

  @override
  ConsumerState<TransferFundScreen> createState() => _TransferFundScreenState();
}

class _TransferFundScreenState extends ConsumerState<TransferFundScreen> with AppContextMixin {
  TransferDirection _currentDirection = TransferDirection.walletToCard;
  double transferAmount = 0.0;

  Future<void> onButtonTap() async {
    if (transferAmount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    final cardRequestState = ref.read(cardRequestServiceProvider);

    if (cardRequestState.value == null || cardRequestState.value!.registrationAccountId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Card details not found. Please create a card first.')),
      );
      return;
    }

    final int accountId = cardRequestState.value!.registrationAccountId!;
    final String lastDigits = cardRequestState.value!.registrationLast4Digits ?? '0000';

    final String apiTransferType = _currentDirection == TransferDirection.walletToCard ? 'WalletToCard' : 'CardToWallet';

    await ref
        .read(fundTransferServiceProvider.notifier)
        .getCardFundTransfer(
          accountId: accountId,
          lastDigits: lastDigits,
          transferType: apiTransferType,
          transferAmount: transferAmount.toString(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final cardRequestState = ref.watch(cardRequestServiceProvider);
    final transferState = ref.watch(fundTransferServiceProvider);

    final String last4 = cardRequestState.value?.registrationLast4Digits ?? '0000';

    /// This will listen when api called
    ref.listen(fundTransferServiceProvider, (previous, next) {
      next.when(
        data: (data) {
          if (data != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Transfer Successful! New Balance: ${data.newBalance}'),
                backgroundColor: Colors.green,
              ),
            );
            if (cardRequestState.value?.registrationAccountId != null) {
              ref.refresh(cardBalanceServiceProvider);
            }
          }
        },
        error: (error, stack) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Transfer Failed: ${error.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        },
        loading: () {},
      );
    });

    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CAppbarBackBtn(title: AppStrings.transferFunds),
          SizedBox(height: c.sizes.height(context) * 0.03),

          Expanded(
            child: CMainContainer(
              padding: EdgeInsets.zero,
              child: SingleChildScrollView(
                padding: c.paddings.all16,
                child: Column(
                  children: [
                    TransferCardWidget(
                      walletValue: 'WC-78452-XAF',
                      cardNumber: '**** _ **** _ **** _ $last4',
                      onDirectionChanged: (direction) {
                        setState(() {
                          _currentDirection = direction;
                        });
                        if (kDebugMode) {
                          print('Direction changed to: $_currentDirection');
                        }
                      },
                    ),
                    SizedBox(height: c.sizes.height(context) * 0.1),

                    AmountValueField(
                      onAmountChanged: (amount) {
                        setState(() {
                          transferAmount = amount;
                        });
                      },
                    ),
                    SizedBox(height: c.sizes.height(context) * 0.16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Available Balance',
                          style: regularStyle.copyWith(
                            color: AppColors.subtitle,
                            fontSize: c.sizes.fontSize14,
                          ),
                        ),
                        Text(
                          '180,500 FCFA',
                          style: boldStyle.copyWith(
                            color: AppColors.black,
                            fontSize: c.sizes.fontSize14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    CButton(
                      isActive: transferAmount > 0 && !transferState.isLoading,
                      btnText: 'Transfer ${transferAmount.toStringAsFixed(2)} FCFA',
                      isLoading: transferState.isLoading,
                      onTap: onButtonTap,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
