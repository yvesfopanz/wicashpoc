import 'package:json_annotation/json_annotation.dart';

part 'card_mobile_phone.g.dart';

@JsonSerializable()
class CardMobilePhone {
  final String countryCode;
  final String number;

  CardMobilePhone({required this.countryCode, required this.number});

  Map<String, dynamic> toJson() => _$CardMobilePhoneToJson(this);

  factory CardMobilePhone.fromJson(Map<String, dynamic> json) => _$CardMobilePhoneFromJson(json);
}
