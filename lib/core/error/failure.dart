import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

/// Uniform error type surfaced by every repository so the UI layer can
/// render a consistent loading/error/retry experience regardless of which
/// screen or API call failed.
@freezed
sealed class Failure with _$Failure {
  const factory Failure.network() = NetworkFailure;
  const factory Failure.timeout() = TimeoutFailure;
  const factory Failure.server(int? statusCode) = ServerFailure;
  const factory Failure.parse() = ParseFailure;
  const factory Failure.unknown(String? message) = UnknownFailure;
}
