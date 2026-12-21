// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_new_deck.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateNewDeckRequest {


/// Create a copy of CreateNewDeckRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateNewDeckRequestCopyWith<CreateNewDeckRequest> get copyWith => _$CreateNewDeckRequestCopyWithImpl<CreateNewDeckRequest>(this as CreateNewDeckRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreateNewDeckRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewDeckRequest&&(identical(other.session, _this.session) || other.session == _this.session));
}


@override
int get hashCode {
  final _this = this as CreateNewDeckRequest;
  return Object.hash(runtimeType,_this.session);
}

@override
String toString() {
  final _this = this as CreateNewDeckRequest;
  return 'CreateNewDeckRequest(session: ${_this.session})';
}


}

/// @nodoc
abstract mixin class $CreateNewDeckRequestCopyWith<$Res>  {
  factory $CreateNewDeckRequestCopyWith(CreateNewDeckRequest value, $Res Function(CreateNewDeckRequest) _then) = _$CreateNewDeckRequestCopyWithImpl;
@useResult
$Res call({
 EditorSession? session
});


$EditorSessionCopyWith<$Res>? get session;

}
/// @nodoc
class _$CreateNewDeckRequestCopyWithImpl<$Res>
    implements $CreateNewDeckRequestCopyWith<$Res> {
  _$CreateNewDeckRequestCopyWithImpl(this._self, this._then);

  final CreateNewDeckRequest _self;
  final $Res Function(CreateNewDeckRequest) _then;

/// Create a copy of CreateNewDeckRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = freezed,}) {
  return _then(CreateNewDeckRequest(
freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as EditorSession?,
  ));
}
/// Create a copy of CreateNewDeckRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EditorSessionCopyWith<$Res>? get session {
    if (_self.session == null) {
    return null;
  }

  return $EditorSessionCopyWith<$Res>(_self.session!, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}



/// @nodoc
mixin _$CreateNewDeckResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewDeckResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CreateNewDeckResult()';
}


}

/// @nodoc
class $CreateNewDeckResultCopyWith<$Res>  {
$CreateNewDeckResultCopyWith(CreateNewDeckResult _, $Res Function(CreateNewDeckResult) __);
}


/// Adds pattern-matching-related methods to [CreateNewDeckResult].
extension CreateNewDeckResultPatterns on CreateNewDeckResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CreateNewDeckSuccess value)?  success,TResult Function( CreateNewDeckUnsavedChanges value)?  unsavedChanges,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CreateNewDeckSuccess() when success != null:
return success(_that);case CreateNewDeckUnsavedChanges() when unsavedChanges != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CreateNewDeckSuccess value)  success,required TResult Function( CreateNewDeckUnsavedChanges value)  unsavedChanges,}){
final _that = this;
switch (_that) {
case CreateNewDeckSuccess():
return success(_that);case CreateNewDeckUnsavedChanges():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CreateNewDeckSuccess value)?  success,TResult? Function( CreateNewDeckUnsavedChanges value)?  unsavedChanges,}){
final _that = this;
switch (_that) {
case CreateNewDeckSuccess() when success != null:
return success(_that);case CreateNewDeckUnsavedChanges() when unsavedChanges != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( EditorSession session)?  success,TResult Function()?  unsavedChanges,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CreateNewDeckSuccess() when success != null:
return success(_that.session);case CreateNewDeckUnsavedChanges() when unsavedChanges != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( EditorSession session)  success,required TResult Function()  unsavedChanges,}) {final _that = this;
switch (_that) {
case CreateNewDeckSuccess():
return success(_that.session);case CreateNewDeckUnsavedChanges():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( EditorSession session)?  success,TResult? Function()?  unsavedChanges,}) {final _that = this;
switch (_that) {
case CreateNewDeckSuccess() when success != null:
return success(_that.session);case CreateNewDeckUnsavedChanges() when unsavedChanges != null:
return unsavedChanges();case _:
  return null;

}
}

}

/// @nodoc


class CreateNewDeckSuccess implements CreateNewDeckResult {
  const CreateNewDeckSuccess(this.session);
  

 final  EditorSession session;

/// Create a copy of CreateNewDeckResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateNewDeckSuccessCopyWith<CreateNewDeckSuccess> get copyWith => _$CreateNewDeckSuccessCopyWithImpl<CreateNewDeckSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewDeckSuccess&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode {
    return Object.hash(runtimeType,session);
}

@override
String toString() {
    return 'CreateNewDeckResult.success(session: $session)';
}


}

/// @nodoc
abstract mixin class $CreateNewDeckSuccessCopyWith<$Res> implements $CreateNewDeckResultCopyWith<$Res> {
  factory $CreateNewDeckSuccessCopyWith(CreateNewDeckSuccess value, $Res Function(CreateNewDeckSuccess) _then) = _$CreateNewDeckSuccessCopyWithImpl;
@useResult
$Res call({
 EditorSession session
});


$EditorSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$CreateNewDeckSuccessCopyWithImpl<$Res>
    implements $CreateNewDeckSuccessCopyWith<$Res> {
  _$CreateNewDeckSuccessCopyWithImpl(this._self, this._then);

  final CreateNewDeckSuccess _self;
  final $Res Function(CreateNewDeckSuccess) _then;

/// Create a copy of CreateNewDeckResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(CreateNewDeckSuccess(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as EditorSession,
  ));
}

/// Create a copy of CreateNewDeckResult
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


class CreateNewDeckUnsavedChanges implements CreateNewDeckResult {
  const CreateNewDeckUnsavedChanges();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewDeckUnsavedChanges);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CreateNewDeckResult.unsavedChanges()';
}


}




// dart format on
