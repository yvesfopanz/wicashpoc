import 'package:json_annotation/json_annotation.dart';

part 'pci_info_response.g.dart';

@JsonSerializable()
class PCIInfoResponse {
  @JsonKey(name: "Seeker")
  final String seeker;

  final String pan;
  final String name;
  @JsonKey(name: "expireDate")
  final String expiryDate;
  final String expireDateCardFormat;
  final String cvv;
  final String cardStatus;

  PCIInfoResponse({
    required this.seeker,
    required this.pan,
    required this.name,
    required this.expiryDate,
    required this.expireDateCardFormat,
    required this.cvv,
    required this.cardStatus,
  });

  factory PCIInfoResponse.fromJson(Map<String, dynamic> json) => _$PCIInfoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PCIInfoResponseToJson(this);
}
