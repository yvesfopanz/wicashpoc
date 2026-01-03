import 'package:wi_cash/features/card_management/card_management.dart';

class CardAuthException implements Exception {
  final String message;

  CardAuthException(this.message);
}

class CardServerException implements Exception {
  final String message;

  CardServerException(this.message);
}

class CardBusinessException implements Exception {
  final String message;

  CardBusinessException(this.message);
}

sealed class CardBalanceResult {
  const CardBalanceResult();

  factory CardBalanceResult.success(CardBalanceResponseModel data) = CardBalanceSuccess;

  factory CardBalanceResult.failure(String message) = CardBalanceFailure;
}

class CardBalanceSuccess extends CardBalanceResult {
  const CardBalanceSuccess(this.data);

  final CardBalanceResponseModel data;
}

class CardBalanceFailure extends CardBalanceResult {
  const CardBalanceFailure(this.message);

  final String message;
}
