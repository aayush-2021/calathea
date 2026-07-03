import 'package:freezed_annotation/freezed_annotation.dart';

part 'mutual_fund_scheme.freezed.dart';
part 'mutual_fund_scheme.g.dart';

/// A single entry from `GET /mf` — matches the API's camelCase field names
/// exactly, so no `@JsonKey` renames are needed.
@freezed
abstract class MutualFundScheme with _$MutualFundScheme {
  const factory MutualFundScheme({
    required int schemeCode,
    required String schemeName,
    String? isinGrowth,
    String? isinDivReinvestment,
  }) = _MutualFundScheme;

  factory MutualFundScheme.fromJson(Map<String, dynamic> json) =>
      _$MutualFundSchemeFromJson(json);
}
