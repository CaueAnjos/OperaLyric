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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveDeckFromPlaylistRequest&&(identical(other.playlist, _this.playlist) || other.playlist == _this.playlist)&&(identical(other.toRemove, _this.toRemove) || other.toRemove == _this.toRemove)&&(identical(other.session, _this.session) || other.session == _this.session));
}


@override
int get hashCode {
  final _this = this as RemoveDeckFromPlaylistRequest;
  return Object.hash(runtimeType,_this.playlist,_this.toRemove,_this.session);
}

@override
String toString() {
  final _this = this as RemoveDeckFromPlaylistRequest;
  return 'RemoveDeckFromPlaylistRequest(playlist: ${_this.playlist}, toRemove: ${_this.toRemove}, session: ${_this.session})';
}


}

/// @nodoc
abstract mixin class $RemoveDeckFromPlaylistRequestCopyWith<$Res>  {
  factory $RemoveDeckFromPlaylistRequestCopyWith(RemoveDeckFromPlaylistRequest value, $Res Function(RemoveDeckFromPlaylistRequest) _then) = _$RemoveDeckFromPlaylistRequestCopyWithImpl;
@useResult
$Res call({
 Playlist playlist, Deck toRemove, PresentationSession? session
});


$PlaylistCopyWith<$Res> get playlist;$DeckCopyWith<$Res> get toRemove;$PresentationSessionCopyWith<$Res>? get session;

}
/// @nodoc
class _$RemoveDeckFromPlaylistRequestCopyWithImpl<$Res>
    implements $RemoveDeckFromPlaylistRequestCopyWith<$Res> {
  _$RemoveDeckFromPlaylistRequestCopyWithImpl(this._self, this._then);

  final RemoveDeckFromPlaylistRequest _self;
  final $Res Function(RemoveDeckFromPlaylistRequest) _then;

/// Create a copy of RemoveDeckFromPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playlist = null,Object? toRemove = null,Object? session = freezed,}) {
  return _then(RemoveDeckFromPlaylistRequest(
null == playlist ? _self.playlist : playlist // ignore: cast_nullable_to_non_nullable
as Playlist,null == toRemove ? _self.toRemove : toRemove // ignore: cast_nullable_to_non_nullable
as Deck,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as PresentationSession?,
  ));
}
/// Create a copy of RemoveDeckFromPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaylistCopyWith<$Res> get playlist {
  
  return $PlaylistCopyWith<$Res>(_self.playlist, (value) {
    return _then(_self.copyWith(playlist: value));
  });
}/// Create a copy of RemoveDeckFromPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get toRemove {
  
  return $DeckCopyWith<$Res>(_self.toRemove, (value) {
    return _then(_self.copyWith(toRemove: value));
  });
}/// Create a copy of RemoveDeckFromPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PresentationSessionCopyWith<$Res>? get session {
    if (_self.session == null) {
    return null;
  }

  return $PresentationSessionCopyWith<$Res>(_self.session!, (value) {
    return _then(_self.copyWith(session: value));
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RemoveDeckFromPlaylistSuccess value)?  success,TResult Function( RemoveDeckFromPlaylistDeckBeingPresented value)?  beingPresented,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess() when success != null:
return success(_that);case RemoveDeckFromPlaylistDeckBeingPresented() when beingPresented != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RemoveDeckFromPlaylistSuccess value)  success,required TResult Function( RemoveDeckFromPlaylistDeckBeingPresented value)  beingPresented,}){
final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess():
return success(_that);case RemoveDeckFromPlaylistDeckBeingPresented():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RemoveDeckFromPlaylistSuccess value)?  success,TResult? Function( RemoveDeckFromPlaylistDeckBeingPresented value)?  beingPresented,}){
final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess() when success != null:
return success(_that);case RemoveDeckFromPlaylistDeckBeingPresented() when beingPresented != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Playlist playlist)?  success,TResult Function( PresentationSession session)?  beingPresented,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess() when success != null:
return success(_that.playlist);case RemoveDeckFromPlaylistDeckBeingPresented() when beingPresented != null:
return beingPresented(_that.session);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Playlist playlist)  success,required TResult Function( PresentationSession session)  beingPresented,}) {final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess():
return success(_that.playlist);case RemoveDeckFromPlaylistDeckBeingPresented():
return beingPresented(_that.session);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Playlist playlist)?  success,TResult? Function( PresentationSession session)?  beingPresented,}) {final _that = this;
switch (_that) {
case RemoveDeckFromPlaylistSuccess() when success != null:
return success(_that.playlist);case RemoveDeckFromPlaylistDeckBeingPresented() when beingPresented != null:
return beingPresented(_that.session);case _:
  return null;

}
}

}

/// @nodoc


class RemoveDeckFromPlaylistSuccess implements RemoveDeckFromPlaylistResult {
  const RemoveDeckFromPlaylistSuccess(this.playlist);
  

 final  Playlist playlist;

/// Create a copy of RemoveDeckFromPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveDeckFromPlaylistSuccessCopyWith<RemoveDeckFromPlaylistSuccess> get copyWith => _$RemoveDeckFromPlaylistSuccessCopyWithImpl<RemoveDeckFromPlaylistSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveDeckFromPlaylistSuccess&&(identical(other.playlist, playlist) || other.playlist == playlist));
}


@override
int get hashCode {
    return Object.hash(runtimeType,playlist);
}

@override
String toString() {
    return 'RemoveDeckFromPlaylistResult.success(playlist: $playlist)';
}


}

/// @nodoc
abstract mixin class $RemoveDeckFromPlaylistSuccessCopyWith<$Res> implements $RemoveDeckFromPlaylistResultCopyWith<$Res> {
  factory $RemoveDeckFromPlaylistSuccessCopyWith(RemoveDeckFromPlaylistSuccess value, $Res Function(RemoveDeckFromPlaylistSuccess) _then) = _$RemoveDeckFromPlaylistSuccessCopyWithImpl;
@useResult
$Res call({
 Playlist playlist
});


$PlaylistCopyWith<$Res> get playlist;

}
/// @nodoc
class _$RemoveDeckFromPlaylistSuccessCopyWithImpl<$Res>
    implements $RemoveDeckFromPlaylistSuccessCopyWith<$Res> {
  _$RemoveDeckFromPlaylistSuccessCopyWithImpl(this._self, this._then);

  final RemoveDeckFromPlaylistSuccess _self;
  final $Res Function(RemoveDeckFromPlaylistSuccess) _then;

/// Create a copy of RemoveDeckFromPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? playlist = null,}) {
  return _then(RemoveDeckFromPlaylistSuccess(
null == playlist ? _self.playlist : playlist // ignore: cast_nullable_to_non_nullable
as Playlist,
  ));
}

/// Create a copy of RemoveDeckFromPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaylistCopyWith<$Res> get playlist {
  
  return $PlaylistCopyWith<$Res>(_self.playlist, (value) {
    return _then(_self.copyWith(playlist: value));
  });
}
}

/// @nodoc


class RemoveDeckFromPlaylistDeckBeingPresented implements RemoveDeckFromPlaylistResult {
  const RemoveDeckFromPlaylistDeckBeingPresented(this.session);
  

 final  PresentationSession session;

/// Create a copy of RemoveDeckFromPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveDeckFromPlaylistDeckBeingPresentedCopyWith<RemoveDeckFromPlaylistDeckBeingPresented> get copyWith => _$RemoveDeckFromPlaylistDeckBeingPresentedCopyWithImpl<RemoveDeckFromPlaylistDeckBeingPresented>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveDeckFromPlaylistDeckBeingPresented&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode {
    return Object.hash(runtimeType,session);
}

@override
String toString() {
    return 'RemoveDeckFromPlaylistResult.beingPresented(session: $session)';
}


}

/// @nodoc
abstract mixin class $RemoveDeckFromPlaylistDeckBeingPresentedCopyWith<$Res> implements $RemoveDeckFromPlaylistResultCopyWith<$Res> {
  factory $RemoveDeckFromPlaylistDeckBeingPresentedCopyWith(RemoveDeckFromPlaylistDeckBeingPresented value, $Res Function(RemoveDeckFromPlaylistDeckBeingPresented) _then) = _$RemoveDeckFromPlaylistDeckBeingPresentedCopyWithImpl;
@useResult
$Res call({
 PresentationSession session
});


$PresentationSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$RemoveDeckFromPlaylistDeckBeingPresentedCopyWithImpl<$Res>
    implements $RemoveDeckFromPlaylistDeckBeingPresentedCopyWith<$Res> {
  _$RemoveDeckFromPlaylistDeckBeingPresentedCopyWithImpl(this._self, this._then);

  final RemoveDeckFromPlaylistDeckBeingPresented _self;
  final $Res Function(RemoveDeckFromPlaylistDeckBeingPresented) _then;

/// Create a copy of RemoveDeckFromPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(RemoveDeckFromPlaylistDeckBeingPresented(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as PresentationSession,
  ));
}

/// Create a copy of RemoveDeckFromPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PresentationSessionCopyWith<$Res> get session {
  
  return $PresentationSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}

// dart format on
