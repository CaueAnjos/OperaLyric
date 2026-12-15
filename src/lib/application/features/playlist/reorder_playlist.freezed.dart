// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reorder_playlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReorderPlaylistRequest {


/// Create a copy of ReorderPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReorderPlaylistRequestCopyWith<ReorderPlaylistRequest> get copyWith => _$ReorderPlaylistRequestCopyWithImpl<ReorderPlaylistRequest>(this as ReorderPlaylistRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReorderPlaylistRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReorderPlaylistRequest&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to));
}


@override
int get hashCode {
  final _this = this as ReorderPlaylistRequest;
  return Object.hash(runtimeType,_this.from,_this.to);
}

@override
String toString() {
  final _this = this as ReorderPlaylistRequest;
  return 'ReorderPlaylistRequest(from: ${_this.from}, to: ${_this.to})';
}


}

/// @nodoc
abstract mixin class $ReorderPlaylistRequestCopyWith<$Res>  {
  factory $ReorderPlaylistRequestCopyWith(ReorderPlaylistRequest value, $Res Function(ReorderPlaylistRequest) _then) = _$ReorderPlaylistRequestCopyWithImpl;
@useResult
$Res call({
 int from, int to
});




}
/// @nodoc
class _$ReorderPlaylistRequestCopyWithImpl<$Res>
    implements $ReorderPlaylistRequestCopyWith<$Res> {
  _$ReorderPlaylistRequestCopyWithImpl(this._self, this._then);

  final ReorderPlaylistRequest _self;
  final $Res Function(ReorderPlaylistRequest) _then;

/// Create a copy of ReorderPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,}) {
  return _then(ReorderPlaylistRequest(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as int,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}



/// @nodoc
mixin _$ReorderPlaylistResult {

 int get from;
/// Create a copy of ReorderPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReorderPlaylistResultCopyWith<ReorderPlaylistResult> get copyWith => _$ReorderPlaylistResultCopyWithImpl<ReorderPlaylistResult>(this as ReorderPlaylistResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReorderPlaylistResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReorderPlaylistResult&&(identical(other.from, _this.from) || other.from == _this.from));
}


@override
int get hashCode {
  final _this = this as ReorderPlaylistResult;
  return Object.hash(runtimeType,_this.from);
}

@override
String toString() {
  final _this = this as ReorderPlaylistResult;
  return 'ReorderPlaylistResult(from: ${_this.from})';
}


}

/// @nodoc
abstract mixin class $ReorderPlaylistResultCopyWith<$Res>  {
  factory $ReorderPlaylistResultCopyWith(ReorderPlaylistResult value, $Res Function(ReorderPlaylistResult) _then) = _$ReorderPlaylistResultCopyWithImpl;
@useResult
$Res call({
 int from
});




}
/// @nodoc
class _$ReorderPlaylistResultCopyWithImpl<$Res>
    implements $ReorderPlaylistResultCopyWith<$Res> {
  _$ReorderPlaylistResultCopyWithImpl(this._self, this._then);

  final ReorderPlaylistResult _self;
  final $Res Function(ReorderPlaylistResult) _then;

/// Create a copy of ReorderPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReorderPlaylistResult].
extension ReorderPlaylistResultPatterns on ReorderPlaylistResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReorderPlaylistSuccess value)?  success,TResult Function( ReorderPlaylistFromOutOfBounds value)?  outOfBounds,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReorderPlaylistSuccess() when success != null:
return success(_that);case ReorderPlaylistFromOutOfBounds() when outOfBounds != null:
return outOfBounds(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReorderPlaylistSuccess value)  success,required TResult Function( ReorderPlaylistFromOutOfBounds value)  outOfBounds,}){
final _that = this;
switch (_that) {
case ReorderPlaylistSuccess():
return success(_that);case ReorderPlaylistFromOutOfBounds():
return outOfBounds(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReorderPlaylistSuccess value)?  success,TResult? Function( ReorderPlaylistFromOutOfBounds value)?  outOfBounds,}){
final _that = this;
switch (_that) {
case ReorderPlaylistSuccess() when success != null:
return success(_that);case ReorderPlaylistFromOutOfBounds() when outOfBounds != null:
return outOfBounds(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Deck movedDeck,  int from,  int to)?  success,TResult Function( int from,  int playlistLength)?  outOfBounds,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReorderPlaylistSuccess() when success != null:
return success(_that.movedDeck,_that.from,_that.to);case ReorderPlaylistFromOutOfBounds() when outOfBounds != null:
return outOfBounds(_that.from,_that.playlistLength);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Deck movedDeck,  int from,  int to)  success,required TResult Function( int from,  int playlistLength)  outOfBounds,}) {final _that = this;
switch (_that) {
case ReorderPlaylistSuccess():
return success(_that.movedDeck,_that.from,_that.to);case ReorderPlaylistFromOutOfBounds():
return outOfBounds(_that.from,_that.playlistLength);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Deck movedDeck,  int from,  int to)?  success,TResult? Function( int from,  int playlistLength)?  outOfBounds,}) {final _that = this;
switch (_that) {
case ReorderPlaylistSuccess() when success != null:
return success(_that.movedDeck,_that.from,_that.to);case ReorderPlaylistFromOutOfBounds() when outOfBounds != null:
return outOfBounds(_that.from,_that.playlistLength);case _:
  return null;

}
}

}

/// @nodoc


class ReorderPlaylistSuccess implements ReorderPlaylistResult {
  const ReorderPlaylistSuccess({required this.movedDeck, required this.from, required this.to});
  

 final  Deck movedDeck;
@override final  int from;
 final  int to;

/// Create a copy of ReorderPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReorderPlaylistSuccessCopyWith<ReorderPlaylistSuccess> get copyWith => _$ReorderPlaylistSuccessCopyWithImpl<ReorderPlaylistSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReorderPlaylistSuccess&&(identical(other.movedDeck, movedDeck) || other.movedDeck == movedDeck)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode {
    return Object.hash(runtimeType,movedDeck,from,to);
}

@override
String toString() {
    return 'ReorderPlaylistResult.success(movedDeck: $movedDeck, from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class $ReorderPlaylistSuccessCopyWith<$Res> implements $ReorderPlaylistResultCopyWith<$Res> {
  factory $ReorderPlaylistSuccessCopyWith(ReorderPlaylistSuccess value, $Res Function(ReorderPlaylistSuccess) _then) = _$ReorderPlaylistSuccessCopyWithImpl;
@override @useResult
$Res call({
 Deck movedDeck, int from, int to
});


$DeckCopyWith<$Res> get movedDeck;

}
/// @nodoc
class _$ReorderPlaylistSuccessCopyWithImpl<$Res>
    implements $ReorderPlaylistSuccessCopyWith<$Res> {
  _$ReorderPlaylistSuccessCopyWithImpl(this._self, this._then);

  final ReorderPlaylistSuccess _self;
  final $Res Function(ReorderPlaylistSuccess) _then;

/// Create a copy of ReorderPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? movedDeck = null,Object? from = null,Object? to = null,}) {
  return _then(ReorderPlaylistSuccess(
movedDeck: null == movedDeck ? _self.movedDeck : movedDeck // ignore: cast_nullable_to_non_nullable
as Deck,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as int,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ReorderPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get movedDeck {
  
  return $DeckCopyWith<$Res>(_self.movedDeck, (value) {
    return _then(_self.copyWith(movedDeck: value));
  });
}
}

/// @nodoc


class ReorderPlaylistFromOutOfBounds implements ReorderPlaylistResult {
  const ReorderPlaylistFromOutOfBounds({required this.from, required this.playlistLength});
  

@override final  int from;
 final  int playlistLength;

/// Create a copy of ReorderPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReorderPlaylistFromOutOfBoundsCopyWith<ReorderPlaylistFromOutOfBounds> get copyWith => _$ReorderPlaylistFromOutOfBoundsCopyWithImpl<ReorderPlaylistFromOutOfBounds>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReorderPlaylistFromOutOfBounds&&(identical(other.from, from) || other.from == from)&&(identical(other.playlistLength, playlistLength) || other.playlistLength == playlistLength));
}


@override
int get hashCode {
    return Object.hash(runtimeType,from,playlistLength);
}

@override
String toString() {
    return 'ReorderPlaylistResult.outOfBounds(from: $from, playlistLength: $playlistLength)';
}


}

/// @nodoc
abstract mixin class $ReorderPlaylistFromOutOfBoundsCopyWith<$Res> implements $ReorderPlaylistResultCopyWith<$Res> {
  factory $ReorderPlaylistFromOutOfBoundsCopyWith(ReorderPlaylistFromOutOfBounds value, $Res Function(ReorderPlaylistFromOutOfBounds) _then) = _$ReorderPlaylistFromOutOfBoundsCopyWithImpl;
@override @useResult
$Res call({
 int from, int playlistLength
});




}
/// @nodoc
class _$ReorderPlaylistFromOutOfBoundsCopyWithImpl<$Res>
    implements $ReorderPlaylistFromOutOfBoundsCopyWith<$Res> {
  _$ReorderPlaylistFromOutOfBoundsCopyWithImpl(this._self, this._then);

  final ReorderPlaylistFromOutOfBounds _self;
  final $Res Function(ReorderPlaylistFromOutOfBounds) _then;

/// Create a copy of ReorderPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? playlistLength = null,}) {
  return _then(ReorderPlaylistFromOutOfBounds(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as int,playlistLength: null == playlistLength ? _self.playlistLength : playlistLength // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
