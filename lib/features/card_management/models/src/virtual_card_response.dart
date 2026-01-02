import 'package:json_annotation/json_annotation.dart';

part 'virtual_card_response.g.dart';

@JsonSerializable()
class VirtualCardResponse {
  @JsonKey(name: 'Seeker')
  final String? seeker;
  @JsonKey(name: 'Operation')
  final String? operation;
  @JsonKey(name: 'Status')
  final String? status;
  final int? registrationAccountId;
  final String? registrationLast4Digits;

  final String? error;
  @JsonKey(name: 'error_description')
  final dynamic errorDescription;

  VirtualCardResponse({
    this.seeker,
    this.operation,
    this.status,
    this.registrationAccountId,
    this.registrationLast4Digits,
    this.error,
    this.errorDescription,
  });

  factory VirtualCardResponse.fromJson(Map<String, dynamic> json) => _$VirtualCardResponseFromJson(json);
}
