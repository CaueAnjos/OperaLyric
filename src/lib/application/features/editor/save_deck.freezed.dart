// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'save_deck.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SaveDeckRequest {


/// Create a copy of SaveDeckRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveDeckRequestCopyWith<SaveDeckRequest> get copyWith => _$SaveDeckRequestCopyWithImpl<SaveDeckRequest>(this as SaveDeckRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SaveDeckRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveDeckRequest&&(identical(other.toSave, _this.toSave) || other.toSave == _this.toSave)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.shouldSelect, _this.shouldSelect) || other.shouldSelect == _this.shouldSelect));
}


@override
int get hashCode {
  final _this = this as SaveDeckRequest;
  return Object.hash(runtimeType,_this.toSave,_this.path,_this.shouldSelect);
}

@override
String toString() {
  final _this = this as SaveDeckRequest;
  return 'SaveDeckRequest(toSave: ${_this.toSave}, path: ${_this.path}, shouldSelect: ${_this.shouldSelect})';
}


}

/// @nodoc
abstract mixin class $SaveDeckRequestCopyWith<$Res>  {
  factory $SaveDeckRequestCopyWith(SaveDeckRequest value, $Res Function(SaveDeckRequest) _then) = _$SaveDeckRequestCopyWithImpl;
@useResult
$Res call({
 Deck toSave, String? path, bool shouldSelect
});


$DeckCopyWith<$Res> get toSave;

}
/// @nodoc
class _$SaveDeckRequestCopyWithImpl<$Res>
    implements $SaveDeckRequestCopyWith<$Res> {
  _$SaveDeckRequestCopyWithImpl(this._self, this._then);

  final SaveDeckRequest _self;
  final $Res Function(SaveDeckRequest) _then;

/// Create a copy of SaveDeckRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? toSave = null,Object? path = freezed,Object? shouldSelect = null,}) {
  return _then(SaveDeckRequest(
toSave: null == toSave ? _self.toSave : toSave // ignore: cast_nullable_to_non_nullable
as Deck,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,shouldSelect: null == shouldSelect ? _self.shouldSelect : shouldSelect // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SaveDeckRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get toSave {
  
  return $DeckCopyWith<$Res>(_self.toSave, (value) {
    return _then(_self.copyWith(toSave: value));
  });
}
}



/// @nodoc
mixin _$SaveDeckResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveDeckResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SaveDeckResult()';
}


}

/// @nodoc
class $SaveDeckResultCopyWith<$Res>  {
$SaveDeckResultCopyWith(SaveDeckResult _, $Res Function(SaveDeckResult) __);
}


/// Adds pattern-matching-related methods to [SaveDeckResult].
extension SaveDeckResultPatterns on SaveDeckResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SaveDeckSuccess value)?  success,TResult Function( SaveDeckWrongPathFormat value)?  wrongPathFormat,TResult Function( SaveDeckCancelled value)?  cancelled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SaveDeckSuccess() when success != null:
return success(_that);case SaveDeckWrongPathFormat() when wrongPathFormat != null:
return wrongPathFormat(_that);case SaveDeckCancelled() when cancelled != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SaveDeckSuccess value)  success,required TResult Function( SaveDeckWrongPathFormat value)  wrongPathFormat,required TResult Function( SaveDeckCancelled value)  cancelled,}){
final _that = this;
switch (_that) {
case SaveDeckSuccess():
return success(_that);case SaveDeckWrongPathFormat():
return wrongPathFormat(_that);case SaveDeckCancelled():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SaveDeckSuccess value)?  success,TResult? Function( SaveDeckWrongPathFormat value)?  wrongPathFormat,TResult? Function( SaveDeckCancelled value)?  cancelled,}){
final _that = this;
switch (_that) {
case SaveDeckSuccess() when success != null:
return success(_that);case SaveDeckWrongPathFormat() when wrongPathFormat != null:
return wrongPathFormat(_that);case SaveDeckCancelled() when cancelled != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  success,TResult Function( String actualFormat)?  wrongPathFormat,TResult Function()?  cancelled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SaveDeckSuccess() when success != null:
return success();case SaveDeckWrongPathFormat() when wrongPathFormat != null:
return wrongPathFormat(_that.actualFormat);case SaveDeckCancelled() when cancelled != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  success,required TResult Function( String actualFormat)  wrongPathFormat,required TResult Function()  cancelled,}) {final _that = this;
switch (_that) {
case SaveDeckSuccess():
return success();case SaveDeckWrongPathFormat():
return wrongPathFormat(_that.actualFormat);case SaveDeckCancelled():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  success,TResult? Function( String actualFormat)?  wrongPathFormat,TResult? Function()?  cancelled,}) {final _that = this;
switch (_that) {
case SaveDeckSuccess() when success != null:
return success();case SaveDeckWrongPathFormat() when wrongPathFormat != null:
return wrongPathFormat(_that.actualFormat);case SaveDeckCancelled() when cancelled != null:
return cancelled();case _:
  return null;

}
}

}

/// @nodoc


class SaveDeckSuccess implements SaveDeckResult {
  const SaveDeckSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveDeckSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SaveDeckResult.success()';
}


}




/// @nodoc


class SaveDeckWrongPathFormat implements SaveDeckResult {
  const SaveDeckWrongPathFormat(this.actualFormat);
  

 final  String actualFormat;

/// Create a copy of SaveDeckResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveDeckWrongPathFormatCopyWith<SaveDeckWrongPathFormat> get copyWith => _$SaveDeckWrongPathFormatCopyWithImpl<SaveDeckWrongPathFormat>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveDeckWrongPathFormat&&(identical(other.actualFormat, actualFormat) || other.actualFormat == actualFormat));
}


@override
int get hashCode {
    return Object.hash(runtimeType,actualFormat);
}

@override
String toString() {
    return 'SaveDeckResult.wrongPathFormat(actualFormat: $actualFormat)';
}


}

/// @nodoc
abstract mixin class $SaveDeckWrongPathFormatCopyWith<$Res> implements $SaveDeckResultCopyWith<$Res> {
  factory $SaveDeckWrongPathFormatCopyWith(SaveDeckWrongPathFormat value, $Res Function(SaveDeckWrongPathFormat) _then) = _$SaveDeckWrongPathFormatCopyWithImpl;
@useResult
$Res call({
 String actualFormat
});




}
/// @nodoc
class _$SaveDeckWrongPathFormatCopyWithImpl<$Res>
    implements $SaveDeckWrongPathFormatCopyWith<$Res> {
  _$SaveDeckWrongPathFormatCopyWithImpl(this._self, this._then);

  final SaveDeckWrongPathFormat _self;
  final $Res Function(SaveDeckWrongPathFormat) _then;

/// Create a copy of SaveDeckResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? actualFormat = null,}) {
  return _then(SaveDeckWrongPathFormat(
null == actualFormat ? _self.actualFormat : actualFormat // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SaveDeckCancelled implements SaveDeckResult {
  const SaveDeckCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveDeckCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SaveDeckResult.cancelled()';
}


}




// dart format on
