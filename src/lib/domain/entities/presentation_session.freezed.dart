// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'presentation_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PresentationSession {


/// Create a copy of PresentationSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresentationSessionCopyWith<PresentationSession> get copyWith => _$PresentationSessionCopyWithImpl<PresentationSession>(this as PresentationSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PresentationSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PresentationSession&&(identical(other.presenting, _this.presenting) || other.presenting == _this.presenting)&&(identical(other.currentIndex, _this.currentIndex) || other.currentIndex == _this.currentIndex)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PresentationSession;
  return Object.hash(runtimeType,_this.presenting,_this.currentIndex,_this.hidden);
}

@override
String toString() {
  final _this = this as PresentationSession;
  return 'PresentationSession(presenting: ${_this.presenting}, currentIndex: ${_this.currentIndex}, hidden: ${_this.hidden})';
}


}

/// @nodoc
abstract mixin class $PresentationSessionCopyWith<$Res>  {
  factory $PresentationSessionCopyWith(PresentationSession value, $Res Function(PresentationSession) _then) = _$PresentationSessionCopyWithImpl;
@useResult
$Res call({
 Deck presenting, int currentIndex, bool hidden
});


$DeckCopyWith<$Res> get presenting;

}
/// @nodoc
class _$PresentationSessionCopyWithImpl<$Res>
    implements $PresentationSessionCopyWith<$Res> {
  _$PresentationSessionCopyWithImpl(this._self, this._then);

  final PresentationSession _self;
  final $Res Function(PresentationSession) _then;

/// Create a copy of PresentationSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? presenting = null,Object? currentIndex = null,Object? hidden = null,}) {
  return _then(PresentationSession(
presenting: null == presenting ? _self.presenting : presenting // ignore: cast_nullable_to_non_nullable
as Deck,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PresentationSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get presenting {
  
  return $DeckCopyWith<$Res>(_self.presenting, (value) {
    return _then(_self.copyWith(presenting: value));
  });
}
}


/// Adds pattern-matching-related methods to [PresentationSession].
extension PresentationSessionPatterns on PresentationSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({required TResult orElse(),}){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(){
final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({required TResult orElse(),}) {final _that = this;
switch (_that) {
case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>() {final _that = this;
switch (_that) {
case _:
  return null;

}
}

}

// dart format on
