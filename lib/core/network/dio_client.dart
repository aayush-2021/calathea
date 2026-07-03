import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

const mfApiBaseUrl = 'https://api.mfapi.in';

/// Builds the [Dio] instance used for every call to api.mfapi.in.
///
/// The receive timeout is generous because the NAV-history endpoint can
/// return years of daily entries for old schemes.
Dio buildDioClient() {
  final dio = Dio(
    BaseOptions(
      baseUrl: mfApiBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  if (kDebugMode) {
    dio.interceptors.add(
      LogInterceptor(requestBody: false, responseBody: false),
    );
  }

  return dio;
}
