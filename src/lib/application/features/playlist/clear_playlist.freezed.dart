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


/// Create a copy of ClearPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClearPlaylistRequestCopyWith<ClearPlaylistRequest> get copyWith => _$ClearPlaylistRequestCopyWithImpl<ClearPlaylistRequest>(this as ClearPlaylistRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ClearPlaylistRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearPlaylistRequest&&(identical(other.playlist, _this.playlist) || other.playlist == _this.playlist)&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.force, _this.force) || other.force == _this.force));
}


@override
int get hashCode {
  final _this = this as ClearPlaylistRequest;
  return Object.hash(runtimeType,_this.playlist,_this.session,_this.force);
}

@override
String toString() {
  final _this = this as ClearPlaylistRequest;
  return 'ClearPlaylistRequest(playlist: ${_this.playlist}, session: ${_this.session}, force: ${_this.force})';
}


}

/// @nodoc
abstract mixin class $ClearPlaylistRequestCopyWith<$Res>  {
  factory $ClearPlaylistRequestCopyWith(ClearPlaylistRequest value, $Res Function(ClearPlaylistRequest) _then) = _$ClearPlaylistRequestCopyWithImpl;
@useResult
$Res call({
 Playlist playlist, PresentationSession? session, bool force
});


$PlaylistCopyWith<$Res> get playlist;$PresentationSessionCopyWith<$Res>? get session;

}
/// @nodoc
class _$ClearPlaylistRequestCopyWithImpl<$Res>
    implements $ClearPlaylistRequestCopyWith<$Res> {
  _$ClearPlaylistRequestCopyWithImpl(this._self, this._then);

  final ClearPlaylistRequest _self;
  final $Res Function(ClearPlaylistRequest) _then;

/// Create a copy of ClearPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playlist = null,Object? session = freezed,Object? force = null,}) {
  return _then(ClearPlaylistRequest(
null == playlist ? _self.playlist : playlist // ignore: cast_nullable_to_non_nullable
as Playlist,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as PresentationSession?,force: null == force ? _self.force : force // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ClearPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaylistCopyWith<$Res> get playlist {
  
  return $PlaylistCopyWith<$Res>(_self.playlist, (value) {
    return _then(_self.copyWith(playlist: value));
  });
}/// Create a copy of ClearPlaylistRequest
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Playlist playlist)?  success,TResult Function( PresentationSession session)?  beingPresented,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ClearPlaylistSuccess() when success != null:
return success(_that.playlist);case ClearPlaylistBeingPresented() when beingPresented != null:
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
case ClearPlaylistSuccess():
return success(_that.playlist);case ClearPlaylistBeingPresented():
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
case ClearPlaylistSuccess() when success != null:
return success(_that.playlist);case ClearPlaylistBeingPresented() when beingPresented != null:
return beingPresented(_that.session);case _:
  return null;

}
}

}

/// @nodoc


class ClearPlaylistSuccess implements ClearPlaylistResult {
  const ClearPlaylistSuccess(this.playlist);
  

 final  Playlist playlist;

/// Create a copy of ClearPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClearPlaylistSuccessCopyWith<ClearPlaylistSuccess> get copyWith => _$ClearPlaylistSuccessCopyWithImpl<ClearPlaylistSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearPlaylistSuccess&&(identical(other.playlist, playlist) || other.playlist == playlist));
}


@override
int get hashCode {
    return Object.hash(runtimeType,playlist);
}

@override
String toString() {
    return 'ClearPlaylistResult.success(playlist: $playlist)';
}


}

/// @nodoc
abstract mixin class $ClearPlaylistSuccessCopyWith<$Res> implements $ClearPlaylistResultCopyWith<$Res> {
  factory $ClearPlaylistSuccessCopyWith(ClearPlaylistSuccess value, $Res Function(ClearPlaylistSuccess) _then) = _$ClearPlaylistSuccessCopyWithImpl;
@useResult
$Res call({
 Playlist playlist
});


$PlaylistCopyWith<$Res> get playlist;

}
/// @nodoc
class _$ClearPlaylistSuccessCopyWithImpl<$Res>
    implements $ClearPlaylistSuccessCopyWith<$Res> {
  _$ClearPlaylistSuccessCopyWithImpl(this._self, this._then);

  final ClearPlaylistSuccess _self;
  final $Res Function(ClearPlaylistSuccess) _then;

/// Create a copy of ClearPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? playlist = null,}) {
  return _then(ClearPlaylistSuccess(
null == playlist ? _self.playlist : playlist // ignore: cast_nullable_to_non_nullable
as Playlist,
  ));
}

/// Create a copy of ClearPlaylistResult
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


class ClearPlaylistBeingPresented implements ClearPlaylistResult {
  const ClearPlaylistBeingPresented(this.session);
  

 final  PresentationSession session;

/// Create a copy of ClearPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClearPlaylistBeingPresentedCopyWith<ClearPlaylistBeingPresented> get copyWith => _$ClearPlaylistBeingPresentedCopyWithImpl<ClearPlaylistBeingPresented>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearPlaylistBeingPresented&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode {
    return Object.hash(runtimeType,session);
}

@override
String toString() {
    return 'ClearPlaylistResult.beingPresented(session: $session)';
}


}

/// @nodoc
abstract mixin class $ClearPlaylistBeingPresentedCopyWith<$Res> implements $ClearPlaylistResultCopyWith<$Res> {
  factory $ClearPlaylistBeingPresentedCopyWith(ClearPlaylistBeingPresented value, $Res Function(ClearPlaylistBeingPresented) _then) = _$ClearPlaylistBeingPresentedCopyWithImpl;
@useResult
$Res call({
 PresentationSession session
});


$PresentationSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$ClearPlaylistBeingPresentedCopyWithImpl<$Res>
    implements $ClearPlaylistBeingPresentedCopyWith<$Res> {
  _$ClearPlaylistBeingPresentedCopyWithImpl(this._self, this._then);

  final ClearPlaylistBeingPresented _self;
  final $Res Function(ClearPlaylistBeingPresented) _then;

/// Create a copy of ClearPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(ClearPlaylistBeingPresented(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as PresentationSession,
  ));
}

/// Create a copy of ClearPlaylistResult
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
