import 'package:json_annotation/json_annotation.dart';

part 'physical_card_model.g.dart';

@JsonSerializable()
class PhysicalCardModel {
  final String accountId;
  final double balance;

  @JsonKey(defaultValue: 'gold')
  final String cardType;

  @JsonKey(defaultValue: 'XAF')
  final String currencyCode;

  PhysicalCardModel({
    required this.accountId,
    required this.balance,
    this.cardType = 'gold',
    this.currencyCode = 'XAF',
  });

  factory PhysicalCardModel.fromJson(Map<String, dynamic> json) => _$PhysicalCardModelFromJson(json);

  Map<String, dynamic> toJson() => _$PhysicalCardModelToJson(this);
}
