// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_parser.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeckParserResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckParserResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckParserResult()';
}


}

/// @nodoc
class $DeckParserResultCopyWith<$Res>  {
$DeckParserResultCopyWith(DeckParserResult _, $Res Function(DeckParserResult) __);
}


/// Adds pattern-matching-related methods to [DeckParserResult].
extension DeckParserResultPatterns on DeckParserResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeckParserSuccess value)?  success,TResult Function( DeckParserFaild value)?  faild,TResult Function( DeckParserFileDoesNotExist value)?  fileDoesNotExist,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeckParserSuccess() when success != null:
return success(_that);case DeckParserFaild() when faild != null:
return faild(_that);case DeckParserFileDoesNotExist() when fileDoesNotExist != null:
return fileDoesNotExist(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeckParserSuccess value)  success,required TResult Function( DeckParserFaild value)  faild,required TResult Function( DeckParserFileDoesNotExist value)  fileDoesNotExist,}){
final _that = this;
switch (_that) {
case DeckParserSuccess():
return success(_that);case DeckParserFaild():
return faild(_that);case DeckParserFileDoesNotExist():
return fileDoesNotExist(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeckParserSuccess value)?  success,TResult? Function( DeckParserFaild value)?  faild,TResult? Function( DeckParserFileDoesNotExist value)?  fileDoesNotExist,}){
final _that = this;
switch (_that) {
case DeckParserSuccess() when success != null:
return success(_that);case DeckParserFaild() when faild != null:
return faild(_that);case DeckParserFileDoesNotExist() when fileDoesNotExist != null:
return fileDoesNotExist(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Deck parsedDeck)?  success,TResult Function( String message)?  faild,TResult Function()?  fileDoesNotExist,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeckParserSuccess() when success != null:
return success(_that.parsedDeck);case DeckParserFaild() when faild != null:
return faild(_that.message);case DeckParserFileDoesNotExist() when fileDoesNotExist != null:
return fileDoesNotExist();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Deck parsedDeck)  success,required TResult Function( String message)  faild,required TResult Function()  fileDoesNotExist,}) {final _that = this;
switch (_that) {
case DeckParserSuccess():
return success(_that.parsedDeck);case DeckParserFaild():
return faild(_that.message);case DeckParserFileDoesNotExist():
return fileDoesNotExist();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Deck parsedDeck)?  success,TResult? Function( String message)?  faild,TResult? Function()?  fileDoesNotExist,}) {final _that = this;
switch (_that) {
case DeckParserSuccess() when success != null:
return success(_that.parsedDeck);case DeckParserFaild() when faild != null:
return faild(_that.message);case DeckParserFileDoesNotExist() when fileDoesNotExist != null:
return fileDoesNotExist();case _:
  return null;

}
}

}

/// @nodoc


class DeckParserSuccess implements DeckParserResult {
  const DeckParserSuccess({required this.parsedDeck});
  

 final  Deck parsedDeck;

/// Create a copy of DeckParserResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckParserSuccessCopyWith<DeckParserSuccess> get copyWith => _$DeckParserSuccessCopyWithImpl<DeckParserSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckParserSuccess&&(identical(other.parsedDeck, parsedDeck) || other.parsedDeck == parsedDeck));
}


@override
int get hashCode {
    return Object.hash(runtimeType,parsedDeck);
}

@override
String toString() {
    return 'DeckParserResult.success(parsedDeck: $parsedDeck)';
}


}

/// @nodoc
abstract mixin class $DeckParserSuccessCopyWith<$Res> implements $DeckParserResultCopyWith<$Res> {
  factory $DeckParserSuccessCopyWith(DeckParserSuccess value, $Res Function(DeckParserSuccess) _then) = _$DeckParserSuccessCopyWithImpl;
@useResult
$Res call({
 Deck parsedDeck
});


$DeckCopyWith<$Res> get parsedDeck;

}
/// @nodoc
class _$DeckParserSuccessCopyWithImpl<$Res>
    implements $DeckParserSuccessCopyWith<$Res> {
  _$DeckParserSuccessCopyWithImpl(this._self, this._then);

  final DeckParserSuccess _self;
  final $Res Function(DeckParserSuccess) _then;

/// Create a copy of DeckParserResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? parsedDeck = null,}) {
  return _then(DeckParserSuccess(
parsedDeck: null == parsedDeck ? _self.parsedDeck : parsedDeck // ignore: cast_nullable_to_non_nullable
as Deck,
  ));
}

/// Create a copy of DeckParserResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckCopyWith<$Res> get parsedDeck {
  
  return $DeckCopyWith<$Res>(_self.parsedDeck, (value) {
    return _then(_self.copyWith(parsedDeck: value));
  });
}
}

/// @nodoc


class DeckParserFaild implements DeckParserResult {
  const DeckParserFaild({required this.message});
  

 final  String message;

/// Create a copy of DeckParserResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckParserFaildCopyWith<DeckParserFaild> get copyWith => _$DeckParserFaildCopyWithImpl<DeckParserFaild>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckParserFaild&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'DeckParserResult.faild(message: $message)';
}


}

/// @nodoc
abstract mixin class $DeckParserFaildCopyWith<$Res> implements $DeckParserResultCopyWith<$Res> {
  factory $DeckParserFaildCopyWith(DeckParserFaild value, $Res Function(DeckParserFaild) _then) = _$DeckParserFaildCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$DeckParserFaildCopyWithImpl<$Res>
    implements $DeckParserFaildCopyWith<$Res> {
  _$DeckParserFaildCopyWithImpl(this._self, this._then);

  final DeckParserFaild _self;
  final $Res Function(DeckParserFaild) _then;

/// Create a copy of DeckParserResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(DeckParserFaild(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DeckParserFileDoesNotExist implements DeckParserResult {
  const DeckParserFileDoesNotExist();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckParserFileDoesNotExist);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckParserResult.fileDoesNotExist()';
}


}




// dart format on
