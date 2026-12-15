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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectDeckForEditRequest&&(identical(other.toEdit, _this.toEdit) || other.toEdit == _this.toEdit));
}


@override
int get hashCode {
  final _this = this as SelectDeckForEditRequest;
  return Object.hash(runtimeType,_this.toEdit);
}

@override
String toString() {
  final _this = this as SelectDeckForEditRequest;
  return 'SelectDeckForEditRequest(toEdit: ${_this.toEdit})';
}


}

/// @nodoc
abstract mixin class $SelectDeckForEditRequestCopyWith<$Res>  {
  factory $SelectDeckForEditRequestCopyWith(SelectDeckForEditRequest value, $Res Function(SelectDeckForEditRequest) _then) = _$SelectDeckForEditRequestCopyWithImpl;
@useResult
$Res call({
 Deck toEdit
});


$DeckCopyWith<$Res> get toEdit;

}
/// @nodoc
class _$SelectDeckForEditRequestCopyWithImpl<$Res>
    implements $SelectDeckForEditRequestCopyWith<$Res> {
  _$SelectDeckForEditRequestCopyWithImpl(this._self, this._then);

  final SelectDeckForEditRequest _self;
  final $Res Function(SelectDeckForEditRequest) _then;

/// Create a copy of SelectDeckForEditRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? toEdit = null,}) {
  return _then(SelectDeckForEditRequest(
toEdit: null == toEdit ? _self.toEdit : toEdit // ignore: cast_nullable_to_non_nullable
as Deck,
  ));
}
/// Create a copy of SelectDeckForEditRequest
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  success,TResult Function( Deck editing)?  unsavedChanges,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SelectDeckForEditSuccess() when success != null:
return success();case SelectDeckForEditUnsavedChanges() when unsavedChanges != null:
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
case SelectDeckForEditSuccess():
return success();case SelectDeckForEditUnsavedChanges():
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
case SelectDeckForEditSuccess() when success != null:
return success();case SelectDeckForEditUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that.editing);case _:
  return null;

}
}

}

/// @nodoc


class SelectDeckForEditSuccess implements SelectDeckForEditResult {
  const SelectDeckForEditSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectDeckForEditSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SelectDeckForEditResult.success()';
}


}




/// @nodoc


class SelectDeckForEditUnsavedChanges implements SelectDeckForEditResult {
  const SelectDeckForEditUnsavedChanges({required this.editing});
  

 final  Deck editing;

/// Create a copy of SelectDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectDeckForEditUnsavedChangesCopyWith<SelectDeckForEditUnsavedChanges> get copyWith => _$SelectDeckForEditUnsavedChangesCopyWithImpl<SelectDeckForEditUnsavedChanges>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectDeckForEditUnsavedChanges&&(identical(other.editing, editing) || other.editing == editing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,editing);
}

@override
String toString() {
    return 'SelectDeckForEditResult.unsavedChanges(editing: $editing)';
}


}

/// @nodoc
abstract mixin class $SelectDeckForEditUnsavedChangesCopyWith<$Res> implements $SelectDeckForEditResultCopyWith<$Res> {
  factory $SelectDeckForEditUnsavedChangesCopyWith(SelectDeckForEditUnsavedChanges value, $Res Function(SelectDeckForEditUnsavedChanges) _then) = _$SelectDeckForEditUnsavedChangesCopyWithImpl;
@useResult
$Res call({
 Deck editing
});


$DeckCopyWith<$Res> get editing;

}
/// @nodoc
class _$SelectDeckForEditUnsavedChangesCopyWithImpl<$Res>
    implements $SelectDeckForEditUnsavedChangesCopyWith<$Res> {
  _$SelectDeckForEditUnsavedChangesCopyWithImpl(this._self, this._then);

  final SelectDeckForEditUnsavedChanges _self;
  final $Res Function(SelectDeckForEditUnsavedChanges) _then;

/// Create a copy of SelectDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? editing = null,}) {
  return _then(SelectDeckForEditUnsavedChanges(
editing: null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as Deck,
  ));
}

/// Create a copy of SelectDeckForEditResult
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
