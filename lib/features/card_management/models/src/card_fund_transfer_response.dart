import 'package:json_annotation/json_annotation.dart';

part 'card_fund_transfer_response.g.dart';

@JsonSerializable()
class CardFundTransferResponse {
  @JsonKey(name: 'Seeker')
  final String? seeker;

  final String? accountNumber;

  final int? transactionId;

  final double? newBalance;

  CardFundTransferResponse({
    this.seeker,
    this.accountNumber,
    this.transactionId,
    this.newBalance,
  });

  factory CardFundTransferResponse.fromJson(Map<String, dynamic> json) => _$CardFundTransferResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CardFundTransferResponseToJson(this);
}
