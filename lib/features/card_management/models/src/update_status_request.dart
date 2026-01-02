import 'package:json_annotation/json_annotation.dart';

part 'update_status_request.g.dart';

@JsonSerializable()
class UpdateStatusRequest {
  @JsonKey(name: 'client_id')
  final String clientId;

  @JsonKey(name: 'client_secret')
  final String clientSecret;

  @JsonKey(name: 'grant_type')
  final String grantType;

  @JsonKey(name: 'account_id')
  final String accountId;

  final String requestId;
  final String lastdigits;
  final String mobilePhoneNumber;
  final String newCardStatus;

  UpdateStatusRequest({
    required this.clientId,
    required this.clientSecret,
    required this.grantType,
    required this.accountId,
    required this.requestId,
    required this.lastdigits,
    required this.mobilePhoneNumber,
    required this.newCardStatus,
  });

  factory UpdateStatusRequest.fromJson(Map<String, dynamic> json) => _$UpdateStatusRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateStatusRequestToJson(this);
}
