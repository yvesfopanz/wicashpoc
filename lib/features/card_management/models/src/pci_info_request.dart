import 'package:json_annotation/json_annotation.dart';

part 'pci_info_request.g.dart';

@JsonSerializable()
class PCIInfoRequest {
  @JsonKey(name: 'client_id')
  final String clientId;

  @JsonKey(name: 'client_secret')
  final String clientSecret;

  @JsonKey(name: 'grant_type')
  final String grantType;

  @JsonKey(name: 'account_id')
  final String accountId;

  final String lastdigits;
  final String requestId;
  final String cardHash;

  PCIInfoRequest({
    required this.clientId,
    required this.clientSecret,
    required this.grantType,
    required this.accountId,
    required this.lastdigits,
    required this.requestId,
    required this.cardHash,
  });

  factory PCIInfoRequest.fromJson(Map<String, dynamic> json) => _$PCIInfoRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PCIInfoRequestToJson(this);
}
