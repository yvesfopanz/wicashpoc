import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wi_cash/core/values/environment/config.dart';

import 'interceptors/network_service_interceptor.dart';

part 'network_service.g.dart';

@Riverpod(keepAlive: true)
Dio networkService(
  Ref ref, {
  bool authenticate = false,
}) {
  ref.keepAlive();

  final String protocol = 'https';

  final BaseOptions options = BaseOptions(
    headers: {
      'User-Agent': 'dio',
    },
    contentType: Headers.jsonContentType,
    baseUrl: '$protocol://${EnvConfig.baseUrl}',
    connectTimeout: Duration(seconds: 60),
    receiveTimeout: Duration(seconds: 60),
    sendTimeout: Duration(seconds: 60),
    validateStatus: (int? status) {
      return status != null && status >= 200 && status < 300;
    },
  );

  final Dio dio = Dio(options);

  dio.interceptors.addAll([
    NetworkServiceInterceptor(
      authenticated: authenticate,
      ref: ref,
      dio: dio,
    ),
  ]);

  return dio;
}
