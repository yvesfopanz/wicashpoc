import 'package:json_annotation/json_annotation.dart';

part 'card_to_card_response.g.dart';

@JsonSerializable()
class CardToCardResponse {
  @JsonKey(name: "Seeker")
  final String? seeker;

  @JsonKey(name: "Operation")
  final String? operation;

  @JsonKey(name: "FromAccount")
  final String? fromAccount;

  @JsonKey(name: "ToAccount")
  final String? toAccount;

  final String? status;
  final int? transactionId;

  // Error handling fields
  final String? error;
  @JsonKey(name: 'error_description')
  final String? errorDescription;

  CardToCardResponse({
    this.seeker,
    this.operation,
    this.fromAccount,
    this.toAccount,
    this.status,
    this.transactionId,
    this.error,
    this.errorDescription,
  });

  factory CardToCardResponse.fromJson(Map<String, dynamic> json) => _$CardToCardResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CardToCardResponseToJson(this);
}
