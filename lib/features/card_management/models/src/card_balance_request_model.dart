import 'package:json_annotation/json_annotation.dart';

part 'card_balance_request_model.g.dart';

@JsonSerializable()
class CardBalanceRequestModel {
  @JsonKey(name: 'client_id')
  final String clientId;

  @JsonKey(name: 'client_secret')
  final String clientSecret;

  @JsonKey(name: 'grant_type')
  final String grantType;

  @JsonKey(name: 'account_id')
  final int accountId;

  final String requestId;

  CardBalanceRequestModel({
    required this.clientId,
    required this.clientSecret,
    required this.grantType,
    required this.accountId,
    required this.requestId,
  });

  Map<String, dynamic> toJson() => _$CardBalanceRequestModelToJson(this);
}
