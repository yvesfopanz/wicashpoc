import 'package:json_annotation/json_annotation.dart';

part 'card_to_card_request.g.dart';

@JsonSerializable()
class CardToCardRequest {
  @JsonKey(name: 'client_id')
  final String clientId;

  @JsonKey(name: 'client_secret')
  final String clientSecret;

  @JsonKey(name: 'grant_type')
  final String grantType;

  @JsonKey(name: 'from_account_id')
  final int fromAccountId;

  @JsonKey(name: 'to_account_id')
  final int toAccountId;

  final String requestId;

  @JsonKey(name: 'to_lastdigits')
  final String toLastDigits;

  @JsonKey(name: 'fromCardReferenceMemo')
  final String referenceMemo;

  final double transferAmount;

  CardToCardRequest({
    required this.clientId,
    required this.clientSecret,
    required this.grantType,
    required this.fromAccountId,
    required this.toAccountId,
    required this.requestId,
    required this.toLastDigits,
    required this.referenceMemo,
    required this.transferAmount,
  });

  factory CardToCardRequest.fromJson(Map<String, dynamic> json) => _$CardToCardRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CardToCardRequestToJson(this);
}
