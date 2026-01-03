import 'package:wi_cash/features/transactions/transactions.dart';

class CardsModel {
  final String logoUrl;
  final String cardType;
  final String amount;
  final String cardNumber;
  final CardType type;

  CardsModel({
    required this.logoUrl,
    required this.cardType,
    required this.amount,
    required this.cardNumber,
    required this.type,
  });
}
