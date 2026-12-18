// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remove_slide_from_edit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RemoveSlideFromEditRequest {


/// Create a copy of RemoveSlideFromEditRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveSlideFromEditRequestCopyWith<RemoveSlideFromEditRequest> get copyWith => _$RemoveSlideFromEditRequestCopyWithImpl<RemoveSlideFromEditRequest>(this as RemoveSlideFromEditRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RemoveSlideFromEditRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSlideFromEditRequest&&(identical(other.toRemove, _this.toRemove) || other.toRemove == _this.toRemove));
}


@override
int get hashCode {
  final _this = this as RemoveSlideFromEditRequest;
  return Object.hash(runtimeType,_this.toRemove);
}

@override
String toString() {
  final _this = this as RemoveSlideFromEditRequest;
  return 'RemoveSlideFromEditRequest(toRemove: ${_this.toRemove})';
}


}

/// @nodoc
abstract mixin class $RemoveSlideFromEditRequestCopyWith<$Res>  {
  factory $RemoveSlideFromEditRequestCopyWith(RemoveSlideFromEditRequest value, $Res Function(RemoveSlideFromEditRequest) _then) = _$RemoveSlideFromEditRequestCopyWithImpl;
@useResult
$Res call({
 Slide toRemove
});


$SlideCopyWith<$Res> get toRemove;

}
/// @nodoc
class _$RemoveSlideFromEditRequestCopyWithImpl<$Res>
    implements $RemoveSlideFromEditRequestCopyWith<$Res> {
  _$RemoveSlideFromEditRequestCopyWithImpl(this._self, this._then);

  final RemoveSlideFromEditRequest _self;
  final $Res Function(RemoveSlideFromEditRequest) _then;

/// Create a copy of RemoveSlideFromEditRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? toRemove = null,}) {
  return _then(RemoveSlideFromEditRequest(
toRemove: null == toRemove ? _self.toRemove : toRemove // ignore: cast_nullable_to_non_nullable
as Slide,
  ));
}
/// Create a copy of RemoveSlideFromEditRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SlideCopyWith<$Res> get toRemove {
  
  return $SlideCopyWith<$Res>(_self.toRemove, (value) {
    return _then(_self.copyWith(toRemove: value));
  });
}
}



/// @nodoc
mixin _$RemoveSlideFromEditResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSlideFromEditResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveSlideFromEditResult()';
}


}

/// @nodoc
class $RemoveSlideFromEditResultCopyWith<$Res>  {
$RemoveSlideFromEditResultCopyWith(RemoveSlideFromEditResult _, $Res Function(RemoveSlideFromEditResult) __);
}


/// Adds pattern-matching-related methods to [RemoveSlideFromEditResult].
extension RemoveSlideFromEditResultPatterns on RemoveSlideFromEditResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RemoveSlideFromEditSuccess value)?  success,TResult Function( RemoveSlideFromEditBeingPresented value)?  beingPresented,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess() when success != null:
return success(_that);case RemoveSlideFromEditBeingPresented() when beingPresented != null:
return beingPresented(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RemoveSlideFromEditSuccess value)  success,required TResult Function( RemoveSlideFromEditBeingPresented value)  beingPresented,}){
final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess():
return success(_that);case RemoveSlideFromEditBeingPresented():
return beingPresented(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RemoveSlideFromEditSuccess value)?  success,TResult? Function( RemoveSlideFromEditBeingPresented value)?  beingPresented,}){
final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess() when success != null:
return success(_that);case RemoveSlideFromEditBeingPresented() when beingPresented != null:
return beingPresented(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  success,TResult Function()?  beingPresented,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess() when success != null:
return success();case RemoveSlideFromEditBeingPresented() when beingPresented != null:
return beingPresented();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  success,required TResult Function()  beingPresented,}) {final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess():
return success();case RemoveSlideFromEditBeingPresented():
return beingPresented();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  success,TResult? Function()?  beingPresented,}) {final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess() when success != null:
return success();case RemoveSlideFromEditBeingPresented() when beingPresented != null:
return beingPresented();case _:
  return null;

}
}

}

/// @nodoc


class RemoveSlideFromEditSuccess implements RemoveSlideFromEditResult {
  const RemoveSlideFromEditSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSlideFromEditSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveSlideFromEditResult.success()';
}


}




/// @nodoc


class RemoveSlideFromEditBeingPresented implements RemoveSlideFromEditResult {
  const RemoveSlideFromEditBeingPresented();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSlideFromEditBeingPresented);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveSlideFromEditResult.beingPresented()';
}


}




// dart format on
