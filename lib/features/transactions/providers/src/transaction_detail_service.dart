import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

part 'transaction_detail_service.g.dart';

@riverpod
class TransactionDetailService extends _$TransactionDetailService {
  @override
  FutureOr<TransactionDetailResponse?> build() async {
    return null;
  }

  Future<void> getTransactionDetail({
    required int accountId,
    required String transactionId,
  }) async {
    state = AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());
      final String uuid = const Uuid().v4();

      final requestModel = TransactionDetailRequest(
        clientId: EnvConfig.clientId,
        clientSecret: EnvConfig.clientSecret,
        grantType: EnvConfig.grantType,
        accountId: accountId,
        transactionId: transactionId,
        requestId: uuid,
      );

      final username = EnvConfig.username;
      final password = EnvConfig.password;
      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final response = await dio.get(
        'run/mastergetdetailtransaction',
        queryParameters: requestModel.toJson(),
        options: Options(
          contentType: 'application/json-patch+json',
          headers: {
            'Authorization': basicAuth,
          },
          responseType: ResponseType.plain,
        ),
      );

      dynamic responseData = response.data;
      Map<String, dynamic> jsonMap;

      // Handle String vs Map response logic
      if (responseData is String) {
        try {
          jsonMap = jsonDecode(responseData);
        } catch (_) {
          jsonMap = {'error': 'Invalid JSON response', 'details': responseData};
        }
      } else {
        jsonMap = responseData as Map<String, dynamic>;
      }

      if (kDebugMode) {
        print("✅ Dist Balance Response: ${jsonMap.toString()}");
      }

      if (jsonMap.containsKey('error')) {
        throw Exception(jsonMap['error_description'] ?? jsonMap['error']);
      }

      final result = TransactionDetailResponse.fromJson(jsonMap);
      state = AsyncData(result);
    } catch (e, stack) {
      if (kDebugMode) {
        print("❌ Transaction Detail Error: $e");
      }
      state = AsyncError(e, stack);
    }
  }
}
