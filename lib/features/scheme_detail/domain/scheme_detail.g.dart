// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheme_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SchemeMeta _$SchemeMetaFromJson(Map<String, dynamic> json) => _SchemeMeta(
  fundHouse: json['fund_house'] as String,
  schemeType: json['scheme_type'] as String,
  schemeCategory: json['scheme_category'] as String,
  schemeCode: (json['scheme_code'] as num).toInt(),
  schemeName: json['scheme_name'] as String,
  isinGrowth: json['isin_growth'] as String?,
  isinDivReinvestment: json['isin_div_reinvestment'] as String?,
);

Map<String, dynamic> _$SchemeMetaToJson(_SchemeMeta instance) =>
    <String, dynamic>{
      'fund_house': instance.fundHouse,
      'scheme_type': instance.schemeType,
      'scheme_category': instance.schemeCategory,
      'scheme_code': instance.schemeCode,
      'scheme_name': instance.schemeName,
      'isin_growth': instance.isinGrowth,
      'isin_div_reinvestment': instance.isinDivReinvestment,
    };

_SchemeDetail _$SchemeDetailFromJson(Map<String, dynamic> json) =>
    _SchemeDetail(
      meta: SchemeMeta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>)
          .map((e) => NavEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SchemeDetailToJson(_SchemeDetail instance) =>
    <String, dynamic>{'meta': instance.meta, 'data': instance.data};
