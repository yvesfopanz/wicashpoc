import 'package:json_annotation/json_annotation.dart';

part 'update_status_response.g.dart';

@JsonSerializable()
class UpdateStatusResponse {
  final int? code;
  final dynamic body;

  final String? error;
  @JsonKey(name: 'error_description')
  final dynamic errorDescription;

  final String? errorCode;
  @JsonKey(name: 'class')
  final String? errorClass;

  UpdateStatusResponse({
    this.code,
    this.body,
    this.error,
    this.errorDescription,
    this.errorCode,
    this.errorClass,
  });

  factory UpdateStatusResponse.fromJson(Map<String, dynamic> json) => _$UpdateStatusResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateStatusResponseToJson(this);
}
