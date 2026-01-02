import 'package:json_annotation/json_annotation.dart';

part 'card_fund_transfer_request.g.dart';

@JsonSerializable()
class CardFundTransferRequest {
  @JsonKey(name: 'client_id')
  final String clientId;
  @JsonKey(name: 'client_secret')
  final String clientSecret;
  @JsonKey(name: 'grant_type')
  final String grantType;
  @JsonKey(name: 'account_id')
  final int accountId;
  final String requestId;
  @JsonKey(name: 'lastdigits')
  final String lastDigits;
  final String transferType;
  final String referenceMemo;

  @JsonKey(name: 'transferAmount')
  final String transferAmount;

  CardFundTransferRequest({
    required this.clientId,
    required this.clientSecret,
    required this.grantType,
    required this.accountId,
    required this.requestId,
    required this.lastDigits,
    required this.transferType,
    required this.referenceMemo,
    required this.transferAmount,
  });

  factory CardFundTransferRequest.fromJson(Map<String, dynamic> json) => _$CardFundTransferRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CardFundTransferRequestToJson(this);

  // Optional: Add validation method
  bool isValidTransferAmount() {
    final regex = RegExp(r'^[\+]?[0-9]{1,12}(\.[0-9]{1,2})?$');
    return regex.hasMatch(transferAmount);
  }
}
