import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

part 'card_balance_service.g.dart';

@Riverpod(keepAlive: true)
class CardBalanceService extends _$CardBalanceService {
  @override
  FutureOr<CardBalanceResponseModel?> build() async {
    return null;
  }

  Future<void> getCardBalance({required int accountId}) async {
    state = const AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());

      final String uuid = const Uuid().v4();

      final requestModel = CardBalanceRequestModel(
        clientId: EnvConfig.clientId,
        clientSecret: EnvConfig.clientSecret,
        grantType: EnvConfig.grantType,
        accountId: accountId,
        requestId: uuid,
      );

      final username = EnvConfig.username, password = EnvConfig.password;

      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final response = await dio.post(
        'run/mastergetbalance',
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
        print("✅ BALANCE SUCCESS: ${jsonMap.toString()}");
      }

      final result = CardBalanceResponseModel.fromJson(jsonMap);
      state = AsyncData(result);
    } on DioException catch (e, stack) {
      if (e.response != null && e.response!.data != null) {
        dynamic errorData = e.response!.data;
        Map<String, dynamic> errorMap;

        if (errorData is String) {
          try {
            errorMap = jsonDecode(errorData);
          } catch (_) {
            errorMap = {'error': errorData};
          }
        } else {
          errorMap = errorData as Map<String, dynamic>;
        }

        if (kDebugMode) {
          print("❌ API Error: $errorMap");
        }

        state = AsyncData(CardBalanceResponseModel.fromJson(errorMap));
      } else {
        state = AsyncError(e, stack);
      }
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}
