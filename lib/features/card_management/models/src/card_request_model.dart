import 'package:json_annotation/json_annotation.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

part 'card_request_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CardRequestModel {
  @JsonKey(name: 'client_id')
  final String clientId;

  @JsonKey(name: 'client_secret')
  final String clientSecret;

  @JsonKey(name: 'grant_type')
  final String grantType;

  final String requestId;
  final String firstName;
  final String lastName;
  final String preferredName;
  final String address1;
  final String city;
  final String country;
  final String stateRegion;
  final String? postalCode;
  final String birthDate;
  final int idType;
  final String idValue;
  @JsonKey(name: 'mobilePhoneNumber')
  final CardMobilePhone cardMobilePhone;
  final String emailAddress;

  CardRequestModel({
    required this.clientId,
    required this.clientSecret,
    this.grantType = 'rest_direct',
    required this.requestId,
    required this.firstName,
    required this.lastName,
    required this.preferredName,
    required this.address1,
    required this.city,
    required this.country,
    required this.stateRegion,
    this.postalCode,
    required this.birthDate,
    required this.idType,
    required this.idValue,
    required this.cardMobilePhone,
    required this.emailAddress,
  });

  Map<String, dynamic> toJson() => _$CardRequestModelToJson(this);
}
