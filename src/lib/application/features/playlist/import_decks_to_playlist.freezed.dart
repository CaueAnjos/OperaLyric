// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_decks_to_playlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportDecksToPlaylistRequest {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportDecksToPlaylistRequest);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImportDecksToPlaylistRequest()';
}


}

/// @nodoc
class $ImportDecksToPlaylistRequestCopyWith<$Res>  {
$ImportDecksToPlaylistRequestCopyWith(ImportDecksToPlaylistRequest _, $Res Function(ImportDecksToPlaylistRequest) __);
}



/// @nodoc
mixin _$ImportDecksToPlaylistResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportDecksToPlaylistResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImportDecksToPlaylistResult()';
}


}

/// @nodoc
class $ImportDecksToPlaylistResultCopyWith<$Res>  {
$ImportDecksToPlaylistResultCopyWith(ImportDecksToPlaylistResult _, $Res Function(ImportDecksToPlaylistResult) __);
}


/// Adds pattern-matching-related methods to [ImportDecksToPlaylistResult].
extension ImportDecksToPlaylistResultPatterns on ImportDecksToPlaylistResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ImportDecksToPlaylistSuccess value)?  success,TResult Function( ImportDecksToPlaylistCancelled value)?  cancelled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ImportDecksToPlaylistSuccess() when success != null:
return success(_that);case ImportDecksToPlaylistCancelled() when cancelled != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ImportDecksToPlaylistSuccess value)  success,required TResult Function( ImportDecksToPlaylistCancelled value)  cancelled,}){
final _that = this;
switch (_that) {
case ImportDecksToPlaylistSuccess():
return success(_that);case ImportDecksToPlaylistCancelled():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ImportDecksToPlaylistSuccess value)?  success,TResult? Function( ImportDecksToPlaylistCancelled value)?  cancelled,}){
final _that = this;
switch (_that) {
case ImportDecksToPlaylistSuccess() when success != null:
return success(_that);case ImportDecksToPlaylistCancelled() when cancelled != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  success,TResult Function( String reason)?  cancelled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ImportDecksToPlaylistSuccess() when success != null:
return success();case ImportDecksToPlaylistCancelled() when cancelled != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  success,required TResult Function( String reason)  cancelled,}) {final _that = this;
switch (_that) {
case ImportDecksToPlaylistSuccess():
return success();case ImportDecksToPlaylistCancelled():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  success,TResult? Function( String reason)?  cancelled,}) {final _that = this;
switch (_that) {
case ImportDecksToPlaylistSuccess() when success != null:
return success();case ImportDecksToPlaylistCancelled() when cancelled != null:
return cancelled(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class ImportDecksToPlaylistSuccess implements ImportDecksToPlaylistResult {
  const ImportDecksToPlaylistSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportDecksToPlaylistSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImportDecksToPlaylistResult.success()';
}


}




/// @nodoc


class ImportDecksToPlaylistCancelled implements ImportDecksToPlaylistResult {
  const ImportDecksToPlaylistCancelled({required this.reason});
  

 final  String reason;

/// Create a copy of ImportDecksToPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportDecksToPlaylistCancelledCopyWith<ImportDecksToPlaylistCancelled> get copyWith => _$ImportDecksToPlaylistCancelledCopyWithImpl<ImportDecksToPlaylistCancelled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportDecksToPlaylistCancelled&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'ImportDecksToPlaylistResult.cancelled(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ImportDecksToPlaylistCancelledCopyWith<$Res> implements $ImportDecksToPlaylistResultCopyWith<$Res> {
  factory $ImportDecksToPlaylistCancelledCopyWith(ImportDecksToPlaylistCancelled value, $Res Function(ImportDecksToPlaylistCancelled) _then) = _$ImportDecksToPlaylistCancelledCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$ImportDecksToPlaylistCancelledCopyWithImpl<$Res>
    implements $ImportDecksToPlaylistCancelledCopyWith<$Res> {
  _$ImportDecksToPlaylistCancelledCopyWithImpl(this._self, this._then);

  final ImportDecksToPlaylistCancelled _self;
  final $Res Function(ImportDecksToPlaylistCancelled) _then;

/// Create a copy of ImportDecksToPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(ImportDecksToPlaylistCancelled(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
