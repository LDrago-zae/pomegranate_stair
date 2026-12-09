// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'godot_bridge.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BridgeLinkState implements DiagnosticableTreeMixin {

 BridgeEvent? get lastEvent;
/// Create a copy of BridgeLinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BridgeLinkStateCopyWith<BridgeLinkState> get copyWith => _$BridgeLinkStateCopyWithImpl<BridgeLinkState>(this as BridgeLinkState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as BridgeLinkState;
  properties
    ..add(DiagnosticsProperty('type', 'BridgeLinkState'))
    ..add(DiagnosticsProperty('lastEvent', _this.lastEvent));
}

@override
bool operator ==(Object other) {
  final _this = this as BridgeLinkState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeLinkState&&(identical(other.lastEvent, _this.lastEvent) || other.lastEvent == _this.lastEvent));
}


@override
int get hashCode {
  final _this = this as BridgeLinkState;
  return Object.hash(runtimeType,_this.lastEvent);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as BridgeLinkState;
  return 'BridgeLinkState(lastEvent: ${_this.lastEvent})';
}


}

/// @nodoc
abstract mixin class $BridgeLinkStateCopyWith<$Res>  {
  factory $BridgeLinkStateCopyWith(BridgeLinkState value, $Res Function(BridgeLinkState) _then) = _$BridgeLinkStateCopyWithImpl;
@useResult
$Res call({
 BridgeEvent? lastEvent
});


$BridgeEventCopyWith<$Res>? get lastEvent;

}
/// @nodoc
class _$BridgeLinkStateCopyWithImpl<$Res>
    implements $BridgeLinkStateCopyWith<$Res> {
  _$BridgeLinkStateCopyWithImpl(this._self, this._then);

  final BridgeLinkState _self;
  final $Res Function(BridgeLinkState) _then;

/// Create a copy of BridgeLinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lastEvent = freezed,}) {
  return _then(BridgeLinkState(
lastEvent: freezed == lastEvent ? _self.lastEvent : lastEvent // ignore: cast_nullable_to_non_nullable
as BridgeEvent?,
  ));
}
/// Create a copy of BridgeLinkState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BridgeEventCopyWith<$Res>? get lastEvent {
    if (_self.lastEvent == null) {
    return null;
  }

  return $BridgeEventCopyWith<$Res>(_self.lastEvent!, (value) {
    return _then(_self.copyWith(lastEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [BridgeLinkState].
extension BridgeLinkStatePatterns on BridgeLinkState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BridgeLinkState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BridgeLinkState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BridgeLinkState value)  $default,){
final _that = this;
switch (_that) {
case _BridgeLinkState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BridgeLinkState value)?  $default,){
final _that = this;
switch (_that) {
case _BridgeLinkState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BridgeEvent? lastEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BridgeLinkState() when $default != null:
return $default(_that.lastEvent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BridgeEvent? lastEvent)  $default,) {final _that = this;
switch (_that) {
case _BridgeLinkState():
return $default(_that.lastEvent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BridgeEvent? lastEvent)?  $default,) {final _that = this;
switch (_that) {
case _BridgeLinkState() when $default != null:
return $default(_that.lastEvent);case _:
  return null;

}
}

}

/// @nodoc


class _BridgeLinkState with DiagnosticableTreeMixin implements BridgeLinkState {
  const _BridgeLinkState({this.lastEvent});
  

@override final  BridgeEvent? lastEvent;

/// Create a copy of BridgeLinkState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BridgeLinkStateCopyWith<_BridgeLinkState> get copyWith => __$BridgeLinkStateCopyWithImpl<_BridgeLinkState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'BridgeLinkState'))
    ..add(DiagnosticsProperty('lastEvent', lastEvent));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BridgeLinkState&&(identical(other.lastEvent, lastEvent) || other.lastEvent == lastEvent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lastEvent);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'BridgeLinkState(lastEvent: $lastEvent)';
}


}

/// @nodoc
abstract mixin class _$BridgeLinkStateCopyWith<$Res> implements $BridgeLinkStateCopyWith<$Res> {
  factory _$BridgeLinkStateCopyWith(_BridgeLinkState value, $Res Function(_BridgeLinkState) _then) = __$BridgeLinkStateCopyWithImpl;
@override @useResult
$Res call({
 BridgeEvent? lastEvent
});


@override $BridgeEventCopyWith<$Res>? get lastEvent;

}
/// @nodoc
class __$BridgeLinkStateCopyWithImpl<$Res>
    implements _$BridgeLinkStateCopyWith<$Res> {
  __$BridgeLinkStateCopyWithImpl(this._self, this._then);

  final _BridgeLinkState _self;
  final $Res Function(_BridgeLinkState) _then;

/// Create a copy of BridgeLinkState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lastEvent = freezed,}) {
  return _then(_BridgeLinkState(
lastEvent: freezed == lastEvent ? _self.lastEvent : lastEvent // ignore: cast_nullable_to_non_nullable
as BridgeEvent?,
  ));
}

/// Create a copy of BridgeLinkState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BridgeEventCopyWith<$Res>? get lastEvent {
    if (_self.lastEvent == null) {
    return null;
  }

  return $BridgeEventCopyWith<$Res>(_self.lastEvent!, (value) {
    return _then(_self.copyWith(lastEvent: value));
  });
}
}

// dart format on
