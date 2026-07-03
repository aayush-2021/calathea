// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mutual_fund_scheme.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MutualFundScheme _$MutualFundSchemeFromJson(Map<String, dynamic> json) =>
    _MutualFundScheme(
      schemeCode: (json['schemeCode'] as num).toInt(),
      schemeName: json['schemeName'] as String,
      isinGrowth: json['isinGrowth'] as String?,
      isinDivReinvestment: json['isinDivReinvestment'] as String?,
    );

Map<String, dynamic> _$MutualFundSchemeToJson(_MutualFundScheme instance) =>
    <String, dynamic>{
      'schemeCode': instance.schemeCode,
      'schemeName': instance.schemeName,
      'isinGrowth': instance.isinGrowth,
      'isinDivReinvestment': instance.isinDivReinvestment,
    };
