import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

part 'account_balance_service.g.dart';

@riverpod
class AccountBalanceService extends _$AccountBalanceService {
  @override
  FutureOr<DistAccountBalanceResponse?> build() async {
    return null;
  }

  Future<void> getDistBalance() async {
    state = const AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());
      final String uuid = const Uuid().v4();

      final requestModel = DistAccountBalance(
        clientId: EnvConfig.clientId,
        clientSecret: EnvConfig.clientSecret,
        grantType: EnvConfig.grantType,
        requestId: uuid,
      );

      final username = EnvConfig.username;
      final password = EnvConfig.password;
      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final response = await dio.get(
        'run/mastergetdistbalance',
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

      final result = DistAccountBalanceResponse.fromJson(jsonMap);
      state = AsyncData(result);
    } catch (e, stack) {
      if (kDebugMode) {
        print("❌ Dist Balance Error: $e");
      }
      state = AsyncError(e, stack);
    }
  }
}
