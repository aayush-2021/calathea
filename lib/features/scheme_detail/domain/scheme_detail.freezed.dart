// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheme_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SchemeMeta {

@JsonKey(name: 'fund_house') String get fundHouse;@JsonKey(name: 'scheme_type') String get schemeType;@JsonKey(name: 'scheme_category') String get schemeCategory;@JsonKey(name: 'scheme_code') int get schemeCode;@JsonKey(name: 'scheme_name') String get schemeName;@JsonKey(name: 'isin_growth') String? get isinGrowth;@JsonKey(name: 'isin_div_reinvestment') String? get isinDivReinvestment;
/// Create a copy of SchemeMeta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchemeMetaCopyWith<SchemeMeta> get copyWith => _$SchemeMetaCopyWithImpl<SchemeMeta>(this as SchemeMeta, _$identity);

  /// Serializes this SchemeMeta to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchemeMeta&&(identical(other.fundHouse, fundHouse) || other.fundHouse == fundHouse)&&(identical(other.schemeType, schemeType) || other.schemeType == schemeType)&&(identical(other.schemeCategory, schemeCategory) || other.schemeCategory == schemeCategory)&&(identical(other.schemeCode, schemeCode) || other.schemeCode == schemeCode)&&(identical(other.schemeName, schemeName) || other.schemeName == schemeName)&&(identical(other.isinGrowth, isinGrowth) || other.isinGrowth == isinGrowth)&&(identical(other.isinDivReinvestment, isinDivReinvestment) || other.isinDivReinvestment == isinDivReinvestment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fundHouse,schemeType,schemeCategory,schemeCode,schemeName,isinGrowth,isinDivReinvestment);

@override
String toString() {
  return 'SchemeMeta(fundHouse: $fundHouse, schemeType: $schemeType, schemeCategory: $schemeCategory, schemeCode: $schemeCode, schemeName: $schemeName, isinGrowth: $isinGrowth, isinDivReinvestment: $isinDivReinvestment)';
}


}

/// @nodoc
abstract mixin class $SchemeMetaCopyWith<$Res>  {
  factory $SchemeMetaCopyWith(SchemeMeta value, $Res Function(SchemeMeta) _then) = _$SchemeMetaCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'fund_house') String fundHouse,@JsonKey(name: 'scheme_type') String schemeType,@JsonKey(name: 'scheme_category') String schemeCategory,@JsonKey(name: 'scheme_code') int schemeCode,@JsonKey(name: 'scheme_name') String schemeName,@JsonKey(name: 'isin_growth') String? isinGrowth,@JsonKey(name: 'isin_div_reinvestment') String? isinDivReinvestment
});




}
/// @nodoc
class _$SchemeMetaCopyWithImpl<$Res>
    implements $SchemeMetaCopyWith<$Res> {
  _$SchemeMetaCopyWithImpl(this._self, this._then);

  final SchemeMeta _self;
  final $Res Function(SchemeMeta) _then;

/// Create a copy of SchemeMeta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fundHouse = null,Object? schemeType = null,Object? schemeCategory = null,Object? schemeCode = null,Object? schemeName = null,Object? isinGrowth = freezed,Object? isinDivReinvestment = freezed,}) {
  return _then(_self.copyWith(
fundHouse: null == fundHouse ? _self.fundHouse : fundHouse // ignore: cast_nullable_to_non_nullable
as String,schemeType: null == schemeType ? _self.schemeType : schemeType // ignore: cast_nullable_to_non_nullable
as String,schemeCategory: null == schemeCategory ? _self.schemeCategory : schemeCategory // ignore: cast_nullable_to_non_nullable
as String,schemeCode: null == schemeCode ? _self.schemeCode : schemeCode // ignore: cast_nullable_to_non_nullable
as int,schemeName: null == schemeName ? _self.schemeName : schemeName // ignore: cast_nullable_to_non_nullable
as String,isinGrowth: freezed == isinGrowth ? _self.isinGrowth : isinGrowth // ignore: cast_nullable_to_non_nullable
as String?,isinDivReinvestment: freezed == isinDivReinvestment ? _self.isinDivReinvestment : isinDivReinvestment // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SchemeMeta].
extension SchemeMetaPatterns on SchemeMeta {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SchemeMeta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SchemeMeta() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SchemeMeta value)  $default,){
final _that = this;
switch (_that) {
case _SchemeMeta():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SchemeMeta value)?  $default,){
final _that = this;
switch (_that) {
case _SchemeMeta() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'fund_house')  String fundHouse, @JsonKey(name: 'scheme_type')  String schemeType, @JsonKey(name: 'scheme_category')  String schemeCategory, @JsonKey(name: 'scheme_code')  int schemeCode, @JsonKey(name: 'scheme_name')  String schemeName, @JsonKey(name: 'isin_growth')  String? isinGrowth, @JsonKey(name: 'isin_div_reinvestment')  String? isinDivReinvestment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SchemeMeta() when $default != null:
return $default(_that.fundHouse,_that.schemeType,_that.schemeCategory,_that.schemeCode,_that.schemeName,_that.isinGrowth,_that.isinDivReinvestment);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'fund_house')  String fundHouse, @JsonKey(name: 'scheme_type')  String schemeType, @JsonKey(name: 'scheme_category')  String schemeCategory, @JsonKey(name: 'scheme_code')  int schemeCode, @JsonKey(name: 'scheme_name')  String schemeName, @JsonKey(name: 'isin_growth')  String? isinGrowth, @JsonKey(name: 'isin_div_reinvestment')  String? isinDivReinvestment)  $default,) {final _that = this;
switch (_that) {
case _SchemeMeta():
return $default(_that.fundHouse,_that.schemeType,_that.schemeCategory,_that.schemeCode,_that.schemeName,_that.isinGrowth,_that.isinDivReinvestment);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'fund_house')  String fundHouse, @JsonKey(name: 'scheme_type')  String schemeType, @JsonKey(name: 'scheme_category')  String schemeCategory, @JsonKey(name: 'scheme_code')  int schemeCode, @JsonKey(name: 'scheme_name')  String schemeName, @JsonKey(name: 'isin_growth')  String? isinGrowth, @JsonKey(name: 'isin_div_reinvestment')  String? isinDivReinvestment)?  $default,) {final _that = this;
switch (_that) {
case _SchemeMeta() when $default != null:
return $default(_that.fundHouse,_that.schemeType,_that.schemeCategory,_that.schemeCode,_that.schemeName,_that.isinGrowth,_that.isinDivReinvestment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SchemeMeta implements SchemeMeta {
  const _SchemeMeta({@JsonKey(name: 'fund_house') required this.fundHouse, @JsonKey(name: 'scheme_type') required this.schemeType, @JsonKey(name: 'scheme_category') required this.schemeCategory, @JsonKey(name: 'scheme_code') required this.schemeCode, @JsonKey(name: 'scheme_name') required this.schemeName, @JsonKey(name: 'isin_growth') this.isinGrowth, @JsonKey(name: 'isin_div_reinvestment') this.isinDivReinvestment});
  factory _SchemeMeta.fromJson(Map<String, dynamic> json) => _$SchemeMetaFromJson(json);

@override@JsonKey(name: 'fund_house') final  String fundHouse;
@override@JsonKey(name: 'scheme_type') final  String schemeType;
@override@JsonKey(name: 'scheme_category') final  String schemeCategory;
@override@JsonKey(name: 'scheme_code') final  int schemeCode;
@override@JsonKey(name: 'scheme_name') final  String schemeName;
@override@JsonKey(name: 'isin_growth') final  String? isinGrowth;
@override@JsonKey(name: 'isin_div_reinvestment') final  String? isinDivReinvestment;

/// Create a copy of SchemeMeta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SchemeMetaCopyWith<_SchemeMeta> get copyWith => __$SchemeMetaCopyWithImpl<_SchemeMeta>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SchemeMetaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SchemeMeta&&(identical(other.fundHouse, fundHouse) || other.fundHouse == fundHouse)&&(identical(other.schemeType, schemeType) || other.schemeType == schemeType)&&(identical(other.schemeCategory, schemeCategory) || other.schemeCategory == schemeCategory)&&(identical(other.schemeCode, schemeCode) || other.schemeCode == schemeCode)&&(identical(other.schemeName, schemeName) || other.schemeName == schemeName)&&(identical(other.isinGrowth, isinGrowth) || other.isinGrowth == isinGrowth)&&(identical(other.isinDivReinvestment, isinDivReinvestment) || other.isinDivReinvestment == isinDivReinvestment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fundHouse,schemeType,schemeCategory,schemeCode,schemeName,isinGrowth,isinDivReinvestment);

@override
String toString() {
  return 'SchemeMeta(fundHouse: $fundHouse, schemeType: $schemeType, schemeCategory: $schemeCategory, schemeCode: $schemeCode, schemeName: $schemeName, isinGrowth: $isinGrowth, isinDivReinvestment: $isinDivReinvestment)';
}


}

/// @nodoc
abstract mixin class _$SchemeMetaCopyWith<$Res> implements $SchemeMetaCopyWith<$Res> {
  factory _$SchemeMetaCopyWith(_SchemeMeta value, $Res Function(_SchemeMeta) _then) = __$SchemeMetaCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'fund_house') String fundHouse,@JsonKey(name: 'scheme_type') String schemeType,@JsonKey(name: 'scheme_category') String schemeCategory,@JsonKey(name: 'scheme_code') int schemeCode,@JsonKey(name: 'scheme_name') String schemeName,@JsonKey(name: 'isin_growth') String? isinGrowth,@JsonKey(name: 'isin_div_reinvestment') String? isinDivReinvestment
});




}
/// @nodoc
class __$SchemeMetaCopyWithImpl<$Res>
    implements _$SchemeMetaCopyWith<$Res> {
  __$SchemeMetaCopyWithImpl(this._self, this._then);

  final _SchemeMeta _self;
  final $Res Function(_SchemeMeta) _then;

/// Create a copy of SchemeMeta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fundHouse = null,Object? schemeType = null,Object? schemeCategory = null,Object? schemeCode = null,Object? schemeName = null,Object? isinGrowth = freezed,Object? isinDivReinvestment = freezed,}) {
  return _then(_SchemeMeta(
fundHouse: null == fundHouse ? _self.fundHouse : fundHouse // ignore: cast_nullable_to_non_nullable
as String,schemeType: null == schemeType ? _self.schemeType : schemeType // ignore: cast_nullable_to_non_nullable
as String,schemeCategory: null == schemeCategory ? _self.schemeCategory : schemeCategory // ignore: cast_nullable_to_non_nullable
as String,schemeCode: null == schemeCode ? _self.schemeCode : schemeCode // ignore: cast_nullable_to_non_nullable
as int,schemeName: null == schemeName ? _self.schemeName : schemeName // ignore: cast_nullable_to_non_nullable
as String,isinGrowth: freezed == isinGrowth ? _self.isinGrowth : isinGrowth // ignore: cast_nullable_to_non_nullable
as String?,isinDivReinvestment: freezed == isinDivReinvestment ? _self.isinDivReinvestment : isinDivReinvestment // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SchemeDetail {

 SchemeMeta get meta; List<NavEntry> get data;
/// Create a copy of SchemeDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchemeDetailCopyWith<SchemeDetail> get copyWith => _$SchemeDetailCopyWithImpl<SchemeDetail>(this as SchemeDetail, _$identity);

  /// Serializes this SchemeDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchemeDetail&&(identical(other.meta, meta) || other.meta == meta)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,meta,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'SchemeDetail(meta: $meta, data: $data)';
}


}

/// @nodoc
abstract mixin class $SchemeDetailCopyWith<$Res>  {
  factory $SchemeDetailCopyWith(SchemeDetail value, $Res Function(SchemeDetail) _then) = _$SchemeDetailCopyWithImpl;
@useResult
$Res call({
 SchemeMeta meta, List<NavEntry> data
});


$SchemeMetaCopyWith<$Res> get meta;

}
/// @nodoc
class _$SchemeDetailCopyWithImpl<$Res>
    implements $SchemeDetailCopyWith<$Res> {
  _$SchemeDetailCopyWithImpl(this._self, this._then);

  final SchemeDetail _self;
  final $Res Function(SchemeDetail) _then;

/// Create a copy of SchemeDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meta = null,Object? data = null,}) {
  return _then(_self.copyWith(
meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as SchemeMeta,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<NavEntry>,
  ));
}
/// Create a copy of SchemeDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SchemeMetaCopyWith<$Res> get meta {
  
  return $SchemeMetaCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [SchemeDetail].
extension SchemeDetailPatterns on SchemeDetail {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SchemeDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SchemeDetail() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SchemeDetail value)  $default,){
final _that = this;
switch (_that) {
case _SchemeDetail():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SchemeDetail value)?  $default,){
final _that = this;
switch (_that) {
case _SchemeDetail() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SchemeMeta meta,  List<NavEntry> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SchemeDetail() when $default != null:
return $default(_that.meta,_that.data);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SchemeMeta meta,  List<NavEntry> data)  $default,) {final _that = this;
switch (_that) {
case _SchemeDetail():
return $default(_that.meta,_that.data);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SchemeMeta meta,  List<NavEntry> data)?  $default,) {final _that = this;
switch (_that) {
case _SchemeDetail() when $default != null:
return $default(_that.meta,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SchemeDetail implements SchemeDetail {
  const _SchemeDetail({required this.meta, required final  List<NavEntry> data}): _data = data;
  factory _SchemeDetail.fromJson(Map<String, dynamic> json) => _$SchemeDetailFromJson(json);

@override final  SchemeMeta meta;
 final  List<NavEntry> _data;
@override List<NavEntry> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of SchemeDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SchemeDetailCopyWith<_SchemeDetail> get copyWith => __$SchemeDetailCopyWithImpl<_SchemeDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SchemeDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SchemeDetail&&(identical(other.meta, meta) || other.meta == meta)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,meta,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'SchemeDetail(meta: $meta, data: $data)';
}


}

/// @nodoc
abstract mixin class _$SchemeDetailCopyWith<$Res> implements $SchemeDetailCopyWith<$Res> {
  factory _$SchemeDetailCopyWith(_SchemeDetail value, $Res Function(_SchemeDetail) _then) = __$SchemeDetailCopyWithImpl;
@override @useResult
$Res call({
 SchemeMeta meta, List<NavEntry> data
});


@override $SchemeMetaCopyWith<$Res> get meta;

}
/// @nodoc
class __$SchemeDetailCopyWithImpl<$Res>
    implements _$SchemeDetailCopyWith<$Res> {
  __$SchemeDetailCopyWithImpl(this._self, this._then);

  final _SchemeDetail _self;
  final $Res Function(_SchemeDetail) _then;

/// Create a copy of SchemeDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meta = null,Object? data = null,}) {
  return _then(_SchemeDetail(
meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as SchemeMeta,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<NavEntry>,
  ));
}

/// Create a copy of SchemeDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SchemeMetaCopyWith<$Res> get meta {
  
  return $SchemeMetaCopyWith<$Res>(_self.meta, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}

// dart format on
