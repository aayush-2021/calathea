import 'package:freezed_annotation/freezed_annotation.dart';

import 'nav_entry.dart';

part 'scheme_detail.freezed.dart';
part 'scheme_detail.g.dart';

/// The `meta` object from `GET /mf/{schemeCode}` — the API uses snake_case
/// here (unlike `GET /mf`), so every field needs an explicit `@JsonKey`.
@freezed
abstract class SchemeMeta with _$SchemeMeta {
  const factory SchemeMeta({
    @JsonKey(name: 'fund_house') required String fundHouse,
    @JsonKey(name: 'scheme_type') required String schemeType,
    @JsonKey(name: 'scheme_category') required String schemeCategory,
    @JsonKey(name: 'scheme_code') required int schemeCode,
    @JsonKey(name: 'scheme_name') required String schemeName,
    @JsonKey(name: 'isin_growth') String? isinGrowth,
    @JsonKey(name: 'isin_div_reinvestment') String? isinDivReinvestment,
  }) = _SchemeMeta;

  factory SchemeMeta.fromJson(Map<String, dynamic> json) =>
      _$SchemeMetaFromJson(json);
}

/// The full response body from `GET /mf/{schemeCode}`.
@freezed
abstract class SchemeDetail with _$SchemeDetail {
  const factory SchemeDetail({
    required SchemeMeta meta,
    required List<NavEntry> data,
  }) = _SchemeDetail;

  factory SchemeDetail.fromJson(Map<String, dynamic> json) =>
      _$SchemeDetailFromJson(json);
}
