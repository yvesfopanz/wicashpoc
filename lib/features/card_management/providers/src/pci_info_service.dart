import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

part 'pci_info_service.g.dart';

@Riverpod(keepAlive: true)
class PciInfoService extends _$PciInfoService {
  @override
  FutureOr<PCIInfoResponse?> build() async {
    return null;
  }

  Future<void> getPCIInfo({required int accountId, required String lastdigits}) async {
    state = const AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());

      final String uuid = const Uuid().v4();
      final String cardHash = uuid.replaceAll('-', '');

      final requestModel = PCIInfoRequest(
        clientId: EnvConfig.clientId,
        clientSecret: EnvConfig.clientSecret,
        grantType: EnvConfig.grantType,
        accountId: accountId.toString(),
        lastdigits: lastdigits,
        requestId: uuid,
        cardHash: cardHash,
      );

      final username = EnvConfig.username, password = EnvConfig.password;
      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final response = await dio.post(
        'run/masterpcirequest',
        data: requestModel.toJson(),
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
        jsonMap = jsonDecode(responseData);
      } else {
        jsonMap = responseData as Map<String, dynamic>;
      }

      if (kDebugMode) {
        print("✅ Fund Transfer SUCCESS: ${jsonMap.toString()}");
      }

      if (jsonMap.containsKey('error')) {
        throw Exception(jsonMap['error_description'] ?? jsonMap['error']);
      }

      final result = PCIInfoResponse.fromJson(jsonMap);
      state = AsyncData(result);
    } catch (e, stack) {
      if (kDebugMode) {
        print("❌ PCI API Error: $e");
      }
      state = AsyncError(e, stack);
    }
  }
}
