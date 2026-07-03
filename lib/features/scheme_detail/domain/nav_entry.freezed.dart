// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nav_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NavEntry {

 String get date; String get nav;
/// Create a copy of NavEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavEntryCopyWith<NavEntry> get copyWith => _$NavEntryCopyWithImpl<NavEntry>(this as NavEntry, _$identity);

  /// Serializes this NavEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavEntry&&(identical(other.date, date) || other.date == date)&&(identical(other.nav, nav) || other.nav == nav));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,nav);

@override
String toString() {
  return 'NavEntry(date: $date, nav: $nav)';
}


}

/// @nodoc
abstract mixin class $NavEntryCopyWith<$Res>  {
  factory $NavEntryCopyWith(NavEntry value, $Res Function(NavEntry) _then) = _$NavEntryCopyWithImpl;
@useResult
$Res call({
 String date, String nav
});




}
/// @nodoc
class _$NavEntryCopyWithImpl<$Res>
    implements $NavEntryCopyWith<$Res> {
  _$NavEntryCopyWithImpl(this._self, this._then);

  final NavEntry _self;
  final $Res Function(NavEntry) _then;

/// Create a copy of NavEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? nav = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,nav: null == nav ? _self.nav : nav // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NavEntry].
extension NavEntryPatterns on NavEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NavEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NavEntry value)  $default,){
final _that = this;
switch (_that) {
case _NavEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NavEntry value)?  $default,){
final _that = this;
switch (_that) {
case _NavEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String nav)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavEntry() when $default != null:
return $default(_that.date,_that.nav);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String nav)  $default,) {final _that = this;
switch (_that) {
case _NavEntry():
return $default(_that.date,_that.nav);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String nav)?  $default,) {final _that = this;
switch (_that) {
case _NavEntry() when $default != null:
return $default(_that.date,_that.nav);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NavEntry extends NavEntry {
  const _NavEntry({required this.date, required this.nav}): super._();
  factory _NavEntry.fromJson(Map<String, dynamic> json) => _$NavEntryFromJson(json);

@override final  String date;
@override final  String nav;

/// Create a copy of NavEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavEntryCopyWith<_NavEntry> get copyWith => __$NavEntryCopyWithImpl<_NavEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NavEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavEntry&&(identical(other.date, date) || other.date == date)&&(identical(other.nav, nav) || other.nav == nav));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,nav);

@override
String toString() {
  return 'NavEntry(date: $date, nav: $nav)';
}


}

/// @nodoc
abstract mixin class _$NavEntryCopyWith<$Res> implements $NavEntryCopyWith<$Res> {
  factory _$NavEntryCopyWith(_NavEntry value, $Res Function(_NavEntry) _then) = __$NavEntryCopyWithImpl;
@override @useResult
$Res call({
 String date, String nav
});




}
/// @nodoc
class __$NavEntryCopyWithImpl<$Res>
    implements _$NavEntryCopyWith<$Res> {
  __$NavEntryCopyWithImpl(this._self, this._then);

  final _NavEntry _self;
  final $Res Function(_NavEntry) _then;

/// Create a copy of NavEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? nav = null,}) {
  return _then(_NavEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,nav: null == nav ? _self.nav : nav // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
