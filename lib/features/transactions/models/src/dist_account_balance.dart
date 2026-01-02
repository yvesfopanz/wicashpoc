import 'package:json_annotation/json_annotation.dart';

part 'dist_account_balance.g.dart';

@JsonSerializable()
class DistAccountBalance {
  @JsonKey(name: 'client_id')
  final String clientId;

  @JsonKey(name: 'client_secret')
  final String clientSecret;

  @JsonKey(name: 'grant_type')
  final String grantType;

  final String requestId;

  DistAccountBalance({
    required this.clientId,
    required this.clientSecret,
    required this.grantType,
    required this.requestId,
  });

  factory DistAccountBalance.fromJson(Map<String, dynamic> json) => _$DistAccountBalanceFromJson(json);

  Map<String, dynamic> toJson() => _$DistAccountBalanceToJson(this);
}
