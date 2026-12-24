// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'messages.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BridgeCommand {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeCommand);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BridgeCommand()';
}


}

/// @nodoc
class $BridgeCommandCopyWith<$Res>  {
$BridgeCommandCopyWith(BridgeCommand _, $Res Function(BridgeCommand) __);
}


/// Adds pattern-matching-related methods to [BridgeCommand].
extension BridgeCommandPatterns on BridgeCommand {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartLevel value)?  startLevel,TResult Function( ApplyBooster value)?  applyBooster,TResult Function( SetOptions value)?  setOptions,TResult Function( PauseCommand value)?  pause,TResult Function( ResumeCommand value)?  resume,TResult Function( SetSkin value)?  setSkin,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartLevel() when startLevel != null:
return startLevel(_that);case ApplyBooster() when applyBooster != null:
return applyBooster(_that);case SetOptions() when setOptions != null:
return setOptions(_that);case PauseCommand() when pause != null:
return pause(_that);case ResumeCommand() when resume != null:
return resume(_that);case SetSkin() when setSkin != null:
return setSkin(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartLevel value)  startLevel,required TResult Function( ApplyBooster value)  applyBooster,required TResult Function( SetOptions value)  setOptions,required TResult Function( PauseCommand value)  pause,required TResult Function( ResumeCommand value)  resume,required TResult Function( SetSkin value)  setSkin,}){
final _that = this;
switch (_that) {
case StartLevel():
return startLevel(_that);case ApplyBooster():
return applyBooster(_that);case SetOptions():
return setOptions(_that);case PauseCommand():
return pause(_that);case ResumeCommand():
return resume(_that);case SetSkin():
return setSkin(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartLevel value)?  startLevel,TResult? Function( ApplyBooster value)?  applyBooster,TResult? Function( SetOptions value)?  setOptions,TResult? Function( PauseCommand value)?  pause,TResult? Function( ResumeCommand value)?  resume,TResult? Function( SetSkin value)?  setSkin,}){
final _that = this;
switch (_that) {
case StartLevel() when startLevel != null:
return startLevel(_that);case ApplyBooster() when applyBooster != null:
return applyBooster(_that);case SetOptions() when setOptions != null:
return setOptions(_that);case PauseCommand() when pause != null:
return pause(_that);case ResumeCommand() when resume != null:
return resume(_that);case SetSkin() when setSkin != null:
return setSkin(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String levelId)?  startLevel,TResult Function( String boosterId)?  applyBooster,TResult Function( bool sound,  bool haptics,  bool reduceMotion)?  setOptions,TResult Function()?  pause,TResult Function()?  resume,TResult Function( String skinId)?  setSkin,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartLevel() when startLevel != null:
return startLevel(_that.levelId);case ApplyBooster() when applyBooster != null:
return applyBooster(_that.boosterId);case SetOptions() when setOptions != null:
return setOptions(_that.sound,_that.haptics,_that.reduceMotion);case PauseCommand() when pause != null:
return pause();case ResumeCommand() when resume != null:
return resume();case SetSkin() when setSkin != null:
return setSkin(_that.skinId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String levelId)  startLevel,required TResult Function( String boosterId)  applyBooster,required TResult Function( bool sound,  bool haptics,  bool reduceMotion)  setOptions,required TResult Function()  pause,required TResult Function()  resume,required TResult Function( String skinId)  setSkin,}) {final _that = this;
switch (_that) {
case StartLevel():
return startLevel(_that.levelId);case ApplyBooster():
return applyBooster(_that.boosterId);case SetOptions():
return setOptions(_that.sound,_that.haptics,_that.reduceMotion);case PauseCommand():
return pause();case ResumeCommand():
return resume();case SetSkin():
return setSkin(_that.skinId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String levelId)?  startLevel,TResult? Function( String boosterId)?  applyBooster,TResult? Function( bool sound,  bool haptics,  bool reduceMotion)?  setOptions,TResult? Function()?  pause,TResult? Function()?  resume,TResult? Function( String skinId)?  setSkin,}) {final _that = this;
switch (_that) {
case StartLevel() when startLevel != null:
return startLevel(_that.levelId);case ApplyBooster() when applyBooster != null:
return applyBooster(_that.boosterId);case SetOptions() when setOptions != null:
return setOptions(_that.sound,_that.haptics,_that.reduceMotion);case PauseCommand() when pause != null:
return pause();case ResumeCommand() when resume != null:
return resume();case SetSkin() when setSkin != null:
return setSkin(_that.skinId);case _:
  return null;

}
}

}

/// @nodoc


class StartLevel implements BridgeCommand {
  const StartLevel({required this.levelId});
  

 final  String levelId;

/// Create a copy of BridgeCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartLevelCopyWith<StartLevel> get copyWith => _$StartLevelCopyWithImpl<StartLevel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartLevel&&(identical(other.levelId, levelId) || other.levelId == levelId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,levelId);
}

@override
String toString() {
    return 'BridgeCommand.startLevel(levelId: $levelId)';
}


}

/// @nodoc
abstract mixin class $StartLevelCopyWith<$Res> implements $BridgeCommandCopyWith<$Res> {
  factory $StartLevelCopyWith(StartLevel value, $Res Function(StartLevel) _then) = _$StartLevelCopyWithImpl;
@useResult
$Res call({
 String levelId
});




}
/// @nodoc
class _$StartLevelCopyWithImpl<$Res>
    implements $StartLevelCopyWith<$Res> {
  _$StartLevelCopyWithImpl(this._self, this._then);

  final StartLevel _self;
  final $Res Function(StartLevel) _then;

/// Create a copy of BridgeCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? levelId = null,}) {
  return _then(StartLevel(
levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ApplyBooster implements BridgeCommand {
  const ApplyBooster({required this.boosterId});
  

 final  String boosterId;

/// Create a copy of BridgeCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplyBoosterCopyWith<ApplyBooster> get copyWith => _$ApplyBoosterCopyWithImpl<ApplyBooster>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplyBooster&&(identical(other.boosterId, boosterId) || other.boosterId == boosterId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,boosterId);
}

@override
String toString() {
    return 'BridgeCommand.applyBooster(boosterId: $boosterId)';
}


}

/// @nodoc
abstract mixin class $ApplyBoosterCopyWith<$Res> implements $BridgeCommandCopyWith<$Res> {
  factory $ApplyBoosterCopyWith(ApplyBooster value, $Res Function(ApplyBooster) _then) = _$ApplyBoosterCopyWithImpl;
@useResult
$Res call({
 String boosterId
});




}
/// @nodoc
class _$ApplyBoosterCopyWithImpl<$Res>
    implements $ApplyBoosterCopyWith<$Res> {
  _$ApplyBoosterCopyWithImpl(this._self, this._then);

  final ApplyBooster _self;
  final $Res Function(ApplyBooster) _then;

/// Create a copy of BridgeCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? boosterId = null,}) {
  return _then(ApplyBooster(
boosterId: null == boosterId ? _self.boosterId : boosterId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SetOptions implements BridgeCommand {
  const SetOptions({required this.sound, required this.haptics, required this.reduceMotion});
  

 final  bool sound;
 final  bool haptics;
 final  bool reduceMotion;

/// Create a copy of BridgeCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetOptionsCopyWith<SetOptions> get copyWith => _$SetOptionsCopyWithImpl<SetOptions>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetOptions&&(identical(other.sound, sound) || other.sound == sound)&&(identical(other.haptics, haptics) || other.haptics == haptics)&&(identical(other.reduceMotion, reduceMotion) || other.reduceMotion == reduceMotion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sound,haptics,reduceMotion);
}

@override
String toString() {
    return 'BridgeCommand.setOptions(sound: $sound, haptics: $haptics, reduceMotion: $reduceMotion)';
}


}

/// @nodoc
abstract mixin class $SetOptionsCopyWith<$Res> implements $BridgeCommandCopyWith<$Res> {
  factory $SetOptionsCopyWith(SetOptions value, $Res Function(SetOptions) _then) = _$SetOptionsCopyWithImpl;
@useResult
$Res call({
 bool sound, bool haptics, bool reduceMotion
});




}
/// @nodoc
class _$SetOptionsCopyWithImpl<$Res>
    implements $SetOptionsCopyWith<$Res> {
  _$SetOptionsCopyWithImpl(this._self, this._then);

  final SetOptions _self;
  final $Res Function(SetOptions) _then;

/// Create a copy of BridgeCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sound = null,Object? haptics = null,Object? reduceMotion = null,}) {
  return _then(SetOptions(
sound: null == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as bool,haptics: null == haptics ? _self.haptics : haptics // ignore: cast_nullable_to_non_nullable
as bool,reduceMotion: null == reduceMotion ? _self.reduceMotion : reduceMotion // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class PauseCommand implements BridgeCommand {
  const PauseCommand();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PauseCommand);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BridgeCommand.pause()';
}


}




/// @nodoc


class ResumeCommand implements BridgeCommand {
  const ResumeCommand();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumeCommand);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BridgeCommand.resume()';
}


}




/// @nodoc


class SetSkin implements BridgeCommand {
  const SetSkin({required this.skinId});
  

 final  String skinId;

/// Create a copy of BridgeCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetSkinCopyWith<SetSkin> get copyWith => _$SetSkinCopyWithImpl<SetSkin>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetSkin&&(identical(other.skinId, skinId) || other.skinId == skinId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,skinId);
}

@override
String toString() {
    return 'BridgeCommand.setSkin(skinId: $skinId)';
}


}

/// @nodoc
abstract mixin class $SetSkinCopyWith<$Res> implements $BridgeCommandCopyWith<$Res> {
  factory $SetSkinCopyWith(SetSkin value, $Res Function(SetSkin) _then) = _$SetSkinCopyWithImpl;
@useResult
$Res call({
 String skinId
});




}
/// @nodoc
class _$SetSkinCopyWithImpl<$Res>
    implements $SetSkinCopyWith<$Res> {
  _$SetSkinCopyWithImpl(this._self, this._then);

  final SetSkin _self;
  final $Res Function(SetSkin) _then;

/// Create a copy of BridgeCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? skinId = null,}) {
  return _then(SetSkin(
skinId: null == skinId ? _self.skinId : skinId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BridgeEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BridgeEvent()';
}


}

/// @nodoc
class $BridgeEventCopyWith<$Res>  {
$BridgeEventCopyWith(BridgeEvent _, $Res Function(BridgeEvent) __);
}


/// Adds pattern-matching-related methods to [BridgeEvent].
extension BridgeEventPatterns on BridgeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BridgeEventReady value)?  ready,TResult Function( BridgeEventCleared value)?  cleared,TResult Function( BridgeEventPauseRequested value)?  pauseRequested,TResult Function( BridgeEventFailed value)?  failed,TResult Function( BridgeEventTelemetry value)?  telemetry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BridgeEventReady() when ready != null:
return ready(_that);case BridgeEventCleared() when cleared != null:
return cleared(_that);case BridgeEventPauseRequested() when pauseRequested != null:
return pauseRequested(_that);case BridgeEventFailed() when failed != null:
return failed(_that);case BridgeEventTelemetry() when telemetry != null:
return telemetry(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BridgeEventReady value)  ready,required TResult Function( BridgeEventCleared value)  cleared,required TResult Function( BridgeEventPauseRequested value)  pauseRequested,required TResult Function( BridgeEventFailed value)  failed,required TResult Function( BridgeEventTelemetry value)  telemetry,}){
final _that = this;
switch (_that) {
case BridgeEventReady():
return ready(_that);case BridgeEventCleared():
return cleared(_that);case BridgeEventPauseRequested():
return pauseRequested(_that);case BridgeEventFailed():
return failed(_that);case BridgeEventTelemetry():
return telemetry(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BridgeEventReady value)?  ready,TResult? Function( BridgeEventCleared value)?  cleared,TResult? Function( BridgeEventPauseRequested value)?  pauseRequested,TResult? Function( BridgeEventFailed value)?  failed,TResult? Function( BridgeEventTelemetry value)?  telemetry,}){
final _that = this;
switch (_that) {
case BridgeEventReady() when ready != null:
return ready(_that);case BridgeEventCleared() when cleared != null:
return cleared(_that);case BridgeEventPauseRequested() when pauseRequested != null:
return pauseRequested(_that);case BridgeEventFailed() when failed != null:
return failed(_that);case BridgeEventTelemetry() when telemetry != null:
return telemetry(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String levelId)?  ready,TResult Function( String levelId,  int sparks)?  cleared,TResult Function()?  pauseRequested,TResult Function( String levelId,  String reason)?  failed,TResult Function( String name,  Map<String, Object?> fields)?  telemetry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BridgeEventReady() when ready != null:
return ready(_that.levelId);case BridgeEventCleared() when cleared != null:
return cleared(_that.levelId,_that.sparks);case BridgeEventPauseRequested() when pauseRequested != null:
return pauseRequested();case BridgeEventFailed() when failed != null:
return failed(_that.levelId,_that.reason);case BridgeEventTelemetry() when telemetry != null:
return telemetry(_that.name,_that.fields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String levelId)  ready,required TResult Function( String levelId,  int sparks)  cleared,required TResult Function()  pauseRequested,required TResult Function( String levelId,  String reason)  failed,required TResult Function( String name,  Map<String, Object?> fields)  telemetry,}) {final _that = this;
switch (_that) {
case BridgeEventReady():
return ready(_that.levelId);case BridgeEventCleared():
return cleared(_that.levelId,_that.sparks);case BridgeEventPauseRequested():
return pauseRequested();case BridgeEventFailed():
return failed(_that.levelId,_that.reason);case BridgeEventTelemetry():
return telemetry(_that.name,_that.fields);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String levelId)?  ready,TResult? Function( String levelId,  int sparks)?  cleared,TResult? Function()?  pauseRequested,TResult? Function( String levelId,  String reason)?  failed,TResult? Function( String name,  Map<String, Object?> fields)?  telemetry,}) {final _that = this;
switch (_that) {
case BridgeEventReady() when ready != null:
return ready(_that.levelId);case BridgeEventCleared() when cleared != null:
return cleared(_that.levelId,_that.sparks);case BridgeEventPauseRequested() when pauseRequested != null:
return pauseRequested();case BridgeEventFailed() when failed != null:
return failed(_that.levelId,_that.reason);case BridgeEventTelemetry() when telemetry != null:
return telemetry(_that.name,_that.fields);case _:
  return null;

}
}

}

/// @nodoc


class BridgeEventReady implements BridgeEvent {
  const BridgeEventReady({required this.levelId});
  

 final  String levelId;

/// Create a copy of BridgeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BridgeEventReadyCopyWith<BridgeEventReady> get copyWith => _$BridgeEventReadyCopyWithImpl<BridgeEventReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeEventReady&&(identical(other.levelId, levelId) || other.levelId == levelId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,levelId);
}

@override
String toString() {
    return 'BridgeEvent.ready(levelId: $levelId)';
}


}

/// @nodoc
abstract mixin class $BridgeEventReadyCopyWith<$Res> implements $BridgeEventCopyWith<$Res> {
  factory $BridgeEventReadyCopyWith(BridgeEventReady value, $Res Function(BridgeEventReady) _then) = _$BridgeEventReadyCopyWithImpl;
@useResult
$Res call({
 String levelId
});




}
/// @nodoc
class _$BridgeEventReadyCopyWithImpl<$Res>
    implements $BridgeEventReadyCopyWith<$Res> {
  _$BridgeEventReadyCopyWithImpl(this._self, this._then);

  final BridgeEventReady _self;
  final $Res Function(BridgeEventReady) _then;

/// Create a copy of BridgeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? levelId = null,}) {
  return _then(BridgeEventReady(
levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BridgeEventCleared implements BridgeEvent {
  const BridgeEventCleared({required this.levelId, required this.sparks});
  

 final  String levelId;
 final  int sparks;

/// Create a copy of BridgeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BridgeEventClearedCopyWith<BridgeEventCleared> get copyWith => _$BridgeEventClearedCopyWithImpl<BridgeEventCleared>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeEventCleared&&(identical(other.levelId, levelId) || other.levelId == levelId)&&(identical(other.sparks, sparks) || other.sparks == sparks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,levelId,sparks);
}

@override
String toString() {
    return 'BridgeEvent.cleared(levelId: $levelId, sparks: $sparks)';
}


}

/// @nodoc
abstract mixin class $BridgeEventClearedCopyWith<$Res> implements $BridgeEventCopyWith<$Res> {
  factory $BridgeEventClearedCopyWith(BridgeEventCleared value, $Res Function(BridgeEventCleared) _then) = _$BridgeEventClearedCopyWithImpl;
@useResult
$Res call({
 String levelId, int sparks
});




}
/// @nodoc
class _$BridgeEventClearedCopyWithImpl<$Res>
    implements $BridgeEventClearedCopyWith<$Res> {
  _$BridgeEventClearedCopyWithImpl(this._self, this._then);

  final BridgeEventCleared _self;
  final $Res Function(BridgeEventCleared) _then;

/// Create a copy of BridgeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? levelId = null,Object? sparks = null,}) {
  return _then(BridgeEventCleared(
levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String,sparks: null == sparks ? _self.sparks : sparks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BridgeEventPauseRequested implements BridgeEvent {
  const BridgeEventPauseRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeEventPauseRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BridgeEvent.pauseRequested()';
}


}




/// @nodoc


class BridgeEventFailed implements BridgeEvent {
  const BridgeEventFailed({required this.levelId, required this.reason});
  

 final  String levelId;
 final  String reason;

/// Create a copy of BridgeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BridgeEventFailedCopyWith<BridgeEventFailed> get copyWith => _$BridgeEventFailedCopyWithImpl<BridgeEventFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeEventFailed&&(identical(other.levelId, levelId) || other.levelId == levelId)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,levelId,reason);
}

@override
String toString() {
    return 'BridgeEvent.failed(levelId: $levelId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $BridgeEventFailedCopyWith<$Res> implements $BridgeEventCopyWith<$Res> {
  factory $BridgeEventFailedCopyWith(BridgeEventFailed value, $Res Function(BridgeEventFailed) _then) = _$BridgeEventFailedCopyWithImpl;
@useResult
$Res call({
 String levelId, String reason
});




}
/// @nodoc
class _$BridgeEventFailedCopyWithImpl<$Res>
    implements $BridgeEventFailedCopyWith<$Res> {
  _$BridgeEventFailedCopyWithImpl(this._self, this._then);

  final BridgeEventFailed _self;
  final $Res Function(BridgeEventFailed) _then;

/// Create a copy of BridgeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? levelId = null,Object? reason = null,}) {
  return _then(BridgeEventFailed(
levelId: null == levelId ? _self.levelId : levelId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BridgeEventTelemetry implements BridgeEvent {
  const BridgeEventTelemetry({required this.name, required  Map<String, Object?> fields}): _fields = fields;
  

 final  String name;
 final  Map<String, Object?> _fields;
 Map<String, Object?> get fields {
  if (_fields is EqualUnmodifiableMapView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fields);
}


/// Create a copy of BridgeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BridgeEventTelemetryCopyWith<BridgeEventTelemetry> get copyWith => _$BridgeEventTelemetryCopyWithImpl<BridgeEventTelemetry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeEventTelemetry&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.fields, _fields));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_fields));
}

@override
String toString() {
    return 'BridgeEvent.telemetry(name: $name, fields: $fields)';
}


}

/// @nodoc
abstract mixin class $BridgeEventTelemetryCopyWith<$Res> implements $BridgeEventCopyWith<$Res> {
  factory $BridgeEventTelemetryCopyWith(BridgeEventTelemetry value, $Res Function(BridgeEventTelemetry) _then) = _$BridgeEventTelemetryCopyWithImpl;
@useResult
$Res call({
 String name, Map<String, Object?> fields
});




}
/// @nodoc
class _$BridgeEventTelemetryCopyWithImpl<$Res>
    implements $BridgeEventTelemetryCopyWith<$Res> {
  _$BridgeEventTelemetryCopyWithImpl(this._self, this._then);

  final BridgeEventTelemetry _self;
  final $Res Function(BridgeEventTelemetry) _then;

/// Create a copy of BridgeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? fields = null,}) {
  return _then(BridgeEventTelemetry(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}


}

// dart format on
