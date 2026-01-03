import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

class CardBalanceRepository {
  final Dio _dio;

  CardBalanceRepository(this._dio);

  Future<CardBalanceResponseModel> fetchBalance({required int accountId}) async {
    final String uuid = const Uuid().v4();

    final requestModel = CardBalanceRequestModel(
      clientId: EnvConfig.clientId,
      clientSecret: EnvConfig.clientSecret,
      grantType: EnvConfig.grantType,
      accountId: accountId,
      requestId: uuid,
    );

    final username = EnvConfig.username;
    final password = EnvConfig.password;
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

    try {
      final response = await _dio.post(
        'run/mastergetbalance',
        data: requestModel.toJson(),
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: {'Authorization': basicAuth},
          responseType: ResponseType.plain,
        ),
      );

      final data = _parseResponse(response.data);

      if (data.containsKey('error') || data.containsKey('errorCode')) {
        throw CardBusinessException(data['error_description'] ?? data['error'] ?? 'Unknown Business Error');
      }

      return CardBalanceResponseModel.fromJson(data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw CardBusinessException(e.toString());
    }
  }

  Map<String, dynamic> _parseResponse(dynamic data) {
    if (data is String) {
      try {
        return jsonDecode(data);
      } catch (_) {
        return {};
      }
    }
    return data as Map<String, dynamic>;
  }

  Exception _handleDioError(DioException e) {
    final statusCode = e.response?.statusCode;
    final data = e.response?.data != null ? _parseResponse(e.response?.data) : {};

    String msg = "Something went wrong";
    if (data.isNotEmpty) {
      msg = data['error_description'] ?? data['error'] ?? msg;
    }

    switch (statusCode) {
      case 401:
        return CardAuthException("Unauthorized: $msg");
      case 403:
        return CardAuthException("Access Denied: $msg");
      case 400:
        return CardBusinessException("Bad Request: $msg");
      case 429:
        return CardServerException("Too many requests.");
      case 500:
        return CardServerException("Server Error: $msg");
      default:
        return CardBusinessException(msg);
    }
  }
}

// Repository Provider (Dependency Injection)
final cardRepositoryProvider = Provider<CardBalanceRepository>((ref) {
  final dio = ref.read(networkServiceProvider());
  return CardBalanceRepository(dio);
});
