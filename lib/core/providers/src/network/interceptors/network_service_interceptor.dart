import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:wi_cash/core/core.dart';

class NetworkServiceInterceptor extends Interceptor {
  NetworkServiceInterceptor({
    required this.authenticated,
    required this.ref,
    required this.dio,
  });

  final bool authenticated;
  final Ref ref;
  final Dio dio;

  final Logger _logger = Logger(
    filter: ProductionFilter(),
    printer: PrettyPrinter(
      printEmojis: false,
      dateTimeFormat: DateTimeFormat.dateAndTime,
    ),
    output: AppLogOutput(),
  );

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final String? deviceId = ref.read(deviceIdProvider).value;

    if (deviceId != null) {
      options.headers['x-device-id'] = deviceId;
    }

    if (authenticated) {
      final String? sessionId = ref.read(sessionIdProvider).value;
      if (sessionId != null) {
        options.headers['Authorization'] = 'Bearer $sessionId';
      }
    }

    _logger.i(
      'Request ← ${options.baseUrl} ${options.path}'
      '\nBody: ${options.data}',
    );

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    final int status = response.statusCode ?? 0;

    if (status < 200 || status >= 300) {
      _logger.e('Response error [$status] for ${response.requestOptions.uri}');
      handler.reject(
        DioException.badResponse(
          statusCode: status,
          requestOptions: response.requestOptions,
          response: response,
        ),
        true,
      );
      return;
    }

    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;

      if (data['session'] != null && data['session'] is Map) {
        final sessionMap = data['session'] as Map<String, dynamic>;
        if (sessionMap['sid'] != null) {
          final String sid = sessionMap['sid'].toString();
          await ref.read(sessionIdProvider.notifier).setSessionId(sid);
        }
      }

      if (data['refreshAuth'] != null && data['refreshAuth'] is Map) {
        final refreshMap = data['refreshAuth'] as Map<String, dynamic>;
        if (refreshMap['token'] != null) {
          final String refreshToken = refreshMap['token'].toString();
          await ref.read(refreshTokenProvider.notifier).setRefreshToken(refreshToken);
        }
      }
    }
    // --- FIX END ---

    _logger.i(
      'Response ← ${response.statusCode} ${response.requestOptions.uri}'
      '\nBody: ${response.data}',
    );

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final int? statusCode = err.response?.statusCode;

    final isSessionExpired = statusCode == 419 || statusCode == 401;

    if (isSessionExpired) {
      await ref.read(sessionIdProvider.notifier).clearSessionId();
    }

    return handler.reject(err);
  }
}
