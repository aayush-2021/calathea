import 'package:dio/dio.dart';

import 'failure.dart';

/// Maps a caught exception (typically thrown by dio/retrofit, or a JSON
/// decoding failure) onto the app's uniform [Failure] type.
Failure mapExceptionToFailure(Object error) {
  if (error is Failure) return error;

  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
        return const Failure.network();
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.transformTimeout:
        return const Failure.timeout();
      case DioExceptionType.badResponse:
        return Failure.server(error.response?.statusCode);
      case DioExceptionType.cancel:
        return const Failure.unknown('Request cancelled');
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return const Failure.network();
    }
  }

  if (error is FormatException || error is TypeError) {
    return const Failure.parse();
  }

  return Failure.unknown(error.toString());
}
