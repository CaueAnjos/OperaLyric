// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remove_slide_from_edit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RemoveSlideFromEditRequest {


/// Create a copy of RemoveSlideFromEditRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveSlideFromEditRequestCopyWith<RemoveSlideFromEditRequest> get copyWith => _$RemoveSlideFromEditRequestCopyWithImpl<RemoveSlideFromEditRequest>(this as RemoveSlideFromEditRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RemoveSlideFromEditRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSlideFromEditRequest&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.presentationSession, _this.presentationSession) || other.presentationSession == _this.presentationSession)&&(identical(other.toRemove, _this.toRemove) || other.toRemove == _this.toRemove));
}


@override
int get hashCode {
  final _this = this as RemoveSlideFromEditRequest;
  return Object.hash(runtimeType,_this.session,_this.presentationSession,_this.toRemove);
}

@override
String toString() {
  final _this = this as RemoveSlideFromEditRequest;
  return 'RemoveSlideFromEditRequest(session: ${_this.session}, presentationSession: ${_this.presentationSession}, toRemove: ${_this.toRemove})';
}


}

/// @nodoc
abstract mixin class $RemoveSlideFromEditRequestCopyWith<$Res>  {
  factory $RemoveSlideFromEditRequestCopyWith(RemoveSlideFromEditRequest value, $Res Function(RemoveSlideFromEditRequest) _then) = _$RemoveSlideFromEditRequestCopyWithImpl;
@useResult
$Res call({
 EditorSession session, PresentationSession? presentationSession, Slide toRemove
});


$EditorSessionCopyWith<$Res> get session;$PresentationSessionCopyWith<$Res>? get presentationSession;$SlideCopyWith<$Res> get toRemove;

}
/// @nodoc
class _$RemoveSlideFromEditRequestCopyWithImpl<$Res>
    implements $RemoveSlideFromEditRequestCopyWith<$Res> {
  _$RemoveSlideFromEditRequestCopyWithImpl(this._self, this._then);

  final RemoveSlideFromEditRequest _self;
  final $Res Function(RemoveSlideFromEditRequest) _then;

/// Create a copy of RemoveSlideFromEditRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = null,Object? presentationSession = freezed,Object? toRemove = null,}) {
  return _then(RemoveSlideFromEditRequest(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as EditorSession,presentationSession: freezed == presentationSession ? _self.presentationSession : presentationSession // ignore: cast_nullable_to_non_nullable
as PresentationSession?,toRemove: null == toRemove ? _self.toRemove : toRemove // ignore: cast_nullable_to_non_nullable
as Slide,
  ));
}
/// Create a copy of RemoveSlideFromEditRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EditorSessionCopyWith<$Res> get session {
  
  return $EditorSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}/// Create a copy of RemoveSlideFromEditRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PresentationSessionCopyWith<$Res>? get presentationSession {
    if (_self.presentationSession == null) {
    return null;
  }

  return $PresentationSessionCopyWith<$Res>(_self.presentationSession!, (value) {
    return _then(_self.copyWith(presentationSession: value));
  });
}/// Create a copy of RemoveSlideFromEditRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SlideCopyWith<$Res> get toRemove {
  
  return $SlideCopyWith<$Res>(_self.toRemove, (value) {
    return _then(_self.copyWith(toRemove: value));
  });
}
}



/// @nodoc
mixin _$RemoveSlideFromEditResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSlideFromEditResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveSlideFromEditResult()';
}


}

/// @nodoc
class $RemoveSlideFromEditResultCopyWith<$Res>  {
$RemoveSlideFromEditResultCopyWith(RemoveSlideFromEditResult _, $Res Function(RemoveSlideFromEditResult) __);
}


/// Adds pattern-matching-related methods to [RemoveSlideFromEditResult].
extension RemoveSlideFromEditResultPatterns on RemoveSlideFromEditResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RemoveSlideFromEditSuccess value)?  success,TResult Function( RemoveSlideFromEditCancelled value)?  cancelled,TResult Function( RemoveSlideFromEditBeingPresented value)?  beingPresented,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess() when success != null:
return success(_that);case RemoveSlideFromEditCancelled() when cancelled != null:
return cancelled(_that);case RemoveSlideFromEditBeingPresented() when beingPresented != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RemoveSlideFromEditSuccess value)  success,required TResult Function( RemoveSlideFromEditCancelled value)  cancelled,required TResult Function( RemoveSlideFromEditBeingPresented value)  beingPresented,}){
final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess():
return success(_that);case RemoveSlideFromEditCancelled():
return cancelled(_that);case RemoveSlideFromEditBeingPresented():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RemoveSlideFromEditSuccess value)?  success,TResult? Function( RemoveSlideFromEditCancelled value)?  cancelled,TResult? Function( RemoveSlideFromEditBeingPresented value)?  beingPresented,}){
final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess() when success != null:
return success(_that);case RemoveSlideFromEditCancelled() when cancelled != null:
return cancelled(_that);case RemoveSlideFromEditBeingPresented() when beingPresented != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( EditorSession session)?  success,TResult Function()?  cancelled,TResult Function()?  beingPresented,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess() when success != null:
return success(_that.session);case RemoveSlideFromEditCancelled() when cancelled != null:
return cancelled();case RemoveSlideFromEditBeingPresented() when beingPresented != null:
return beingPresented();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( EditorSession session)  success,required TResult Function()  cancelled,required TResult Function()  beingPresented,}) {final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess():
return success(_that.session);case RemoveSlideFromEditCancelled():
return cancelled();case RemoveSlideFromEditBeingPresented():
return beingPresented();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( EditorSession session)?  success,TResult? Function()?  cancelled,TResult? Function()?  beingPresented,}) {final _that = this;
switch (_that) {
case RemoveSlideFromEditSuccess() when success != null:
return success(_that.session);case RemoveSlideFromEditCancelled() when cancelled != null:
return cancelled();case RemoveSlideFromEditBeingPresented() when beingPresented != null:
return beingPresented();case _:
  return null;

}
}

}

/// @nodoc


class RemoveSlideFromEditSuccess implements RemoveSlideFromEditResult {
  const RemoveSlideFromEditSuccess(this.session);
  

 final  EditorSession session;

/// Create a copy of RemoveSlideFromEditResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveSlideFromEditSuccessCopyWith<RemoveSlideFromEditSuccess> get copyWith => _$RemoveSlideFromEditSuccessCopyWithImpl<RemoveSlideFromEditSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSlideFromEditSuccess&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode {
    return Object.hash(runtimeType,session);
}

@override
String toString() {
    return 'RemoveSlideFromEditResult.success(session: $session)';
}


}

/// @nodoc
abstract mixin class $RemoveSlideFromEditSuccessCopyWith<$Res> implements $RemoveSlideFromEditResultCopyWith<$Res> {
  factory $RemoveSlideFromEditSuccessCopyWith(RemoveSlideFromEditSuccess value, $Res Function(RemoveSlideFromEditSuccess) _then) = _$RemoveSlideFromEditSuccessCopyWithImpl;
@useResult
$Res call({
 EditorSession session
});


$EditorSessionCopyWith<$Res> get session;

}
/// @nodoc
class _$RemoveSlideFromEditSuccessCopyWithImpl<$Res>
    implements $RemoveSlideFromEditSuccessCopyWith<$Res> {
  _$RemoveSlideFromEditSuccessCopyWithImpl(this._self, this._then);

  final RemoveSlideFromEditSuccess _self;
  final $Res Function(RemoveSlideFromEditSuccess) _then;

/// Create a copy of RemoveSlideFromEditResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(RemoveSlideFromEditSuccess(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as EditorSession,
  ));
}

/// Create a copy of RemoveSlideFromEditResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EditorSessionCopyWith<$Res> get session {
  
  return $EditorSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}

/// @nodoc


class RemoveSlideFromEditCancelled implements RemoveSlideFromEditResult {
  const RemoveSlideFromEditCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSlideFromEditCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveSlideFromEditResult.cancelled()';
}


}




/// @nodoc


class RemoveSlideFromEditBeingPresented implements RemoveSlideFromEditResult {
  const RemoveSlideFromEditBeingPresented();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSlideFromEditBeingPresented);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RemoveSlideFromEditResult.beingPresented()';
}


}




// dart format on
