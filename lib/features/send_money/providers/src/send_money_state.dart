import 'package:wi_cash/core/core.dart';

class SendMoneyState {
  final int selectedIndex;
  final Country? selectedCountry;
  final Country? selectedResidenceCountry;
  final int currentTabIndex;
  final double sendAmount;
  final double transferFee;

  SendMoneyState({
    this.selectedIndex = -1,
    this.selectedCountry,
    this.selectedResidenceCountry,
    this.currentTabIndex = 0,
    this.sendAmount = 0.0,
    this.transferFee = 2.99,
  });

  double get totalAmount => sendAmount + transferFee;
  bool get isButtonActive => sendAmount > 0;

  SendMoneyState copyWith({
    int? selectedIndex,
    Country? selectedCountry,
    Country? selectedResidenceCountry,
    int? currentTabIndex,
    double? sendAmount,
    double? transferFee,
  }) {
    return SendMoneyState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedResidenceCountry: selectedResidenceCountry ?? this.selectedResidenceCountry,
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      sendAmount: sendAmount ?? this.sendAmount,
      transferFee: transferFee ?? this.transferFee,
    );
  }
}
