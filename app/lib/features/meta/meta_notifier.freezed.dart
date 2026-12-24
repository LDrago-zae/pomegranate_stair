// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meta_notifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MetaState {

 bool get sound; bool get haptics; bool get reduceMotion;
/// Create a copy of MetaState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetaStateCopyWith<MetaState> get copyWith => _$MetaStateCopyWithImpl<MetaState>(this as MetaState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MetaState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetaState&&(identical(other.sound, _this.sound) || other.sound == _this.sound)&&(identical(other.haptics, _this.haptics) || other.haptics == _this.haptics)&&(identical(other.reduceMotion, _this.reduceMotion) || other.reduceMotion == _this.reduceMotion));
}


@override
int get hashCode {
  final _this = this as MetaState;
  return Object.hash(runtimeType,_this.sound,_this.haptics,_this.reduceMotion);
}

@override
String toString() {
  final _this = this as MetaState;
  return 'MetaState(sound: ${_this.sound}, haptics: ${_this.haptics}, reduceMotion: ${_this.reduceMotion})';
}


}

/// @nodoc
abstract mixin class $MetaStateCopyWith<$Res>  {
  factory $MetaStateCopyWith(MetaState value, $Res Function(MetaState) _then) = _$MetaStateCopyWithImpl;
@useResult
$Res call({
 bool sound, bool haptics, bool reduceMotion
});




}
/// @nodoc
class _$MetaStateCopyWithImpl<$Res>
    implements $MetaStateCopyWith<$Res> {
  _$MetaStateCopyWithImpl(this._self, this._then);

  final MetaState _self;
  final $Res Function(MetaState) _then;

/// Create a copy of MetaState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sound = null,Object? haptics = null,Object? reduceMotion = null,}) {
  return _then(MetaState(
sound: null == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as bool,haptics: null == haptics ? _self.haptics : haptics // ignore: cast_nullable_to_non_nullable
as bool,reduceMotion: null == reduceMotion ? _self.reduceMotion : reduceMotion // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MetaState].
extension MetaStatePatterns on MetaState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetaState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetaState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetaState value)  $default,){
final _that = this;
switch (_that) {
case _MetaState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetaState value)?  $default,){
final _that = this;
switch (_that) {
case _MetaState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool sound,  bool haptics,  bool reduceMotion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetaState() when $default != null:
return $default(_that.sound,_that.haptics,_that.reduceMotion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool sound,  bool haptics,  bool reduceMotion)  $default,) {final _that = this;
switch (_that) {
case _MetaState():
return $default(_that.sound,_that.haptics,_that.reduceMotion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool sound,  bool haptics,  bool reduceMotion)?  $default,) {final _that = this;
switch (_that) {
case _MetaState() when $default != null:
return $default(_that.sound,_that.haptics,_that.reduceMotion);case _:
  return null;

}
}

}

/// @nodoc


class _MetaState implements MetaState {
  const _MetaState({this.sound = true, this.haptics = true, this.reduceMotion = false});
  

@override@JsonKey() final  bool sound;
@override@JsonKey() final  bool haptics;
@override@JsonKey() final  bool reduceMotion;

/// Create a copy of MetaState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetaStateCopyWith<_MetaState> get copyWith => __$MetaStateCopyWithImpl<_MetaState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetaState&&(identical(other.sound, sound) || other.sound == sound)&&(identical(other.haptics, haptics) || other.haptics == haptics)&&(identical(other.reduceMotion, reduceMotion) || other.reduceMotion == reduceMotion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sound,haptics,reduceMotion);
}

@override
String toString() {
    return 'MetaState(sound: $sound, haptics: $haptics, reduceMotion: $reduceMotion)';
}


}

/// @nodoc
abstract mixin class _$MetaStateCopyWith<$Res> implements $MetaStateCopyWith<$Res> {
  factory _$MetaStateCopyWith(_MetaState value, $Res Function(_MetaState) _then) = __$MetaStateCopyWithImpl;
@override @useResult
$Res call({
 bool sound, bool haptics, bool reduceMotion
});




}
/// @nodoc
class __$MetaStateCopyWithImpl<$Res>
    implements _$MetaStateCopyWith<$Res> {
  __$MetaStateCopyWithImpl(this._self, this._then);

  final _MetaState _self;
  final $Res Function(_MetaState) _then;

/// Create a copy of MetaState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sound = null,Object? haptics = null,Object? reduceMotion = null,}) {
  return _then(_MetaState(
sound: null == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as bool,haptics: null == haptics ? _self.haptics : haptics // ignore: cast_nullable_to_non_nullable
as bool,reduceMotion: null == reduceMotion ? _self.reduceMotion : reduceMotion // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
