// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'select_deck_for_edit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SelectDeckForEditRequest {


/// Create a copy of SelectDeckForEditRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectDeckForEditRequestCopyWith<SelectDeckForEditRequest> get copyWith => _$SelectDeckForEditRequestCopyWithImpl<SelectDeckForEditRequest>(this as SelectDeckForEditRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SelectDeckForEditRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectDeckForEditRequest&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.toEdit, _this.toEdit) || other.toEdit == _this.toEdit));
}


@override
int get hashCode {
  final _this = this as SelectDeckForEditRequest;
  return Object.hash(runtimeType,_this.session,_this.toEdit);
}

@override
String toString() {
  final _this = this as SelectDeckForEditRequest;
  return 'SelectDeckForEditRequest(session: ${_this.session}, toEdit: ${_this.toEdit})';
}


}

/// @nodoc
abstract mixin class $SelectDeckForEditRequestCopyWith<$Res>  {
  factory $SelectDeckForEditRequestCopyWith(SelectDeckForEditRequest value, $Res Function(SelectDeckForEditRequest) _then) = _$SelectDeckForEditRequestCopyWithImpl;
@useResult
$Res call({
 EditorSession? session, Deck toEdit
});


$EditorSessionCopyWith<$Res>? get session;$DeckCopyWith<$Res> get toEdit;

}
/// @nodoc
class _$SelectDeckForEditRequestCopyWithImpl<$Res>
    implements $SelectDeckForEditRequestCopyWith<$Res> {
  _$SelectDeckForEditRequestCopyWithImpl(this._self, this._then);

  final SelectDeckForEditRequest _self;
  final $Res Function(SelectDeckForEditRequest) _then;

/// Create a copy of SelectDeckForEditRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = freezed,Object? toEdit = null,}) {
  return _then(SelectDeckForEditRequest(
freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as EditorSession?,toEdit: null == toEdit ? _self.toEdit : toEdit // ignore: cast_nullable_to_non_nullable
as Deck,
  ));
}
/// Create a copy of SelectDeckForEditRequest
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
}/// Create a copy of SelectDeckForEditRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get toEdit {
  
  return $DeckCopyWith<$Res>(_self.toEdit, (value) {
    return _then(_self.copyWith(toEdit: value));
  });
}
}



/// @nodoc
mixin _$SelectDeckForEditResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectDeckForEditResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SelectDeckForEditResult()';
}


}

/// @nodoc
class $SelectDeckForEditResultCopyWith<$Res>  {
$SelectDeckForEditResultCopyWith(SelectDeckForEditResult _, $Res Function(SelectDeckForEditResult) __);
}


/// Adds pattern-matching-related methods to [SelectDeckForEditResult].
extension SelectDeckForEditResultPatterns on SelectDeckForEditResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SelectDeckForEditSuccess value)?  success,TResult Function( SelectDeckForEditUnsavedChanges value)?  unsavedChanges,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SelectDeckForEditSuccess() when success != null:
return success(_that);case SelectDeckForEditUnsavedChanges() when unsavedChanges != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SelectDeckForEditSuccess value)  success,required TResult Function( SelectDeckForEditUnsavedChanges value)  unsavedChanges,}){
final _that = this;
switch (_that) {
case SelectDeckForEditSuccess():
return success(_that);case SelectDeckForEditUnsavedChanges():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SelectDeckForEditSuccess value)?  success,TResult? Function( SelectDeckForEditUnsavedChanges value)?  unsavedChanges,}){
final _that = this;
switch (_that) {
case SelectDeckForEditSuccess() when success != null:
return success(_that);case SelectDeckForEditUnsavedChanges() when unsavedChanges != null:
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
case SelectDeckForEditSuccess() when success != null:
return success(_that.session);case SelectDeckForEditUnsavedChanges() when unsavedChanges != null:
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
case SelectDeckForEditSuccess():
return success(_that.session);case SelectDeckForEditUnsavedChanges():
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
case SelectDeckForEditSuccess() when success != null:
return success(_that.session);case SelectDeckForEditUnsavedChanges() when unsavedChanges != null:
return unsavedChanges();case _:
  return null;

}
}

}

/// @nodoc


class SelectDeckForEditSuccess implements SelectDeckForEditResult {
  const SelectDeckForEditSuccess(this.session);
  

 final  EditorSession session;

/// Create a copy of SelectDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectDeckForEditSuccessCopyWith<SelectDeckForEditSuccess> get copyWith => _$SelectDeckForEditSuccessCopyWithImpl<SelectDeckForEditSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectDeckForEditSuccess&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode {
    return Object.hash(runtimeType,session);
}

@override
String toString() {
    return 'SelectDeckForEditResult.success(session: $session)';
}


}

/// @nodoc
abstract mixin class $SelectDeckForEditSuccessCopyWith<$Res> implements $SelectDeckForEditResultCopyWith<$Res> {
  factory $SelectDeckForEditSuccessCopyWith(SelectDeckForEditSuccess value, $Res Function(SelectDeckForEditSuccess) _then) = _$SelectDeckForEditSuccessCopyWithImpl;
@useResult
$Res call({
 EditorSession session
});


$EditorSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$SelectDeckForEditSuccessCopyWithImpl<$Res>
    implements $SelectDeckForEditSuccessCopyWith<$Res> {
  _$SelectDeckForEditSuccessCopyWithImpl(this._self, this._then);

  final SelectDeckForEditSuccess _self;
  final $Res Function(SelectDeckForEditSuccess) _then;

/// Create a copy of SelectDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(SelectDeckForEditSuccess(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as EditorSession,
  ));
}

/// Create a copy of SelectDeckForEditResult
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


class SelectDeckForEditUnsavedChanges implements SelectDeckForEditResult {
  const SelectDeckForEditUnsavedChanges();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectDeckForEditUnsavedChanges);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SelectDeckForEditResult.unsavedChanges()';
}


}




// dart format on
