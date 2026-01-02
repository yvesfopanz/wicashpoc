import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/send_money/send_money.dart';

class YoomeeView extends StatefulWidget {
  const YoomeeView({super.key});

  @override
  State<YoomeeView> createState() => _YoomeeViewState();
}

class _YoomeeViewState extends State<YoomeeView> with AppContextMixin {
  late final TextEditingController amountController;

  @override
  void initState() {
    super.initState();
    amountController = TextEditingController();
  }

  @override
  void dispose() {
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
            final state = ref.watch(sendMoneyProvider);
            final notifier = ref.read(sendMoneyProvider.notifier);

            String formatCurrency(double amount) => '\$${amount.toStringAsFixed(2)}';
            return Column(
              children: [
                ///
                PaySelectBox(
                  child: PaySelectTypeData(iconUrl: AppIcons.card, title: 'YooMee Money Account', subtitle: '**** 5747'),
                ),
                SizedBox(height: c.sizes.height(context) * 0.07),

                ///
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
                    notifier.updateAmount(value as String);
                  },
                ),

                ///
                SizedBox(height: c.sizes.height(context) * 0.07),
                state.sendAmount > 0
                    ? Container(
                        width: c.sizes.width(context),
                        padding: c.paddings.all14,
                        height: c.sizes.height(context) * 0.135,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(c.sizes.radius20),
                          border: Border.all(color: AppColors.lavenderBlue),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: c.sizes.spacing10,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppStrings.amountToSend,
                                  style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize12),
                                ),
                                Text(
                                  formatCurrency(state.sendAmount),
                                  style: regularStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppStrings.transferFee,
                                  style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize12),
                                ),
                                Text(
                                  formatCurrency(state.transferFee),
                                  style: regularStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
                                ),
                              ],
                            ),
                            Divider(color: AppColors.lavenderBlue, thickness: 1.0, height: 1.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppStrings.totalAmount,
                                  style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
                                ),
                                Text(
                                  formatCurrency(state.totalAmount),
                                  style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    : SizedBox(height: c.sizes.height(context) * 0.135),

                ///
                SizedBox(height: c.sizes.height(context) * 0.024),
                CButton(
                  isActive: state.isButtonActive,
                  btnText: 'Send ${state.sendAmount > 0 ? formatCurrency(state.sendAmount) : '\$0.00'}',
                  onTap: state.isButtonActive ? () => notifier.sendMoney(context, state.sendAmount) : null,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
