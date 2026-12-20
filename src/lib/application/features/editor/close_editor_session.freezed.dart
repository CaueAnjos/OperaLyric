// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'close_editor_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CloseEditorSessionRequest {


/// Create a copy of CloseEditorSessionRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CloseEditorSessionRequestCopyWith<CloseEditorSessionRequest> get copyWith => _$CloseEditorSessionRequestCopyWithImpl<CloseEditorSessionRequest>(this as CloseEditorSessionRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CloseEditorSessionRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CloseEditorSessionRequest&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.force, _this.force) || other.force == _this.force));
}


@override
int get hashCode {
  final _this = this as CloseEditorSessionRequest;
  return Object.hash(runtimeType,_this.session,_this.force);
}

@override
String toString() {
  final _this = this as CloseEditorSessionRequest;
  return 'CloseEditorSessionRequest(session: ${_this.session}, force: ${_this.force})';
}


}

/// @nodoc
abstract mixin class $CloseEditorSessionRequestCopyWith<$Res>  {
  factory $CloseEditorSessionRequestCopyWith(CloseEditorSessionRequest value, $Res Function(CloseEditorSessionRequest) _then) = _$CloseEditorSessionRequestCopyWithImpl;
@useResult
$Res call({
 EditorSession session, bool force
});


$EditorSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$CloseEditorSessionRequestCopyWithImpl<$Res>
    implements $CloseEditorSessionRequestCopyWith<$Res> {
  _$CloseEditorSessionRequestCopyWithImpl(this._self, this._then);

  final CloseEditorSessionRequest _self;
  final $Res Function(CloseEditorSessionRequest) _then;

/// Create a copy of CloseEditorSessionRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = null,Object? force = null,}) {
  return _then(CloseEditorSessionRequest(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as EditorSession,force: null == force ? _self.force : force // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CloseEditorSessionRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EditorSessionCopyWith<$Res> get session {
  
  return $EditorSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}



/// @nodoc
mixin _$CloseEditorSessionResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CloseEditorSessionResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CloseEditorSessionResult()';
}


}

/// @nodoc
class $CloseEditorSessionResultCopyWith<$Res>  {
$CloseEditorSessionResultCopyWith(CloseEditorSessionResult _, $Res Function(CloseEditorSessionResult) __);
}


/// Adds pattern-matching-related methods to [CloseEditorSessionResult].
extension CloseEditorSessionResultPatterns on CloseEditorSessionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CloseEditorSessionSuccess value)?  success,TResult Function( CloseEditorSessionUnsavedChanges value)?  unsavedChanges,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CloseEditorSessionSuccess() when success != null:
return success(_that);case CloseEditorSessionUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CloseEditorSessionSuccess value)  success,required TResult Function( CloseEditorSessionUnsavedChanges value)  unsavedChanges,}){
final _that = this;
switch (_that) {
case CloseEditorSessionSuccess():
return success(_that);case CloseEditorSessionUnsavedChanges():
return unsavedChanges(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CloseEditorSessionSuccess value)?  success,TResult? Function( CloseEditorSessionUnsavedChanges value)?  unsavedChanges,}){
final _that = this;
switch (_that) {
case CloseEditorSessionSuccess() when success != null:
return success(_that);case CloseEditorSessionUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  success,TResult Function()?  unsavedChanges,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CloseEditorSessionSuccess() when success != null:
return success();case CloseEditorSessionUnsavedChanges() when unsavedChanges != null:
return unsavedChanges();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  success,required TResult Function()  unsavedChanges,}) {final _that = this;
switch (_that) {
case CloseEditorSessionSuccess():
return success();case CloseEditorSessionUnsavedChanges():
return unsavedChanges();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  success,TResult? Function()?  unsavedChanges,}) {final _that = this;
switch (_that) {
case CloseEditorSessionSuccess() when success != null:
return success();case CloseEditorSessionUnsavedChanges() when unsavedChanges != null:
return unsavedChanges();case _:
  return null;

}
}

}

/// @nodoc


class CloseEditorSessionSuccess implements CloseEditorSessionResult {
  const CloseEditorSessionSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CloseEditorSessionSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CloseEditorSessionResult.success()';
}


}




/// @nodoc


class CloseEditorSessionUnsavedChanges implements CloseEditorSessionResult {
  const CloseEditorSessionUnsavedChanges();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CloseEditorSessionUnsavedChanges);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CloseEditorSessionResult.unsavedChanges()';
}


}




// dart format on
