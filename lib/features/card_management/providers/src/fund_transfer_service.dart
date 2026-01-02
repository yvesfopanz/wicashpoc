import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

part 'fund_transfer_service.g.dart';

@riverpod
class FundTransferService extends _$FundTransferService {
  @override
  Future<CardFundTransferResponse?> build() async {
    return null;
  }

  Future<void> getCardFundTransfer({
    required int accountId,
    required String lastDigits,
    required String transferType,
    required String transferAmount,
  }) async {
    state = const AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());

      final String uuid = const Uuid().v4();

      final requestModel = CardFundTransferRequest(
        clientId: EnvConfig.clientId,
        clientSecret: EnvConfig.clientSecret,
        grantType: EnvConfig.grantType,
        accountId: accountId,
        requestId: uuid,
        lastDigits: lastDigits,
        transferType: transferType,
        referenceMemo: 'This is the reference memo',
        transferAmount: transferAmount,
      );
      final username = EnvConfig.username, password = EnvConfig.password;
      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final response = await dio.post(
        'run/masterfundtransfer',
        data: requestModel.toJson(),
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: {
            'Authorization': basicAuth,
          },
          responseType: ResponseType.plain,
        ),
      );

      dynamic responseData = response.data;
      Map<String, dynamic> jsonMap;

      if (responseData is String) {
        jsonMap = jsonDecode(responseData);
      } else {
        jsonMap = responseData as Map<String, dynamic>;
      }

      if (kDebugMode) {
        print("✅ Fund Transfer SUCCESS: ${jsonMap.toString()}");
      }

      final result = CardFundTransferResponse.fromJson(jsonMap);
      state = AsyncData(result);
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}
