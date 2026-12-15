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





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewDeckRequest);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CreateNewDeckRequest()';
}


}

/// @nodoc
class $CreateNewDeckRequestCopyWith<$Res>  {
$CreateNewDeckRequestCopyWith(CreateNewDeckRequest _, $Res Function(CreateNewDeckRequest) __);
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  success,TResult Function( Deck editing)?  unsavedChanges,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CreateNewDeckSuccess() when success != null:
return success();case CreateNewDeckUnsavedChanges() when unsavedChanges != null:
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
case CreateNewDeckSuccess():
return success();case CreateNewDeckUnsavedChanges():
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
case CreateNewDeckSuccess() when success != null:
return success();case CreateNewDeckUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that.editing);case _:
  return null;

}
}

}

/// @nodoc


class CreateNewDeckSuccess implements CreateNewDeckResult {
  const CreateNewDeckSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewDeckSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CreateNewDeckResult.success()';
}


}




/// @nodoc


class CreateNewDeckUnsavedChanges implements CreateNewDeckResult {
  const CreateNewDeckUnsavedChanges({required this.editing});
  

 final  Deck editing;

/// Create a copy of CreateNewDeckResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateNewDeckUnsavedChangesCopyWith<CreateNewDeckUnsavedChanges> get copyWith => _$CreateNewDeckUnsavedChangesCopyWithImpl<CreateNewDeckUnsavedChanges>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewDeckUnsavedChanges&&(identical(other.editing, editing) || other.editing == editing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,editing);
}

@override
String toString() {
    return 'CreateNewDeckResult.unsavedChanges(editing: $editing)';
}


}

/// @nodoc
abstract mixin class $CreateNewDeckUnsavedChangesCopyWith<$Res> implements $CreateNewDeckResultCopyWith<$Res> {
  factory $CreateNewDeckUnsavedChangesCopyWith(CreateNewDeckUnsavedChanges value, $Res Function(CreateNewDeckUnsavedChanges) _then) = _$CreateNewDeckUnsavedChangesCopyWithImpl;
@useResult
$Res call({
 Deck editing
});


$DeckCopyWith<$Res> get editing;

}
/// @nodoc
class _$CreateNewDeckUnsavedChangesCopyWithImpl<$Res>
    implements $CreateNewDeckUnsavedChangesCopyWith<$Res> {
  _$CreateNewDeckUnsavedChangesCopyWithImpl(this._self, this._then);

  final CreateNewDeckUnsavedChanges _self;
  final $Res Function(CreateNewDeckUnsavedChanges) _then;

/// Create a copy of CreateNewDeckResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? editing = null,}) {
  return _then(CreateNewDeckUnsavedChanges(
editing: null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as Deck,
  ));
}

/// Create a copy of CreateNewDeckResult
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
