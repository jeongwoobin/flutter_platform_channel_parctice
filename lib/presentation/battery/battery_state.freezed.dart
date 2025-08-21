// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'battery_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BatteryState {

 bool get isLoading; String? get batteryLevel; bool? get isCharging;
/// Create a copy of BatteryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatteryStateCopyWith<BatteryState> get copyWith => _$BatteryStateCopyWithImpl<BatteryState>(this as BatteryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatteryState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.batteryLevel, batteryLevel) || other.batteryLevel == batteryLevel)&&(identical(other.isCharging, isCharging) || other.isCharging == isCharging));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,batteryLevel,isCharging);

@override
String toString() {
  return 'BatteryState(isLoading: $isLoading, batteryLevel: $batteryLevel, isCharging: $isCharging)';
}


}

/// @nodoc
abstract mixin class $BatteryStateCopyWith<$Res>  {
  factory $BatteryStateCopyWith(BatteryState value, $Res Function(BatteryState) _then) = _$BatteryStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, String? batteryLevel, bool? isCharging
});




}
/// @nodoc
class _$BatteryStateCopyWithImpl<$Res>
    implements $BatteryStateCopyWith<$Res> {
  _$BatteryStateCopyWithImpl(this._self, this._then);

  final BatteryState _self;
  final $Res Function(BatteryState) _then;

/// Create a copy of BatteryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? batteryLevel = freezed,Object? isCharging = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,batteryLevel: freezed == batteryLevel ? _self.batteryLevel : batteryLevel // ignore: cast_nullable_to_non_nullable
as String?,isCharging: freezed == isCharging ? _self.isCharging : isCharging // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [BatteryState].
extension BatteryStatePatterns on BatteryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatteryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatteryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatteryState value)  $default,){
final _that = this;
switch (_that) {
case _BatteryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatteryState value)?  $default,){
final _that = this;
switch (_that) {
case _BatteryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  String? batteryLevel,  bool? isCharging)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatteryState() when $default != null:
return $default(_that.isLoading,_that.batteryLevel,_that.isCharging);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  String? batteryLevel,  bool? isCharging)  $default,) {final _that = this;
switch (_that) {
case _BatteryState():
return $default(_that.isLoading,_that.batteryLevel,_that.isCharging);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  String? batteryLevel,  bool? isCharging)?  $default,) {final _that = this;
switch (_that) {
case _BatteryState() when $default != null:
return $default(_that.isLoading,_that.batteryLevel,_that.isCharging);case _:
  return null;

}
}

}

/// @nodoc


class _BatteryState implements BatteryState {
  const _BatteryState({this.isLoading = false, this.batteryLevel = null, this.isCharging = null});
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  String? batteryLevel;
@override@JsonKey() final  bool? isCharging;

/// Create a copy of BatteryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatteryStateCopyWith<_BatteryState> get copyWith => __$BatteryStateCopyWithImpl<_BatteryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatteryState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.batteryLevel, batteryLevel) || other.batteryLevel == batteryLevel)&&(identical(other.isCharging, isCharging) || other.isCharging == isCharging));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,batteryLevel,isCharging);

@override
String toString() {
  return 'BatteryState(isLoading: $isLoading, batteryLevel: $batteryLevel, isCharging: $isCharging)';
}


}

/// @nodoc
abstract mixin class _$BatteryStateCopyWith<$Res> implements $BatteryStateCopyWith<$Res> {
  factory _$BatteryStateCopyWith(_BatteryState value, $Res Function(_BatteryState) _then) = __$BatteryStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, String? batteryLevel, bool? isCharging
});




}
/// @nodoc
class __$BatteryStateCopyWithImpl<$Res>
    implements _$BatteryStateCopyWith<$Res> {
  __$BatteryStateCopyWithImpl(this._self, this._then);

  final _BatteryState _self;
  final $Res Function(_BatteryState) _then;

/// Create a copy of BatteryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? batteryLevel = freezed,Object? isCharging = freezed,}) {
  return _then(_BatteryState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,batteryLevel: freezed == batteryLevel ? _self.batteryLevel : batteryLevel // ignore: cast_nullable_to_non_nullable
as String?,isCharging: freezed == isCharging ? _self.isCharging : isCharging // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
