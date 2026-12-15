// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_deck_to_playlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddDeckToPlaylistCommand {


/// Create a copy of AddDeckToPlaylistCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddDeckToPlaylistCommandCopyWith<AddDeckToPlaylistCommand> get copyWith => _$AddDeckToPlaylistCommandCopyWithImpl<AddDeckToPlaylistCommand>(this as AddDeckToPlaylistCommand, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AddDeckToPlaylistCommand;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddDeckToPlaylistCommand&&(identical(other.toAdd, _this.toAdd) || other.toAdd == _this.toAdd));
}


@override
int get hashCode {
  final _this = this as AddDeckToPlaylistCommand;
  return Object.hash(runtimeType,_this.toAdd);
}

@override
String toString() {
  final _this = this as AddDeckToPlaylistCommand;
  return 'AddDeckToPlaylistCommand(toAdd: ${_this.toAdd})';
}


}

/// @nodoc
abstract mixin class $AddDeckToPlaylistCommandCopyWith<$Res>  {
  factory $AddDeckToPlaylistCommandCopyWith(AddDeckToPlaylistCommand value, $Res Function(AddDeckToPlaylistCommand) _then) = _$AddDeckToPlaylistCommandCopyWithImpl;
@useResult
$Res call({
 Deck toAdd
});


$DeckCopyWith<$Res> get toAdd;

}
/// @nodoc
class _$AddDeckToPlaylistCommandCopyWithImpl<$Res>
    implements $AddDeckToPlaylistCommandCopyWith<$Res> {
  _$AddDeckToPlaylistCommandCopyWithImpl(this._self, this._then);

  final AddDeckToPlaylistCommand _self;
  final $Res Function(AddDeckToPlaylistCommand) _then;

/// Create a copy of AddDeckToPlaylistCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? toAdd = null,}) {
  return _then(AddDeckToPlaylistCommand(
toAdd: null == toAdd ? _self.toAdd : toAdd // ignore: cast_nullable_to_non_nullable
as Deck,
  ));
}
/// Create a copy of AddDeckToPlaylistCommand
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get toAdd {
  
  return $DeckCopyWith<$Res>(_self.toAdd, (value) {
    return _then(_self.copyWith(toAdd: value));
  });
}
}



// dart format on
