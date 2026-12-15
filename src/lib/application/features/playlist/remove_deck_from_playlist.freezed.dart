// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remove_deck_from_playlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RemoveDeckFromPlaylistRequest {


/// Create a copy of RemoveDeckFromPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveDeckFromPlaylistRequestCopyWith<RemoveDeckFromPlaylistRequest> get copyWith => _$RemoveDeckFromPlaylistRequestCopyWithImpl<RemoveDeckFromPlaylistRequest>(this as RemoveDeckFromPlaylistRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RemoveDeckFromPlaylistRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveDeckFromPlaylistRequest&&(identical(other.toRemove, _this.toRemove) || other.toRemove == _this.toRemove));
}


@override
int get hashCode {
  final _this = this as RemoveDeckFromPlaylistRequest;
  return Object.hash(runtimeType,_this.toRemove);
}

@override
String toString() {
  final _this = this as RemoveDeckFromPlaylistRequest;
  return 'RemoveDeckFromPlaylistRequest(toRemove: ${_this.toRemove})';
}


}

/// @nodoc
abstract mixin class $RemoveDeckFromPlaylistRequestCopyWith<$Res>  {
  factory $RemoveDeckFromPlaylistRequestCopyWith(RemoveDeckFromPlaylistRequest value, $Res Function(RemoveDeckFromPlaylistRequest) _then) = _$RemoveDeckFromPlaylistRequestCopyWithImpl;
@useResult
$Res call({
 Deck toRemove
});


$DeckCopyWith<$Res> get toRemove;

}
/// @nodoc
class _$RemoveDeckFromPlaylistRequestCopyWithImpl<$Res>
    implements $RemoveDeckFromPlaylistRequestCopyWith<$Res> {
  _$RemoveDeckFromPlaylistRequestCopyWithImpl(this._self, this._then);

  final RemoveDeckFromPlaylistRequest _self;
  final $Res Function(RemoveDeckFromPlaylistRequest) _then;

/// Create a copy of RemoveDeckFromPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? toRemove = null,}) {
  return _then(RemoveDeckFromPlaylistRequest(
toRemove: null == toRemove ? _self.toRemove : toRemove // ignore: cast_nullable_to_non_nullable
as Deck,
  ));
}
/// Create a copy of RemoveDeckFromPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get toRemove {
  
  return $DeckCopyWith<$Res>(_self.toRemove, (value) {
    return _then(_self.copyWith(toRemove: value));
  });
}
}



/// @nodoc
mixin _$RemoveDeckFromPlaylistResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveDeckFromPlaylistResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveDeckFromPlaylistResult()';
}


}

/// @nodoc
class $RemoveDeckFromPlaylistResultCopyWith<$Res>  {
$RemoveDeckFromPlaylistResultCopyWith(RemoveDeckFromPlaylistResult _, $Res Function(RemoveDeckFromPlaylistResult) __);
}


/// Adds pattern-matching-related methods to [RemoveDeckFromPlaylistResult].
extension RemoveDeckFromPlaylistResultPatterns on RemoveDeckFromPlaylistResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RemoveDeckFromPlaylistSuccess value)?  success,TResult Function( RemoveDeckFromPlaylistDeckBeingPresented value)?  beingPresented,TResult Function( RemoveDeckFromPlaylistDeckNotInPlaylist value)?  notInPlayList,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess() when success != null:
return success(_that);case RemoveDeckFromPlaylistDeckBeingPresented() when beingPresented != null:
return beingPresented(_that);case RemoveDeckFromPlaylistDeckNotInPlaylist() when notInPlayList != null:
return notInPlayList(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RemoveDeckFromPlaylistSuccess value)  success,required TResult Function( RemoveDeckFromPlaylistDeckBeingPresented value)  beingPresented,required TResult Function( RemoveDeckFromPlaylistDeckNotInPlaylist value)  notInPlayList,}){
final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess():
return success(_that);case RemoveDeckFromPlaylistDeckBeingPresented():
return beingPresented(_that);case RemoveDeckFromPlaylistDeckNotInPlaylist():
return notInPlayList(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RemoveDeckFromPlaylistSuccess value)?  success,TResult? Function( RemoveDeckFromPlaylistDeckBeingPresented value)?  beingPresented,TResult? Function( RemoveDeckFromPlaylistDeckNotInPlaylist value)?  notInPlayList,}){
final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess() when success != null:
return success(_that);case RemoveDeckFromPlaylistDeckBeingPresented() when beingPresented != null:
return beingPresented(_that);case RemoveDeckFromPlaylistDeckNotInPlaylist() when notInPlayList != null:
return notInPlayList(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  success,TResult Function()?  beingPresented,TResult Function()?  notInPlayList,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess() when success != null:
return success();case RemoveDeckFromPlaylistDeckBeingPresented() when beingPresented != null:
return beingPresented();case RemoveDeckFromPlaylistDeckNotInPlaylist() when notInPlayList != null:
return notInPlayList();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  success,required TResult Function()  beingPresented,required TResult Function()  notInPlayList,}) {final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess():
return success();case RemoveDeckFromPlaylistDeckBeingPresented():
return beingPresented();case RemoveDeckFromPlaylistDeckNotInPlaylist():
return notInPlayList();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  success,TResult? Function()?  beingPresented,TResult? Function()?  notInPlayList,}) {final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess() when success != null:
return success();case RemoveDeckFromPlaylistDeckBeingPresented() when beingPresented != null:
return beingPresented();case RemoveDeckFromPlaylistDeckNotInPlaylist() when notInPlayList != null:
return notInPlayList();case _:
  return null;

}
}

}

/// @nodoc


class RemoveDeckFromPlaylistSuccess implements RemoveDeckFromPlaylistResult {
  const RemoveDeckFromPlaylistSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveDeckFromPlaylistSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveDeckFromPlaylistResult.success()';
}


}




/// @nodoc


class RemoveDeckFromPlaylistDeckBeingPresented implements RemoveDeckFromPlaylistResult {
  const RemoveDeckFromPlaylistDeckBeingPresented();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveDeckFromPlaylistDeckBeingPresented);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveDeckFromPlaylistResult.beingPresented()';
}


}




/// @nodoc


class RemoveDeckFromPlaylistDeckNotInPlaylist implements RemoveDeckFromPlaylistResult {
  const RemoveDeckFromPlaylistDeckNotInPlaylist();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveDeckFromPlaylistDeckNotInPlaylist);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveDeckFromPlaylistResult.notInPlayList()';
}


}




// dart format on
