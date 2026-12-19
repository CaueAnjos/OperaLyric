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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CloseEditorSessionRequest&&(identical(other.force, _this.force) || other.force == _this.force));
}


@override
int get hashCode {
  final _this = this as CloseEditorSessionRequest;
  return Object.hash(runtimeType,_this.force);
}

@override
String toString() {
  final _this = this as CloseEditorSessionRequest;
  return 'CloseEditorSessionRequest(force: ${_this.force})';
}


}

/// @nodoc
abstract mixin class $CloseEditorSessionRequestCopyWith<$Res>  {
  factory $CloseEditorSessionRequestCopyWith(CloseEditorSessionRequest value, $Res Function(CloseEditorSessionRequest) _then) = _$CloseEditorSessionRequestCopyWithImpl;
@useResult
$Res call({
 bool force
});




}
/// @nodoc
class _$CloseEditorSessionRequestCopyWithImpl<$Res>
    implements $CloseEditorSessionRequestCopyWith<$Res> {
  _$CloseEditorSessionRequestCopyWithImpl(this._self, this._then);

  final CloseEditorSessionRequest _self;
  final $Res Function(CloseEditorSessionRequest) _then;

/// Create a copy of CloseEditorSessionRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? force = null,}) {
  return _then(CloseEditorSessionRequest(
force: null == force ? _self.force : force // ignore: cast_nullable_to_non_nullable
as bool,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  success,TResult Function( Deck editing)?  unsavedChanges,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CloseEditorSessionSuccess() when success != null:
return success();case CloseEditorSessionUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that.editing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  success,required TResult Function( Deck editing)  unsavedChanges,}) {final _that = this;
switch (_that) {
case CloseEditorSessionSuccess():
return success();case CloseEditorSessionUnsavedChanges():
return unsavedChanges(_that.editing);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  success,TResult? Function( Deck editing)?  unsavedChanges,}) {final _that = this;
switch (_that) {
case CloseEditorSessionSuccess() when success != null:
return success();case CloseEditorSessionUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that.editing);case _:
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
  const CloseEditorSessionUnsavedChanges({required this.editing});
  

 final  Deck editing;

/// Create a copy of CloseEditorSessionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CloseEditorSessionUnsavedChangesCopyWith<CloseEditorSessionUnsavedChanges> get copyWith => _$CloseEditorSessionUnsavedChangesCopyWithImpl<CloseEditorSessionUnsavedChanges>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CloseEditorSessionUnsavedChanges&&(identical(other.editing, editing) || other.editing == editing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,editing);
}

@override
String toString() {
    return 'CloseEditorSessionResult.unsavedChanges(editing: $editing)';
}


}

/// @nodoc
abstract mixin class $CloseEditorSessionUnsavedChangesCopyWith<$Res> implements $CloseEditorSessionResultCopyWith<$Res> {
  factory $CloseEditorSessionUnsavedChangesCopyWith(CloseEditorSessionUnsavedChanges value, $Res Function(CloseEditorSessionUnsavedChanges) _then) = _$CloseEditorSessionUnsavedChangesCopyWithImpl;
@useResult
$Res call({
 Deck editing
});


$DeckCopyWith<$Res> get editing;

}
/// @nodoc
class _$CloseEditorSessionUnsavedChangesCopyWithImpl<$Res>
    implements $CloseEditorSessionUnsavedChangesCopyWith<$Res> {
  _$CloseEditorSessionUnsavedChangesCopyWithImpl(this._self, this._then);

  final CloseEditorSessionUnsavedChanges _self;
  final $Res Function(CloseEditorSessionUnsavedChanges) _then;

/// Create a copy of CloseEditorSessionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? editing = null,}) {
  return _then(CloseEditorSessionUnsavedChanges(
editing: null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as Deck,
  ));
}

/// Create a copy of CloseEditorSessionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get editing {
  
  return $DeckCopyWith<$Res>(_self.editing, (value) {
    return _then(_self.copyWith(editing: value));
  });
}
}

// dart format on
