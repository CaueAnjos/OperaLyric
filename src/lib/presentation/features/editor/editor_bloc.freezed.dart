// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'editor_bloc.dart';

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditorSession&&(identical(other.editing, _this.editing) || other.editing == _this.editing)&&(identical(other.selected, _this.selected) || other.selected == _this.selected)&&(identical(other.isDirty, _this.isDirty) || other.isDirty == _this.isDirty));
}


@override
int get hashCode {
  final _this = this as EditorSession;
  return Object.hash(runtimeType,_this.editing,_this.selected,_this.isDirty);
}

@override
String toString() {
  final _this = this as EditorSession;
  return 'EditorSession(editing: ${_this.editing}, selected: ${_this.selected}, isDirty: ${_this.isDirty})';
}


}

/// @nodoc
abstract mixin class $EditorSessionCopyWith<$Res>  {
  factory $EditorSessionCopyWith(EditorSession value, $Res Function(EditorSession) _then) = _$EditorSessionCopyWithImpl;
@useResult
$Res call({
 Deck editing, Slide? selected, bool isDirty
});


$DeckCopyWith<$Res> get editing;$SlideCopyWith<$Res>? get selected;

}
/// @nodoc
class _$EditorSessionCopyWithImpl<$Res>
    implements $EditorSessionCopyWith<$Res> {
  _$EditorSessionCopyWithImpl(this._self, this._then);

  final EditorSession _self;
  final $Res Function(EditorSession) _then;

/// Create a copy of EditorSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? editing = null,Object? selected = freezed,Object? isDirty = null,}) {
  return _then(EditorSession(
editing: null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as Deck,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Slide?,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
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
$SlideCopyWith<$Res>? get selected {
    if (_self.selected == null) {
    return null;
  }

  return $SlideCopyWith<$Res>(_self.selected!, (value) {
    return _then(_self.copyWith(selected: value));
  });
}
}



// dart format on
