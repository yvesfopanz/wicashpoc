import 'package:json_annotation/json_annotation.dart';

part 'transaction_detail_response.g.dart';

@JsonSerializable()
class TransactionDetailResponse {
  final int transactionId;
  final String transDescription;
  final String transDate;
  final String transTime;
  final double baseAmount;
  final double runningBalance;
  final double billingAmount;
  final String? billingCurrency;
  final double? transactionAmount;
  final String? transactionCurrency;
  final String? externalReferenceNum;
  final String? referenceInfo;
  final double fees;
  final String? postTime;
  final String? merchantId;
  final String? merchantTerminalId;
  final String? merchantName;
  final String? merchantCity;
  final String? merchantCountryCode;

  TransactionDetailResponse({
    required this.transactionId,
    required this.transDescription,
    required this.transDate,
    required this.transTime,
    required this.baseAmount,
    required this.runningBalance,
    required this.billingAmount,
    this.billingCurrency,
    this.transactionAmount,
    this.transactionCurrency,
    this.externalReferenceNum,
    this.referenceInfo,
    required this.fees,
    this.postTime,
    this.merchantId,
    this.merchantTerminalId,
    this.merchantName,
    this.merchantCity,
    this.merchantCountryCode,
  });

  factory TransactionDetailResponse.fromJson(Map<String, dynamic> json) => _$TransactionDetailResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionDetailResponseToJson(this);
}
