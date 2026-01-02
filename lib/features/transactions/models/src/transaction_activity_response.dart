import 'package:json_annotation/json_annotation.dart';

part 'transaction_activity_response.g.dart';

@JsonSerializable()
class TransactionActivityResponse {
  final List<TransactionActivityItem>? transactionActivities;

  TransactionActivityResponse({this.transactionActivities});

  factory TransactionActivityResponse.fromJson(Map<String, dynamic> json) => _$TransactionActivityResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionActivityResponseToJson(this);
}

@JsonSerializable()
class TransactionActivityItem {
  final int? transactionId;
  final String? transactionDate;
  final String? transactionTime;
  final String? transactionTimeHH24;
  final double? baseAmount;
  final double? fee;
  final double? totalAmount;
  final double? runningBalance;
  final String? transactionDesc;
  final String? referenceInformation;
  final String? merchantCountry;
  final ExtendedInformation? extendedInformation;

  TransactionActivityItem({
    this.transactionId,
    this.transactionDate,
    this.transactionTime,
    this.transactionTimeHH24,
    this.baseAmount,
    this.fee,
    this.totalAmount,
    this.runningBalance,
    this.transactionDesc,
    this.referenceInformation,
    this.merchantCountry,
    this.extendedInformation,
  });

  factory TransactionActivityItem.fromJson(Map<String, dynamic> json) => _$TransactionActivityItemFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionActivityItemToJson(this);
}

@JsonSerializable()
class ExtendedInformation {
  final String? terminalID;
  final int? acquirerBin;
  final String? merchantName;
  final String? merchantID;
  final int? mccCode;
  final String? merchantCity;
  final int? posEntryCode;
  final int? cardholderIdMethod;
  final String? externalReferenceNumber;
  final double? currencyMarkupPercent;
  final String? baseIIStatus;

  final double? transCurrencyCode;

  final double? cashbackTransAmount;
  final double? cashbackBillingAmount;
  final double? partialTransAmount;
  final double? partialBillingAmount;

  ExtendedInformation({
    this.terminalID,
    this.acquirerBin,
    this.merchantName,
    this.merchantID,
    this.mccCode,
    this.merchantCity,
    this.posEntryCode,
    this.cardholderIdMethod,
    this.externalReferenceNumber,
    this.currencyMarkupPercent,
    this.baseIIStatus,
    this.transCurrencyCode,
    this.cashbackTransAmount,
    this.cashbackBillingAmount,
    this.partialTransAmount,
    this.partialBillingAmount,
  });

  factory ExtendedInformation.fromJson(Map<String, dynamic> json) => _$ExtendedInformationFromJson(json);

  Map<String, dynamic> toJson() => _$ExtendedInformationToJson(this);
}
