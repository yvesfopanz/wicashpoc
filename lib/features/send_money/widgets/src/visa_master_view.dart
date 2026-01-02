import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/send_money/send_money.dart';

class VisaMasterView extends StatefulWidget {
  const VisaMasterView({super.key});

  @override
  State<VisaMasterView> createState() => _VisaMasterViewState();
}

class _VisaMasterViewState extends State<VisaMasterView> with AppContextMixin {
  late TextEditingController accountIdController;
  late TextEditingController last4digitController;
  late TextEditingController amountController;

  @override
  void initState() {
    accountIdController = TextEditingController();
    last4digitController = TextEditingController();
    amountController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    accountIdController.dispose();
    last4digitController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: c.paddings.h16V20,
        child: Consumer(
          builder: (_, ref, _) {
            // Existing Provider for UI State (Amount)
            final state = ref.watch(sendMoneyProvider);
            final notifier = ref.read(sendMoneyProvider.notifier);

            //  Card Provider for Sender Details
            final cardState = ref.watch(cardRequestServiceProvider);
            final senderLast4Digits = cardState.value?.registrationLast4Digits;

            // New API Service for Transfer Logic
            final transferService = ref.watch(cardToCardServiceProvider);

            // Listener for API Response
            ref.listen(cardToCardServiceProvider, (prev, next) {
              next.when(
                data: (data) {
                  if (data?.status == 'SUCCESS') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Transfer Successful! TxID: ${data?.transactionId}'),
                        backgroundColor: Colors.green,
                      ),
                    );

                    // Reset UI
                    accountIdController.clear();
                    last4digitController.clear();
                    amountController.clear();
                    notifier.updateAmount('0');

                    // Refresh Balance
                    if (cardState.value?.registrationAccountId != null) {
                      ref.refresh(cardBalanceServiceProvider);
                    }
                  }
                },
                error: (e, s) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Transfer Failed: ${e.toString()}'),
                      backgroundColor: Colors.red,
                    ),
                  );
                },
                loading: () {},
              );
            });

            return Column(
              children: [
                /// Sender Card Info
                PaySelectBox(
                  child: PaySelectTypeData(
                    iconUrl: AppIcons.card,
                    title: 'From Card Number',
                    subtitle: '**** _ **** _ **** _ ${senderLast4Digits ?? '0000'}',
                  ),
                ),

                /// Receiver Account ID
                SizedBox(height: c.sizes.height(context) * 0.02),
                TextFieldWithTitle(
                  title: 'Recipient Account Id',
                  controller: accountIdController,
                  hintText: 'Enter Recipient Account ID',
                  keyboardType: TextInputType.number,
                  onChanged: (val) {
                    setState(() {});
                  },
                ),

                /// Receiver Last 4 Digits
                SizedBox(height: c.sizes.height(context) * 0.02),
                TextFieldWithTitle(
                  title: 'Recipient Card Last Digit',
                  controller: last4digitController,
                  hintText: 'Enter Recipient Card Last 4 Digit',
                  keyboardType: TextInputType.number,
                  onChanged: (val) {
                    setState(() {});
                  },
                ),

                SizedBox(height: c.sizes.height(context) * 0.07),

                /// Amount Input
                Center(
                  child: Text(
                    AppStrings.enterAmountToSend,
                    style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize10),
                  ),
                ),
                SizedBox(height: c.sizes.spacing12),
                CCurrencyInputField(
                  controller: amountController,
                  onValueChanged: (value) {
                    notifier.updateAmount(value.toString());
                  },
                ),

                /// Totals Display
                SizedBox(height: c.sizes.height(context) * 0.07),
                state.sendAmount > 0
                    ? AmountToSendBox(
                        amountToSend: '\$${(state.sendAmount).toStringAsFixed(2)}',
                        transferFee: '\$${(state.transferFee).toStringAsFixed(2)}',
                        totalAmount: '\$${(state.sendAmount + state.transferFee).toStringAsFixed(2)}',
                      )
                    : SizedBox(height: c.sizes.height(context) * 0.135),

                SizedBox(height: c.sizes.height(context) * 0.024),

                /// Action Button
                CButton(
                  isActive:
                      state.sendAmount > 0 &&
                      accountIdController.text.isNotEmpty &&
                      last4digitController.text.length == 4 &&
                      !transferService.isLoading,

                  isLoading: transferService.isLoading,

                  btnText: 'Send ${state.sendAmount > 0 ? '\$${state.sendAmount.toStringAsFixed(2)}' : ''}',

                  onTap: () {
                    if (cardState.value?.registrationAccountId == null) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Sender card not found")));
                      return;
                    }

                    ref
                        .read(cardToCardServiceProvider.notifier)
                        .transferFunds(
                          senderAccountId: cardState.value!.registrationAccountId!,
                          receiverAccountId: int.parse(accountIdController.text.trim()),
                          receiverLastDigits: last4digitController.text.trim(),
                          amount: state.sendAmount,
                        );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
