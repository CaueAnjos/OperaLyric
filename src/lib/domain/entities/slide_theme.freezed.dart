// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'slide_theme.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ColorValue {


/// Create a copy of ColorValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ColorValueCopyWith<ColorValue> get copyWith => _$ColorValueCopyWithImpl<ColorValue>(this as ColorValue, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ColorValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ColorValue&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ColorValue;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as ColorValue;
  return 'ColorValue(value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ColorValueCopyWith<$Res>  {
  factory $ColorValueCopyWith(ColorValue value, $Res Function(ColorValue) _then) = _$ColorValueCopyWithImpl;
@useResult
$Res call({
 int value
});




}
/// @nodoc
class _$ColorValueCopyWithImpl<$Res>
    implements $ColorValueCopyWith<$Res> {
  _$ColorValueCopyWithImpl(this._self, this._then);

  final ColorValue _self;
  final $Res Function(ColorValue) _then;

/// Create a copy of ColorValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,}) {
  return _then(ColorValue(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ColorValue].
extension ColorValuePatterns on ColorValue {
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


/// @nodoc
mixin _$SlideTheme {


/// Create a copy of SlideTheme
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlideThemeCopyWith<SlideTheme> get copyWith => _$SlideThemeCopyWithImpl<SlideTheme>(this as SlideTheme, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SlideTheme;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SlideTheme&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.gradient, _this.gradient)&&(identical(other.accent, _this.accent) || other.accent == _this.accent)&&(identical(other.dark, _this.dark) || other.dark == _this.dark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SlideTheme;
  return Object.hash(runtimeType,_this.name,const DeepCollectionEquality().hash(_this.gradient),_this.accent,_this.dark);
}

@override
String toString() {
  final _this = this as SlideTheme;
  return 'SlideTheme(name: ${_this.name}, gradient: ${_this.gradient}, accent: ${_this.accent}, dark: ${_this.dark})';
}


}

/// @nodoc
abstract mixin class $SlideThemeCopyWith<$Res>  {
  factory $SlideThemeCopyWith(SlideTheme value, $Res Function(SlideTheme) _then) = _$SlideThemeCopyWithImpl;
@useResult
$Res call({
 String name, List<ColorValue> gradient, ColorValue accent, bool dark
});


$ColorValueCopyWith<$Res> get accent;

}
/// @nodoc
class _$SlideThemeCopyWithImpl<$Res>
    implements $SlideThemeCopyWith<$Res> {
  _$SlideThemeCopyWithImpl(this._self, this._then);

  final SlideTheme _self;
  final $Res Function(SlideTheme) _then;

/// Create a copy of SlideTheme
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? gradient = null,Object? accent = null,Object? dark = null,}) {
  return _then(SlideTheme(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,gradient: null == gradient ? _self.gradient : gradient // ignore: cast_nullable_to_non_nullable
as List<ColorValue>,accent: null == accent ? _self.accent : accent // ignore: cast_nullable_to_non_nullable
as ColorValue,dark: null == dark ? _self.dark : dark // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SlideTheme
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColorValueCopyWith<$Res> get accent {
  
  return $ColorValueCopyWith<$Res>(_self.accent, (value) {
    return _then(_self.copyWith(accent: value));
  });
}
}


/// Adds pattern-matching-related methods to [SlideTheme].
extension SlideThemePatterns on SlideTheme {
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
