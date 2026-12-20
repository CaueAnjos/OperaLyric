// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_deck_for_edit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OpenDeckForEditRequest {


/// Create a copy of OpenDeckForEditRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenDeckForEditRequestCopyWith<OpenDeckForEditRequest> get copyWith => _$OpenDeckForEditRequestCopyWithImpl<OpenDeckForEditRequest>(this as OpenDeckForEditRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OpenDeckForEditRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDeckForEditRequest&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.deck, _this.deck) || other.deck == _this.deck));
}


@override
int get hashCode {
  final _this = this as OpenDeckForEditRequest;
  return Object.hash(runtimeType,_this.session,_this.deck);
}

@override
String toString() {
  final _this = this as OpenDeckForEditRequest;
  return 'OpenDeckForEditRequest(session: ${_this.session}, deck: ${_this.deck})';
}


}

/// @nodoc
abstract mixin class $OpenDeckForEditRequestCopyWith<$Res>  {
  factory $OpenDeckForEditRequestCopyWith(OpenDeckForEditRequest value, $Res Function(OpenDeckForEditRequest) _then) = _$OpenDeckForEditRequestCopyWithImpl;
@useResult
$Res call({
 EditorSession? session, Deck? deck
});


$EditorSessionCopyWith<$Res>? get session;$DeckCopyWith<$Res>? get deck;

}
/// @nodoc
class _$OpenDeckForEditRequestCopyWithImpl<$Res>
    implements $OpenDeckForEditRequestCopyWith<$Res> {
  _$OpenDeckForEditRequestCopyWithImpl(this._self, this._then);

  final OpenDeckForEditRequest _self;
  final $Res Function(OpenDeckForEditRequest) _then;

/// Create a copy of OpenDeckForEditRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = freezed,Object? deck = freezed,}) {
  return _then(OpenDeckForEditRequest(
freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as EditorSession?,freezed == deck ? _self.deck : deck // ignore: cast_nullable_to_non_nullable
as Deck?,
  ));
}
/// Create a copy of OpenDeckForEditRequest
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
}/// Create a copy of OpenDeckForEditRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res>? get deck {
    if (_self.deck == null) {
    return null;
  }

  return $DeckCopyWith<$Res>(_self.deck!, (value) {
    return _then(_self.copyWith(deck: value));
  });
}
}



/// @nodoc
mixin _$OpenDeckForEditResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDeckForEditResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OpenDeckForEditResult()';
}


}

/// @nodoc
class $OpenDeckForEditResultCopyWith<$Res>  {
$OpenDeckForEditResultCopyWith(OpenDeckForEditResult _, $Res Function(OpenDeckForEditResult) __);
}


/// Adds pattern-matching-related methods to [OpenDeckForEditResult].
extension OpenDeckForEditResultPatterns on OpenDeckForEditResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OpenDeckForEditUnsavedChanges value)?  unsavedChanges,TResult Function( OpenDeckForEditSuccess value)?  success,TResult Function( OpenDeckForEditCancelled value)?  cancelled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OpenDeckForEditUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that);case OpenDeckForEditSuccess() when success != null:
return success(_that);case OpenDeckForEditCancelled() when cancelled != null:
return cancelled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OpenDeckForEditUnsavedChanges value)  unsavedChanges,required TResult Function( OpenDeckForEditSuccess value)  success,required TResult Function( OpenDeckForEditCancelled value)  cancelled,}){
final _that = this;
switch (_that) {
case OpenDeckForEditUnsavedChanges():
return unsavedChanges(_that);case OpenDeckForEditSuccess():
return success(_that);case OpenDeckForEditCancelled():
return cancelled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OpenDeckForEditUnsavedChanges value)?  unsavedChanges,TResult? Function( OpenDeckForEditSuccess value)?  success,TResult? Function( OpenDeckForEditCancelled value)?  cancelled,}){
final _that = this;
switch (_that) {
case OpenDeckForEditUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that);case OpenDeckForEditSuccess() when success != null:
return success(_that);case OpenDeckForEditCancelled() when cancelled != null:
return cancelled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unsavedChanges,TResult Function( EditorSession session)?  success,TResult Function()?  cancelled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OpenDeckForEditUnsavedChanges() when unsavedChanges != null:
return unsavedChanges();case OpenDeckForEditSuccess() when success != null:
return success(_that.session);case OpenDeckForEditCancelled() when cancelled != null:
return cancelled();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unsavedChanges,required TResult Function( EditorSession session)  success,required TResult Function()  cancelled,}) {final _that = this;
switch (_that) {
case OpenDeckForEditUnsavedChanges():
return unsavedChanges();case OpenDeckForEditSuccess():
return success(_that.session);case OpenDeckForEditCancelled():
return cancelled();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unsavedChanges,TResult? Function( EditorSession session)?  success,TResult? Function()?  cancelled,}) {final _that = this;
switch (_that) {
case OpenDeckForEditUnsavedChanges() when unsavedChanges != null:
return unsavedChanges();case OpenDeckForEditSuccess() when success != null:
return success(_that.session);case OpenDeckForEditCancelled() when cancelled != null:
return cancelled();case _:
  return null;

}
}

}

/// @nodoc


class OpenDeckForEditUnsavedChanges implements OpenDeckForEditResult {
  const OpenDeckForEditUnsavedChanges();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDeckForEditUnsavedChanges);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OpenDeckForEditResult.unsavedChanges()';
}


}




/// @nodoc


class OpenDeckForEditSuccess implements OpenDeckForEditResult {
  const OpenDeckForEditSuccess(this.session);
  

 final  EditorSession session;

/// Create a copy of OpenDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenDeckForEditSuccessCopyWith<OpenDeckForEditSuccess> get copyWith => _$OpenDeckForEditSuccessCopyWithImpl<OpenDeckForEditSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDeckForEditSuccess&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode {
    return Object.hash(runtimeType,session);
}

@override
String toString() {
    return 'OpenDeckForEditResult.success(session: $session)';
}


}

/// @nodoc
abstract mixin class $OpenDeckForEditSuccessCopyWith<$Res> implements $OpenDeckForEditResultCopyWith<$Res> {
  factory $OpenDeckForEditSuccessCopyWith(OpenDeckForEditSuccess value, $Res Function(OpenDeckForEditSuccess) _then) = _$OpenDeckForEditSuccessCopyWithImpl;
@useResult
$Res call({
 EditorSession session
});


$EditorSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$OpenDeckForEditSuccessCopyWithImpl<$Res>
    implements $OpenDeckForEditSuccessCopyWith<$Res> {
  _$OpenDeckForEditSuccessCopyWithImpl(this._self, this._then);

  final OpenDeckForEditSuccess _self;
  final $Res Function(OpenDeckForEditSuccess) _then;

/// Create a copy of OpenDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(OpenDeckForEditSuccess(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as EditorSession,
  ));
}

/// Create a copy of OpenDeckForEditResult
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


class OpenDeckForEditCancelled implements OpenDeckForEditResult {
  const OpenDeckForEditCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDeckForEditCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OpenDeckForEditResult.cancelled()';
}


}




// dart format on
