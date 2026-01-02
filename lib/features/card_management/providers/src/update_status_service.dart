import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

part 'update_status_service.g.dart';

@riverpod
class UpdateStatusService extends _$UpdateStatusService {
  @override
  FutureOr<UpdateStatusResponse?> build() {
    return null;
  }

  /// Updates the status of the virtual card.
  ///
  /// [newCardStatus] allowed values:
  /// - 'LostOrStolen' : Card is Lost or Stolen (closed)
  /// - 'Inactive' : Card is inactive (can be temporary)
  /// - 'Deactivated' : Card is deactivated permanently
  Future<void> updateStatus({
    required int accountId,
    required String lastDigits,
    required String mobilePhoneNumber,
    required String newCardStatus,
  }) async {
    state = const AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());
      final String uuid = const Uuid().v4();

      final requestBody = UpdateStatusRequest(
        clientId: EnvConfig.clientId,
        clientSecret: EnvConfig.clientSecret,
        grantType: EnvConfig.grantType,
        accountId: accountId.toString(),
        requestId: uuid,
        lastdigits: lastDigits,
        mobilePhoneNumber: mobilePhoneNumber,
        newCardStatus: newCardStatus,
      );

      final username = EnvConfig.username;
      final password = EnvConfig.password;
      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final response = await dio.post(
        'run/masterstatusupdate',
        data: requestBody.toJson(),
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
        print("✅ Status Update Response: ${jsonMap.toString()}");
      }

      final result = UpdateStatusResponse.fromJson(jsonMap);

      if (result.code == 200) {
        state = AsyncData(result);
      } else {
        state = AsyncData(result);
      }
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

        state = AsyncData(UpdateStatusResponse.fromJson(errorMap));
      } else {
        state = AsyncError(e, stack);
      }
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}
