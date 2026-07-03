import 'package:calathea/core/error/failure.dart';
import 'package:calathea/core/error/failure_mapper.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

RequestOptions get _options => RequestOptions(path: '/mf');

void main() {
  group('mapExceptionToFailure', () {
    test('maps connection errors to Failure.network', () {
      final error = DioException(
        requestOptions: _options,
        type: DioExceptionType.connectionError,
      );
      expect(mapExceptionToFailure(error), const Failure.network());
    });

    test('maps receive timeouts to Failure.timeout', () {
      final error = DioException(
        requestOptions: _options,
        type: DioExceptionType.receiveTimeout,
      );
      expect(mapExceptionToFailure(error), const Failure.timeout());
    });

    test('maps bad responses to Failure.server with the status code', () {
      final error = DioException(
        requestOptions: _options,
        type: DioExceptionType.badResponse,
        response: Response(requestOptions: _options, statusCode: 404),
      );
      expect(mapExceptionToFailure(error), const Failure.server(404));
    });

    test('maps FormatException to Failure.parse', () {
      expect(
        mapExceptionToFailure(const FormatException('bad json')),
        const Failure.parse(),
      );
    });

    test('maps unrecognized errors to Failure.unknown', () {
      final failure = mapExceptionToFailure(Exception('boom'));
      expect(failure, isA<UnknownFailure>());
    });

    test('passes an already-mapped Failure through unchanged', () {
      const failure = Failure.network();
      expect(mapExceptionToFailure(failure), failure);
    });
  });
}
