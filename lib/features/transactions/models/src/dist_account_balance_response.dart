import 'package:json_annotation/json_annotation.dart';

part 'dist_account_balance_response.g.dart';

@JsonSerializable()
class DistAccountBalanceResponse {
  final String? subCompany;

  @JsonKey(name: 'Node')
  final String? node;

  final double? currentBalance;
  final String? currency;

  DistAccountBalanceResponse({
    this.subCompany,
    this.node,
    this.currentBalance,
    this.currency,
  });

  factory DistAccountBalanceResponse.fromJson(Map<String, dynamic> json) => _$DistAccountBalanceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DistAccountBalanceResponseToJson(this);
}
