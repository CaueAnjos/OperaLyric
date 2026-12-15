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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDeckForEditRequest&&(identical(other.deck, _this.deck) || other.deck == _this.deck));
}


@override
int get hashCode {
  final _this = this as OpenDeckForEditRequest;
  return Object.hash(runtimeType,_this.deck);
}

@override
String toString() {
  final _this = this as OpenDeckForEditRequest;
  return 'OpenDeckForEditRequest(deck: ${_this.deck})';
}


}

/// @nodoc
abstract mixin class $OpenDeckForEditRequestCopyWith<$Res>  {
  factory $OpenDeckForEditRequestCopyWith(OpenDeckForEditRequest value, $Res Function(OpenDeckForEditRequest) _then) = _$OpenDeckForEditRequestCopyWithImpl;
@useResult
$Res call({
 Deck? deck
});


$DeckCopyWith<$Res>? get deck;

}
/// @nodoc
class _$OpenDeckForEditRequestCopyWithImpl<$Res>
    implements $OpenDeckForEditRequestCopyWith<$Res> {
  _$OpenDeckForEditRequestCopyWithImpl(this._self, this._then);

  final OpenDeckForEditRequest _self;
  final $Res Function(OpenDeckForEditRequest) _then;

/// Create a copy of OpenDeckForEditRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deck = freezed,}) {
  return _then(OpenDeckForEditRequest(
deck: freezed == deck ? _self.deck : deck // ignore: cast_nullable_to_non_nullable
as Deck?,
  ));
}
/// Create a copy of OpenDeckForEditRequest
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Deck editing)?  unsavedChanges,TResult Function()?  success,TResult Function( String reason)?  cancelled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OpenDeckForEditUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that.editing);case OpenDeckForEditSuccess() when success != null:
return success();case OpenDeckForEditCancelled() when cancelled != null:
return cancelled(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Deck editing)  unsavedChanges,required TResult Function()  success,required TResult Function( String reason)  cancelled,}) {final _that = this;
switch (_that) {
case OpenDeckForEditUnsavedChanges():
return unsavedChanges(_that.editing);case OpenDeckForEditSuccess():
return success();case OpenDeckForEditCancelled():
return cancelled(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Deck editing)?  unsavedChanges,TResult? Function()?  success,TResult? Function( String reason)?  cancelled,}) {final _that = this;
switch (_that) {
case OpenDeckForEditUnsavedChanges() when unsavedChanges != null:
return unsavedChanges(_that.editing);case OpenDeckForEditSuccess() when success != null:
return success();case OpenDeckForEditCancelled() when cancelled != null:
return cancelled(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class OpenDeckForEditUnsavedChanges implements OpenDeckForEditResult {
  const OpenDeckForEditUnsavedChanges({required this.editing});
  

 final  Deck editing;

/// Create a copy of OpenDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenDeckForEditUnsavedChangesCopyWith<OpenDeckForEditUnsavedChanges> get copyWith => _$OpenDeckForEditUnsavedChangesCopyWithImpl<OpenDeckForEditUnsavedChanges>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDeckForEditUnsavedChanges&&(identical(other.editing, editing) || other.editing == editing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,editing);
}

@override
String toString() {
    return 'OpenDeckForEditResult.unsavedChanges(editing: $editing)';
}


}

/// @nodoc
abstract mixin class $OpenDeckForEditUnsavedChangesCopyWith<$Res> implements $OpenDeckForEditResultCopyWith<$Res> {
  factory $OpenDeckForEditUnsavedChangesCopyWith(OpenDeckForEditUnsavedChanges value, $Res Function(OpenDeckForEditUnsavedChanges) _then) = _$OpenDeckForEditUnsavedChangesCopyWithImpl;
@useResult
$Res call({
 Deck editing
});


$DeckCopyWith<$Res> get editing;

}
/// @nodoc
class _$OpenDeckForEditUnsavedChangesCopyWithImpl<$Res>
    implements $OpenDeckForEditUnsavedChangesCopyWith<$Res> {
  _$OpenDeckForEditUnsavedChangesCopyWithImpl(this._self, this._then);

  final OpenDeckForEditUnsavedChanges _self;
  final $Res Function(OpenDeckForEditUnsavedChanges) _then;

/// Create a copy of OpenDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? editing = null,}) {
  return _then(OpenDeckForEditUnsavedChanges(
editing: null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as Deck,
  ));
}

/// Create a copy of OpenDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get editing {
  
  return $DeckCopyWith<$Res>(_self.editing, (value) {
    return _then(_self.copyWith(editing: value));
  });
}
}

/// @nodoc


class OpenDeckForEditSuccess implements OpenDeckForEditResult {
  const OpenDeckForEditSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDeckForEditSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OpenDeckForEditResult.success()';
}


}




/// @nodoc


class OpenDeckForEditCancelled implements OpenDeckForEditResult {
  const OpenDeckForEditCancelled({required this.reason});
  

 final  String reason;

/// Create a copy of OpenDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenDeckForEditCancelledCopyWith<OpenDeckForEditCancelled> get copyWith => _$OpenDeckForEditCancelledCopyWithImpl<OpenDeckForEditCancelled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDeckForEditCancelled&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'OpenDeckForEditResult.cancelled(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $OpenDeckForEditCancelledCopyWith<$Res> implements $OpenDeckForEditResultCopyWith<$Res> {
  factory $OpenDeckForEditCancelledCopyWith(OpenDeckForEditCancelled value, $Res Function(OpenDeckForEditCancelled) _then) = _$OpenDeckForEditCancelledCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$OpenDeckForEditCancelledCopyWithImpl<$Res>
    implements $OpenDeckForEditCancelledCopyWith<$Res> {
  _$OpenDeckForEditCancelledCopyWithImpl(this._self, this._then);

  final OpenDeckForEditCancelled _self;
  final $Res Function(OpenDeckForEditCancelled) _then;

/// Create a copy of OpenDeckForEditResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(OpenDeckForEditCancelled(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
