import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/send_money/send_money.dart';

class GimacpayView extends StatefulWidget {
  const GimacpayView({super.key});

  @override
  State<GimacpayView> createState() => _GimacpayViewState();
}

class _GimacpayViewState extends State<GimacpayView> with AppContextMixin {
  final TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: c.paddings.h16V20,
        child: Consumer(
          builder: (_, ref, _) {
            final state = ref.watch(sendMoneyProvider);
            final notifier = ref.read(sendMoneyProvider.notifier);
            return Column(
              children: [
                PaySelectBox(
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: c.paddings.all12,
                        child: PaySelectTypeData(
                          iconUrl: AppIcons.user,
                          title: 'Account name',
                          subtitle: 'Yves Fopa Account',
                        ),
                      ),

                      Divider(color: AppColors.lavenderBlue, thickness: 1.0, height: 1.0),

                      Padding(
                        padding: c.paddings.all12,
                        child: PaySelectTypeData(
                          iconUrl: AppIcons.institute,
                          title: 'Financial Institution',
                          subtitle: 'BCI Mobile Congo Brazzaville',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: c.sizes.height(context) * 0.06),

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
                SizedBox(height: c.sizes.height(context) * 0.06),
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
                                  state.sendAmount > 0 ? '\$${(state.sendAmount).toStringAsFixed(2)}' : '\$0.00',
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
                                  '\$${(state.transferFee).toStringAsFixed(2)}',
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
                                  '\$${(state.sendAmount + state.transferFee).toStringAsFixed(2)}',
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
                  isActive: state.sendAmount > 0,
                  btnText: 'Send ${(state.sendAmount > 0 ? '\$${(state.sendAmount).toStringAsFixed(2)}' : '\$0.00')}',
                  onTap: state.sendAmount > 0 ? () => notifier.sendMoney(context, state.sendAmount) : null,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
