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


/// Create a copy of ImportDecksToPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportDecksToPlaylistRequestCopyWith<ImportDecksToPlaylistRequest> get copyWith => _$ImportDecksToPlaylistRequestCopyWithImpl<ImportDecksToPlaylistRequest>(this as ImportDecksToPlaylistRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportDecksToPlaylistRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportDecksToPlaylistRequest&&(identical(other.playlist, _this.playlist) || other.playlist == _this.playlist));
}


@override
int get hashCode {
  final _this = this as ImportDecksToPlaylistRequest;
  return Object.hash(runtimeType,_this.playlist);
}

@override
String toString() {
  final _this = this as ImportDecksToPlaylistRequest;
  return 'ImportDecksToPlaylistRequest(playlist: ${_this.playlist})';
}


}

/// @nodoc
abstract mixin class $ImportDecksToPlaylistRequestCopyWith<$Res>  {
  factory $ImportDecksToPlaylistRequestCopyWith(ImportDecksToPlaylistRequest value, $Res Function(ImportDecksToPlaylistRequest) _then) = _$ImportDecksToPlaylistRequestCopyWithImpl;
@useResult
$Res call({
 Playlist playlist
});


$PlaylistCopyWith<$Res> get playlist;

}
/// @nodoc
class _$ImportDecksToPlaylistRequestCopyWithImpl<$Res>
    implements $ImportDecksToPlaylistRequestCopyWith<$Res> {
  _$ImportDecksToPlaylistRequestCopyWithImpl(this._self, this._then);

  final ImportDecksToPlaylistRequest _self;
  final $Res Function(ImportDecksToPlaylistRequest) _then;

/// Create a copy of ImportDecksToPlaylistRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playlist = null,}) {
  return _then(ImportDecksToPlaylistRequest(
null == playlist ? _self.playlist : playlist // ignore: cast_nullable_to_non_nullable
as Playlist,
  ));
}
/// Create a copy of ImportDecksToPlaylistRequest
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Playlist playlist,  List<Deck> imported)?  success,TResult Function()?  cancelled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ImportDecksToPlaylistSuccess() when success != null:
return success(_that.playlist,_that.imported);case ImportDecksToPlaylistCancelled() when cancelled != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Playlist playlist,  List<Deck> imported)  success,required TResult Function()  cancelled,}) {final _that = this;
switch (_that) {
case ImportDecksToPlaylistSuccess():
return success(_that.playlist,_that.imported);case ImportDecksToPlaylistCancelled():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Playlist playlist,  List<Deck> imported)?  success,TResult? Function()?  cancelled,}) {final _that = this;
switch (_that) {
case ImportDecksToPlaylistSuccess() when success != null:
return success(_that.playlist,_that.imported);case ImportDecksToPlaylistCancelled() when cancelled != null:
return cancelled();case _:
  return null;

}
}

}

/// @nodoc


class ImportDecksToPlaylistSuccess implements ImportDecksToPlaylistResult {
  const ImportDecksToPlaylistSuccess(this.playlist,  List<Deck> imported): _imported = imported;
  

 final  Playlist playlist;
 final  List<Deck> _imported;
 List<Deck> get imported {
  if (_imported is EqualUnmodifiableListView) return _imported;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imported);
}


/// Create a copy of ImportDecksToPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportDecksToPlaylistSuccessCopyWith<ImportDecksToPlaylistSuccess> get copyWith => _$ImportDecksToPlaylistSuccessCopyWithImpl<ImportDecksToPlaylistSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportDecksToPlaylistSuccess&&(identical(other.playlist, playlist) || other.playlist == playlist)&&const DeepCollectionEquality().equals(other.imported, _imported));
}


@override
int get hashCode {
    return Object.hash(runtimeType,playlist,const DeepCollectionEquality().hash(_imported));
}

@override
String toString() {
    return 'ImportDecksToPlaylistResult.success(playlist: $playlist, imported: $imported)';
}


}

/// @nodoc
abstract mixin class $ImportDecksToPlaylistSuccessCopyWith<$Res> implements $ImportDecksToPlaylistResultCopyWith<$Res> {
  factory $ImportDecksToPlaylistSuccessCopyWith(ImportDecksToPlaylistSuccess value, $Res Function(ImportDecksToPlaylistSuccess) _then) = _$ImportDecksToPlaylistSuccessCopyWithImpl;
@useResult
$Res call({
 Playlist playlist, List<Deck> imported
});


$PlaylistCopyWith<$Res> get playlist;

}
/// @nodoc
class _$ImportDecksToPlaylistSuccessCopyWithImpl<$Res>
    implements $ImportDecksToPlaylistSuccessCopyWith<$Res> {
  _$ImportDecksToPlaylistSuccessCopyWithImpl(this._self, this._then);

  final ImportDecksToPlaylistSuccess _self;
  final $Res Function(ImportDecksToPlaylistSuccess) _then;

/// Create a copy of ImportDecksToPlaylistResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? playlist = null,Object? imported = null,}) {
  return _then(ImportDecksToPlaylistSuccess(
null == playlist ? _self.playlist : playlist // ignore: cast_nullable_to_non_nullable
as Playlist,null == imported ? _self._imported : imported // ignore: cast_nullable_to_non_nullable
as List<Deck>,
  ));
}

/// Create a copy of ImportDecksToPlaylistResult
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


class ImportDecksToPlaylistCancelled implements ImportDecksToPlaylistResult {
  const ImportDecksToPlaylistCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportDecksToPlaylistCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImportDecksToPlaylistResult.cancelled()';
}


}




// dart format on
