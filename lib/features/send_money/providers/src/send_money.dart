import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/send_money/send_money.dart';

part 'send_money.g.dart';

@riverpod
class SendMoney extends _$SendMoney {
  List<Country> get countries => availableCountries;

  @override
  SendMoneyState build() {
    return SendMoneyState();
  }

  void selectedItem(int index) {
    state = state.copyWith(selectedIndex: index);
  }

  void selectCountry(Country country) {
    state = state.copyWith(selectedCountry: country);
  }

  void selectResidenceCountry(Country country) {
    state = state.copyWith(selectedResidenceCountry: country);
  }

  void onTabSelected(int index) {
    state = state.copyWith(currentTabIndex: index);
  }

  void updateAmount(String value) {
    if (value.isNotEmpty) {
      try {
        final amount = double.parse(value);
        state = state.copyWith(sendAmount: amount);
      } catch (e) {
        state = state.copyWith(sendAmount: 0.0);
      }
    } else {
      state = state.copyWith(sendAmount: 0.0);
    }
  }

  void updateTransferFee(double fee) {
    state = state.copyWith(transferFee: fee);
  }

  void sendMoney(BuildContext context, double sendAmount) {
    if (sendAmount > 0) {
      debugPrint('Sending \$$sendAmount');
      showDialog(
        context: context,
        builder: (context) {
          return PaymentDialog();
        },
      );
    }
  }
}
