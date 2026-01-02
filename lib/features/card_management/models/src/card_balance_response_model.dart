import 'package:json_annotation/json_annotation.dart';

part 'card_balance_response_model.g.dart';

@JsonSerializable()
class CardBalanceResponseModel {
  @JsonKey(name: 'Seeker')
  final String? seeker;

  final String? accountNumber;

  final double? balance;

  final String? currencyCode;

  final String? error;

  @JsonKey(name: 'error_description')
  final dynamic errorDescription;

  CardBalanceResponseModel({
    this.seeker,
    this.accountNumber,
    this.balance,
    this.currencyCode,
    this.error,
    this.errorDescription,
  });

  factory CardBalanceResponseModel.fromJson(Map<String, dynamic> json) => _$CardBalanceResponseModelFromJson(json);
}
