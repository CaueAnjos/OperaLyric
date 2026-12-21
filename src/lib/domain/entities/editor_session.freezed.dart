// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'editor_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EditorSession {


/// Create a copy of EditorSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditorSessionCopyWith<EditorSession> get copyWith => _$EditorSessionCopyWithImpl<EditorSession>(this as EditorSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EditorSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditorSession&&(identical(other.editing, _this.editing) || other.editing == _this.editing)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.selectedIndex, _this.selectedIndex) || other.selectedIndex == _this.selectedIndex)&&(identical(other.autoSave, _this.autoSave) || other.autoSave == _this.autoSave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EditorSession;
  return Object.hash(runtimeType,_this.editing,_this.reference,_this.selectedIndex,_this.autoSave);
}

@override
String toString() {
  final _this = this as EditorSession;
  return 'EditorSession(editing: ${_this.editing}, reference: ${_this.reference}, selectedIndex: ${_this.selectedIndex}, autoSave: ${_this.autoSave})';
}


}

/// @nodoc
abstract mixin class $EditorSessionCopyWith<$Res>  {
  factory $EditorSessionCopyWith(EditorSession value, $Res Function(EditorSession) _then) = _$EditorSessionCopyWithImpl;
@useResult
$Res call({
 Deck editing, Deck? reference, int selectedIndex, bool autoSave
});


$DeckCopyWith<$Res> get editing;$DeckCopyWith<$Res>? get reference;

}
/// @nodoc
class _$EditorSessionCopyWithImpl<$Res>
    implements $EditorSessionCopyWith<$Res> {
  _$EditorSessionCopyWithImpl(this._self, this._then);

  final EditorSession _self;
  final $Res Function(EditorSession) _then;

/// Create a copy of EditorSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? editing = null,Object? reference = freezed,Object? selectedIndex = null,Object? autoSave = null,}) {
  return _then(EditorSession(
editing: null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as Deck,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as Deck?,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,autoSave: null == autoSave ? _self.autoSave : autoSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of EditorSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get editing {
  
  return $DeckCopyWith<$Res>(_self.editing, (value) {
    return _then(_self.copyWith(editing: value));
  });
}/// Create a copy of EditorSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res>? get reference {
    if (_self.reference == null) {
    return null;
  }

  return $DeckCopyWith<$Res>(_self.reference!, (value) {
    return _then(_self.copyWith(reference: value));
  });
}
}


/// Adds pattern-matching-related methods to [EditorSession].
extension EditorSessionPatterns on EditorSession {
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
