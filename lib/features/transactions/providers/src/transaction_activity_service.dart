import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

part 'transaction_activity_service.g.dart';

@riverpod
class TransactionActivityService extends _$TransactionActivityService {
  @override
  FutureOr<TransactionActivityResponse?> build() async {
    return null;
  }

  /// Fetch transaction history
  /// [startDate] format: DD-MM-YYYY
  /// [endDate] format: DD-MM-YYYY
  Future<void> getTransactionHistory({
    required int accountId,
    required String startDate,
    required String endDate,
    int numberOfTrans = 100,
  }) async {
    state = const AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());
      final String uuid = const Uuid().v4();

      final requestModel = TransactionActivityRequest(
        clientId: EnvConfig.clientId,
        clientSecret: EnvConfig.clientSecret,
        grantType: EnvConfig.grantType,
        accountId: accountId,
        startDate: startDate,
        endDate: endDate,
        numberOfTrans: numberOfTrans.toString(),
        requestId: uuid,
      );

      final username = EnvConfig.username;
      final password = EnvConfig.password;
      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final response = await dio.get(
        'run/mastergetalltransactions',
        // ✅ GET Request uses queryParameters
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
        print("✅ Transaction History Response: ${jsonMap.toString()}");
      }

      if (jsonMap.containsKey('error')) {
        throw Exception(jsonMap['error_description'] ?? jsonMap['error']);
      }

      final result = TransactionActivityResponse.fromJson(jsonMap);
      state = AsyncData(result);
    } catch (e, stack) {
      if (kDebugMode) {
        print("❌ Transaction History Error: $e");
      }
      state = AsyncError(e, stack);
    }
  }
}
