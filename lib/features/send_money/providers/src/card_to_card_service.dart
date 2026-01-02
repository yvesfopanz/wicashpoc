import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/send_money/send_money.dart';

part 'card_to_card_service.g.dart';

@riverpod
class CardToCardService extends _$CardToCardService {
  @override
  FutureOr<CardToCardResponse?> build() {
    return null;
  }

  Future<void> transferFunds({
    required int senderAccountId,
    required int receiverAccountId,
    required String receiverLastDigits,
    required double amount,
  }) async {
    state = const AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());
      final String uuid = const Uuid().v4();

      final requestModel = CardToCardRequest(
        clientId: EnvConfig.clientId,
        clientSecret: EnvConfig.clientSecret,
        grantType: 'rest_direct',

        fromAccountId: senderAccountId,
        toAccountId: receiverAccountId,

        requestId: uuid,
        toLastDigits: receiverLastDigits,
        referenceMemo: 'TEST C2C',
        transferAmount: amount,
      );

      final username = EnvConfig.username;
      final password = EnvConfig.password;
      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final response = await dio.post(
        'run/mastercardtocard',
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
        try {
          jsonMap = jsonDecode(responseData);
        } catch (_) {
          jsonMap = {'error': 'Invalid JSON response', 'details': responseData};
        }
      } else {
        jsonMap = responseData as Map<String, dynamic>;
      }

      if (kDebugMode) {
        print("✅ Card-to-Card Response: ${jsonMap.toString()}");
      }

      if (jsonMap.containsKey('error')) {
        throw Exception(jsonMap['error_description'] ?? jsonMap['error']);
      }

      final result = CardToCardResponse.fromJson(jsonMap);
      state = AsyncData(result);
    } catch (e, stack) {
      if (kDebugMode) {
        print("❌ Card-to-Card Error: $e");
      }
      state = AsyncError(e, stack);
    }
  }
}
