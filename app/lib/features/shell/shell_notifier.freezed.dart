// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shell_notifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShellState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShellState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ShellState()';
}


}

/// @nodoc
class $ShellStateCopyWith<$Res>  {
$ShellStateCopyWith(ShellState _, $Res Function(ShellState) __);
}


/// Adds pattern-matching-related methods to [ShellState].
extension ShellStatePatterns on ShellState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ShellLoading value)?  loading,TResult Function( ShellReady value)?  ready,TResult Function( ShellFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ShellLoading() when loading != null:
return loading(_that);case ShellReady() when ready != null:
return ready(_that);case ShellFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ShellLoading value)  loading,required TResult Function( ShellReady value)  ready,required TResult Function( ShellFailed value)  failed,}){
final _that = this;
switch (_that) {
case ShellLoading():
return loading(_that);case ShellReady():
return ready(_that);case ShellFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ShellLoading value)?  loading,TResult? Function( ShellReady value)?  ready,TResult? Function( ShellFailed value)?  failed,}){
final _that = this;
switch (_that) {
case ShellLoading() when loading != null:
return loading(_that);case ShellReady() when ready != null:
return ready(_that);case ShellFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  ready,TResult Function( Object error)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ShellLoading() when loading != null:
return loading();case ShellReady() when ready != null:
return ready();case ShellFailed() when failed != null:
return failed(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  ready,required TResult Function( Object error)  failed,}) {final _that = this;
switch (_that) {
case ShellLoading():
return loading();case ShellReady():
return ready();case ShellFailed():
return failed(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  ready,TResult? Function( Object error)?  failed,}) {final _that = this;
switch (_that) {
case ShellLoading() when loading != null:
return loading();case ShellReady() when ready != null:
return ready();case ShellFailed() when failed != null:
return failed(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class ShellLoading implements ShellState {
  const ShellLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShellLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ShellState.loading()';
}


}




/// @nodoc


class ShellReady implements ShellState {
  const ShellReady();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShellReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ShellState.ready()';
}


}




/// @nodoc


class ShellFailed implements ShellState {
  const ShellFailed(this.error);
  

 final  Object error;

/// Create a copy of ShellState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShellFailedCopyWith<ShellFailed> get copyWith => _$ShellFailedCopyWithImpl<ShellFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShellFailed&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(error));
}

@override
String toString() {
    return 'ShellState.failed(error: $error)';
}


}

/// @nodoc
abstract mixin class $ShellFailedCopyWith<$Res> implements $ShellStateCopyWith<$Res> {
  factory $ShellFailedCopyWith(ShellFailed value, $Res Function(ShellFailed) _then) = _$ShellFailedCopyWithImpl;
@useResult
$Res call({
 Object error
});




}
/// @nodoc
class _$ShellFailedCopyWithImpl<$Res>
    implements $ShellFailedCopyWith<$Res> {
  _$ShellFailedCopyWithImpl(this._self, this._then);

  final ShellFailed _self;
  final $Res Function(ShellFailed) _then;

/// Create a copy of ShellState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(ShellFailed(
null == error ? _self.error : error ,
  ));
}


}

// dart format on
