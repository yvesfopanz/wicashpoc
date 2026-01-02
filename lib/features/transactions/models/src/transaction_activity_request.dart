import 'package:json_annotation/json_annotation.dart';

part 'transaction_activity_request.g.dart';

@JsonSerializable()
class TransactionActivityRequest {
  @JsonKey(name: 'client_id')
  final String clientId;

  @JsonKey(name: 'client_secret')
  final String clientSecret;

  @JsonKey(name: 'grant_type')
  final String grantType;

  // Keeping as String for query param safety, though doc says integer
  @JsonKey(name: 'account_id')
  final int accountId;

  final String startDate;
  final String endDate;

  @JsonKey(name: 'NumberOfTrans')
  final String numberOfTrans;

  final String requestId;

  TransactionActivityRequest({
    required this.clientId,
    required this.clientSecret,
    required this.grantType,
    required this.accountId,
    required this.startDate,
    required this.endDate,
    required this.numberOfTrans,
    required this.requestId,
  });

  factory TransactionActivityRequest.fromJson(Map<String, dynamic> json) => _$TransactionActivityRequestFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionActivityRequestToJson(this);
}
