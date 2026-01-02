import 'package:json_annotation/json_annotation.dart';

part 'transaction_detail_request.g.dart';

@JsonSerializable()
class TransactionDetailRequest {
  @JsonKey(name: 'client_id')
  final String clientId;

  @JsonKey(name: "client_secret")
  final String clientSecret;

  @JsonKey(name: "grant_type")
  final String grantType;

  @JsonKey(name: "account_id")
  final int accountId;
  final String transactionId;
  final String requestId;

  TransactionDetailRequest({
    required this.clientId,
    required this.clientSecret,
    required this.grantType,
    required this.accountId,
    required this.transactionId,
    required this.requestId,
  });

  factory TransactionDetailRequest.fromJson(Map<String, dynamic> json) => _$TransactionDetailRequestFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionDetailRequestToJson(this);
}
