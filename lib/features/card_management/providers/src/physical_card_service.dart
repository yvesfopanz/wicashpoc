import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';

part 'physical_card_service.g.dart';

@Riverpod(keepAlive: true)
class PhysicalCardService extends _$PhysicalCardService {
  @override
  FutureOr<void> build() {}

  /// Returns the balance if successful
  Future<double> checkAndLinkCard(String accountId) async {
    state = const AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());
      final String uuid = const Uuid().v4();

      final username = EnvConfig.username;
      final password = EnvConfig.password;
      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final Map<String, dynamic> body = {
        'client_id': EnvConfig.clientId,
        'client_secret': EnvConfig.clientSecret,
        'grant_type': 'rest_partnership',
        'requestId': uuid,
      };

      final response = await dio.post(
        'run/mastercardbalance/$accountId',
        data: body,
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: {'Authorization': basicAuth},
          responseType: ResponseType.plain,
        ),
      );

      dynamic responseData = response.data;
      Map<String, dynamic> jsonMap;

      if (responseData is String) {
        try {
          jsonMap = jsonDecode(responseData);
        } catch (_) {
          jsonMap = {'error': 'Invalid JSON', 'details': responseData};
        }
      } else {
        jsonMap = responseData as Map<String, dynamic>;
      }

      if (kDebugMode) {
        print("✅ Physical Card Response: $jsonMap");
      }

      if (jsonMap.containsKey('balance')) {
        final balance = double.tryParse(jsonMap['balance'].toString()) ?? 0.0;
        return balance;
      } else if (jsonMap.containsKey('error')) {
        throw Exception(jsonMap['error_description'] ?? jsonMap['error'] ?? "Unknown Error");
      }

      throw Exception("Invalid response format: Balance not found");
    } catch (e, stack) {
      if (kDebugMode) print("Physical Service Error: $e");
      state = AsyncError(e, stack);
      rethrow;
    } finally {
      state = const AsyncData(null);
    }
  }
}
