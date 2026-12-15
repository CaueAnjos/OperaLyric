// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clear_playlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClearPlaylistRequest {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearPlaylistRequest);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ClearPlaylistRequest()';
}


}

/// @nodoc
class $ClearPlaylistRequestCopyWith<$Res>  {
$ClearPlaylistRequestCopyWith(ClearPlaylistRequest _, $Res Function(ClearPlaylistRequest) __);
}



/// @nodoc
mixin _$ClearPlaylistResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearPlaylistResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ClearPlaylistResult()';
}


}

/// @nodoc
class $ClearPlaylistResultCopyWith<$Res>  {
$ClearPlaylistResultCopyWith(ClearPlaylistResult _, $Res Function(ClearPlaylistResult) __);
}


/// Adds pattern-matching-related methods to [ClearPlaylistResult].
extension ClearPlaylistResultPatterns on ClearPlaylistResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ClearPlaylistSuccess value)?  success,TResult Function( ClearPlaylistBeingPresented value)?  beingPresented,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ClearPlaylistSuccess() when success != null:
return success(_that);case ClearPlaylistBeingPresented() when beingPresented != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ClearPlaylistSuccess value)  success,required TResult Function( ClearPlaylistBeingPresented value)  beingPresented,}){
final _that = this;
switch (_that) {
case ClearPlaylistSuccess():
return success(_that);case ClearPlaylistBeingPresented():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ClearPlaylistSuccess value)?  success,TResult? Function( ClearPlaylistBeingPresented value)?  beingPresented,}){
final _that = this;
switch (_that) {
case ClearPlaylistSuccess() when success != null:
return success(_that);case ClearPlaylistBeingPresented() when beingPresented != null:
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
case ClearPlaylistSuccess() when success != null:
return success();case ClearPlaylistBeingPresented() when beingPresented != null:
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
case ClearPlaylistSuccess():
return success();case ClearPlaylistBeingPresented():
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
case ClearPlaylistSuccess() when success != null:
return success();case ClearPlaylistBeingPresented() when beingPresented != null:
return beingPresented();case _:
  return null;

}
}

}

/// @nodoc


class ClearPlaylistSuccess implements ClearPlaylistResult {
  const ClearPlaylistSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearPlaylistSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ClearPlaylistResult.success()';
}


}




/// @nodoc


class ClearPlaylistBeingPresented implements ClearPlaylistResult {
  const ClearPlaylistBeingPresented();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearPlaylistBeingPresented);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ClearPlaylistResult.beingPresented()';
}


}




// dart format on
