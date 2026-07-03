// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mutual_fund_scheme.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MutualFundScheme {

 int get schemeCode; String get schemeName; String? get isinGrowth; String? get isinDivReinvestment;
/// Create a copy of MutualFundScheme
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MutualFundSchemeCopyWith<MutualFundScheme> get copyWith => _$MutualFundSchemeCopyWithImpl<MutualFundScheme>(this as MutualFundScheme, _$identity);

  /// Serializes this MutualFundScheme to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MutualFundScheme&&(identical(other.schemeCode, schemeCode) || other.schemeCode == schemeCode)&&(identical(other.schemeName, schemeName) || other.schemeName == schemeName)&&(identical(other.isinGrowth, isinGrowth) || other.isinGrowth == isinGrowth)&&(identical(other.isinDivReinvestment, isinDivReinvestment) || other.isinDivReinvestment == isinDivReinvestment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemeCode,schemeName,isinGrowth,isinDivReinvestment);

@override
String toString() {
  return 'MutualFundScheme(schemeCode: $schemeCode, schemeName: $schemeName, isinGrowth: $isinGrowth, isinDivReinvestment: $isinDivReinvestment)';
}


}

/// @nodoc
abstract mixin class $MutualFundSchemeCopyWith<$Res>  {
  factory $MutualFundSchemeCopyWith(MutualFundScheme value, $Res Function(MutualFundScheme) _then) = _$MutualFundSchemeCopyWithImpl;
@useResult
$Res call({
 int schemeCode, String schemeName, String? isinGrowth, String? isinDivReinvestment
});




}
/// @nodoc
class _$MutualFundSchemeCopyWithImpl<$Res>
    implements $MutualFundSchemeCopyWith<$Res> {
  _$MutualFundSchemeCopyWithImpl(this._self, this._then);

  final MutualFundScheme _self;
  final $Res Function(MutualFundScheme) _then;

/// Create a copy of MutualFundScheme
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemeCode = null,Object? schemeName = null,Object? isinGrowth = freezed,Object? isinDivReinvestment = freezed,}) {
  return _then(_self.copyWith(
schemeCode: null == schemeCode ? _self.schemeCode : schemeCode // ignore: cast_nullable_to_non_nullable
as int,schemeName: null == schemeName ? _self.schemeName : schemeName // ignore: cast_nullable_to_non_nullable
as String,isinGrowth: freezed == isinGrowth ? _self.isinGrowth : isinGrowth // ignore: cast_nullable_to_non_nullable
as String?,isinDivReinvestment: freezed == isinDivReinvestment ? _self.isinDivReinvestment : isinDivReinvestment // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MutualFundScheme].
extension MutualFundSchemePatterns on MutualFundScheme {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MutualFundScheme value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MutualFundScheme() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MutualFundScheme value)  $default,){
final _that = this;
switch (_that) {
case _MutualFundScheme():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MutualFundScheme value)?  $default,){
final _that = this;
switch (_that) {
case _MutualFundScheme() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemeCode,  String schemeName,  String? isinGrowth,  String? isinDivReinvestment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MutualFundScheme() when $default != null:
return $default(_that.schemeCode,_that.schemeName,_that.isinGrowth,_that.isinDivReinvestment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemeCode,  String schemeName,  String? isinGrowth,  String? isinDivReinvestment)  $default,) {final _that = this;
switch (_that) {
case _MutualFundScheme():
return $default(_that.schemeCode,_that.schemeName,_that.isinGrowth,_that.isinDivReinvestment);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemeCode,  String schemeName,  String? isinGrowth,  String? isinDivReinvestment)?  $default,) {final _that = this;
switch (_that) {
case _MutualFundScheme() when $default != null:
return $default(_that.schemeCode,_that.schemeName,_that.isinGrowth,_that.isinDivReinvestment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MutualFundScheme implements MutualFundScheme {
  const _MutualFundScheme({required this.schemeCode, required this.schemeName, this.isinGrowth, this.isinDivReinvestment});
  factory _MutualFundScheme.fromJson(Map<String, dynamic> json) => _$MutualFundSchemeFromJson(json);

@override final  int schemeCode;
@override final  String schemeName;
@override final  String? isinGrowth;
@override final  String? isinDivReinvestment;

/// Create a copy of MutualFundScheme
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MutualFundSchemeCopyWith<_MutualFundScheme> get copyWith => __$MutualFundSchemeCopyWithImpl<_MutualFundScheme>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MutualFundSchemeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MutualFundScheme&&(identical(other.schemeCode, schemeCode) || other.schemeCode == schemeCode)&&(identical(other.schemeName, schemeName) || other.schemeName == schemeName)&&(identical(other.isinGrowth, isinGrowth) || other.isinGrowth == isinGrowth)&&(identical(other.isinDivReinvestment, isinDivReinvestment) || other.isinDivReinvestment == isinDivReinvestment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,schemeCode,schemeName,isinGrowth,isinDivReinvestment);

@override
String toString() {
  return 'MutualFundScheme(schemeCode: $schemeCode, schemeName: $schemeName, isinGrowth: $isinGrowth, isinDivReinvestment: $isinDivReinvestment)';
}


}

/// @nodoc
abstract mixin class _$MutualFundSchemeCopyWith<$Res> implements $MutualFundSchemeCopyWith<$Res> {
  factory _$MutualFundSchemeCopyWith(_MutualFundScheme value, $Res Function(_MutualFundScheme) _then) = __$MutualFundSchemeCopyWithImpl;
@override @useResult
$Res call({
 int schemeCode, String schemeName, String? isinGrowth, String? isinDivReinvestment
});




}
/// @nodoc
class __$MutualFundSchemeCopyWithImpl<$Res>
    implements _$MutualFundSchemeCopyWith<$Res> {
  __$MutualFundSchemeCopyWithImpl(this._self, this._then);

  final _MutualFundScheme _self;
  final $Res Function(_MutualFundScheme) _then;

/// Create a copy of MutualFundScheme
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemeCode = null,Object? schemeName = null,Object? isinGrowth = freezed,Object? isinDivReinvestment = freezed,}) {
  return _then(_MutualFundScheme(
schemeCode: null == schemeCode ? _self.schemeCode : schemeCode // ignore: cast_nullable_to_non_nullable
as int,schemeName: null == schemeName ? _self.schemeName : schemeName // ignore: cast_nullable_to_non_nullable
as String,isinGrowth: freezed == isinGrowth ? _self.isinGrowth : isinGrowth // ignore: cast_nullable_to_non_nullable
as String?,isinDivReinvestment: freezed == isinDivReinvestment ? _self.isinDivReinvestment : isinDivReinvestment // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
