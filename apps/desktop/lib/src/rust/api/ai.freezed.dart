// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AiOutcomeDto {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiOutcomeDto);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AiOutcomeDto()';
}


}

/// @nodoc
class $AiOutcomeDtoCopyWith<$Res>  {
$AiOutcomeDtoCopyWith(AiOutcomeDto _, $Res Function(AiOutcomeDto) __);
}


/// Adds pattern-matching-related methods to [AiOutcomeDto].
extension AiOutcomeDtoPatterns on AiOutcomeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AiOutcomeDto_Answer value)?  answer,TResult Function( AiOutcomeDto_Failed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AiOutcomeDto_Answer() when answer != null:
return answer(_that);case AiOutcomeDto_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AiOutcomeDto_Answer value)  answer,required TResult Function( AiOutcomeDto_Failed value)  failed,}){
final _that = this;
switch (_that) {
case AiOutcomeDto_Answer():
return answer(_that);case AiOutcomeDto_Failed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AiOutcomeDto_Answer value)?  answer,TResult? Function( AiOutcomeDto_Failed value)?  failed,}){
final _that = this;
switch (_that) {
case AiOutcomeDto_Answer() when answer != null:
return answer(_that);case AiOutcomeDto_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AiAnswerDto field0)?  answer,TResult Function( AiFailureKind kind,  String message,  BigInt? retryAfterS)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AiOutcomeDto_Answer() when answer != null:
return answer(_that.field0);case AiOutcomeDto_Failed() when failed != null:
return failed(_that.kind,_that.message,_that.retryAfterS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AiAnswerDto field0)  answer,required TResult Function( AiFailureKind kind,  String message,  BigInt? retryAfterS)  failed,}) {final _that = this;
switch (_that) {
case AiOutcomeDto_Answer():
return answer(_that.field0);case AiOutcomeDto_Failed():
return failed(_that.kind,_that.message,_that.retryAfterS);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AiAnswerDto field0)?  answer,TResult? Function( AiFailureKind kind,  String message,  BigInt? retryAfterS)?  failed,}) {final _that = this;
switch (_that) {
case AiOutcomeDto_Answer() when answer != null:
return answer(_that.field0);case AiOutcomeDto_Failed() when failed != null:
return failed(_that.kind,_that.message,_that.retryAfterS);case _:
  return null;

}
}

}

/// @nodoc


class AiOutcomeDto_Answer extends AiOutcomeDto {
  const AiOutcomeDto_Answer(this.field0): super._();
  

 final  AiAnswerDto field0;

/// Create a copy of AiOutcomeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiOutcomeDto_AnswerCopyWith<AiOutcomeDto_Answer> get copyWith => _$AiOutcomeDto_AnswerCopyWithImpl<AiOutcomeDto_Answer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiOutcomeDto_Answer&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'AiOutcomeDto.answer(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $AiOutcomeDto_AnswerCopyWith<$Res> implements $AiOutcomeDtoCopyWith<$Res> {
  factory $AiOutcomeDto_AnswerCopyWith(AiOutcomeDto_Answer value, $Res Function(AiOutcomeDto_Answer) _then) = _$AiOutcomeDto_AnswerCopyWithImpl;
@useResult
$Res call({
 AiAnswerDto field0
});




}
/// @nodoc
class _$AiOutcomeDto_AnswerCopyWithImpl<$Res>
    implements $AiOutcomeDto_AnswerCopyWith<$Res> {
  _$AiOutcomeDto_AnswerCopyWithImpl(this._self, this._then);

  final AiOutcomeDto_Answer _self;
  final $Res Function(AiOutcomeDto_Answer) _then;

/// Create a copy of AiOutcomeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(AiOutcomeDto_Answer(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as AiAnswerDto,
  ));
}


}

/// @nodoc


class AiOutcomeDto_Failed extends AiOutcomeDto {
  const AiOutcomeDto_Failed({required this.kind, required this.message, this.retryAfterS}): super._();
  

 final  AiFailureKind kind;
 final  String message;
 final  BigInt? retryAfterS;

/// Create a copy of AiOutcomeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiOutcomeDto_FailedCopyWith<AiOutcomeDto_Failed> get copyWith => _$AiOutcomeDto_FailedCopyWithImpl<AiOutcomeDto_Failed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiOutcomeDto_Failed&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.message, message) || other.message == message)&&(identical(other.retryAfterS, retryAfterS) || other.retryAfterS == retryAfterS));
}


@override
int get hashCode => Object.hash(runtimeType,kind,message,retryAfterS);

@override
String toString() {
  return 'AiOutcomeDto.failed(kind: $kind, message: $message, retryAfterS: $retryAfterS)';
}


}

/// @nodoc
abstract mixin class $AiOutcomeDto_FailedCopyWith<$Res> implements $AiOutcomeDtoCopyWith<$Res> {
  factory $AiOutcomeDto_FailedCopyWith(AiOutcomeDto_Failed value, $Res Function(AiOutcomeDto_Failed) _then) = _$AiOutcomeDto_FailedCopyWithImpl;
@useResult
$Res call({
 AiFailureKind kind, String message, BigInt? retryAfterS
});




}
/// @nodoc
class _$AiOutcomeDto_FailedCopyWithImpl<$Res>
    implements $AiOutcomeDto_FailedCopyWith<$Res> {
  _$AiOutcomeDto_FailedCopyWithImpl(this._self, this._then);

  final AiOutcomeDto_Failed _self;
  final $Res Function(AiOutcomeDto_Failed) _then;

/// Create a copy of AiOutcomeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? message = null,Object? retryAfterS = freezed,}) {
  return _then(AiOutcomeDto_Failed(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AiFailureKind,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,retryAfterS: freezed == retryAfterS ? _self.retryAfterS : retryAfterS // ignore: cast_nullable_to_non_nullable
as BigInt?,
  ));
}


}

/// @nodoc
mixin _$AiTextOutcomeDto {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiTextOutcomeDto);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AiTextOutcomeDto()';
}


}

/// @nodoc
class $AiTextOutcomeDtoCopyWith<$Res>  {
$AiTextOutcomeDtoCopyWith(AiTextOutcomeDto _, $Res Function(AiTextOutcomeDto) __);
}


/// Adds pattern-matching-related methods to [AiTextOutcomeDto].
extension AiTextOutcomeDtoPatterns on AiTextOutcomeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AiTextOutcomeDto_Answer value)?  answer,TResult Function( AiTextOutcomeDto_Failed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AiTextOutcomeDto_Answer() when answer != null:
return answer(_that);case AiTextOutcomeDto_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AiTextOutcomeDto_Answer value)  answer,required TResult Function( AiTextOutcomeDto_Failed value)  failed,}){
final _that = this;
switch (_that) {
case AiTextOutcomeDto_Answer():
return answer(_that);case AiTextOutcomeDto_Failed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AiTextOutcomeDto_Answer value)?  answer,TResult? Function( AiTextOutcomeDto_Failed value)?  failed,}){
final _that = this;
switch (_that) {
case AiTextOutcomeDto_Answer() when answer != null:
return answer(_that);case AiTextOutcomeDto_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String field0)?  answer,TResult Function( AiFailureKind kind,  String message,  BigInt? retryAfterS)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AiTextOutcomeDto_Answer() when answer != null:
return answer(_that.field0);case AiTextOutcomeDto_Failed() when failed != null:
return failed(_that.kind,_that.message,_that.retryAfterS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String field0)  answer,required TResult Function( AiFailureKind kind,  String message,  BigInt? retryAfterS)  failed,}) {final _that = this;
switch (_that) {
case AiTextOutcomeDto_Answer():
return answer(_that.field0);case AiTextOutcomeDto_Failed():
return failed(_that.kind,_that.message,_that.retryAfterS);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String field0)?  answer,TResult? Function( AiFailureKind kind,  String message,  BigInt? retryAfterS)?  failed,}) {final _that = this;
switch (_that) {
case AiTextOutcomeDto_Answer() when answer != null:
return answer(_that.field0);case AiTextOutcomeDto_Failed() when failed != null:
return failed(_that.kind,_that.message,_that.retryAfterS);case _:
  return null;

}
}

}

/// @nodoc


class AiTextOutcomeDto_Answer extends AiTextOutcomeDto {
  const AiTextOutcomeDto_Answer(this.field0): super._();
  

 final  String field0;

/// Create a copy of AiTextOutcomeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiTextOutcomeDto_AnswerCopyWith<AiTextOutcomeDto_Answer> get copyWith => _$AiTextOutcomeDto_AnswerCopyWithImpl<AiTextOutcomeDto_Answer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiTextOutcomeDto_Answer&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'AiTextOutcomeDto.answer(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $AiTextOutcomeDto_AnswerCopyWith<$Res> implements $AiTextOutcomeDtoCopyWith<$Res> {
  factory $AiTextOutcomeDto_AnswerCopyWith(AiTextOutcomeDto_Answer value, $Res Function(AiTextOutcomeDto_Answer) _then) = _$AiTextOutcomeDto_AnswerCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$AiTextOutcomeDto_AnswerCopyWithImpl<$Res>
    implements $AiTextOutcomeDto_AnswerCopyWith<$Res> {
  _$AiTextOutcomeDto_AnswerCopyWithImpl(this._self, this._then);

  final AiTextOutcomeDto_Answer _self;
  final $Res Function(AiTextOutcomeDto_Answer) _then;

/// Create a copy of AiTextOutcomeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(AiTextOutcomeDto_Answer(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AiTextOutcomeDto_Failed extends AiTextOutcomeDto {
  const AiTextOutcomeDto_Failed({required this.kind, required this.message, this.retryAfterS}): super._();
  

 final  AiFailureKind kind;
 final  String message;
 final  BigInt? retryAfterS;

/// Create a copy of AiTextOutcomeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiTextOutcomeDto_FailedCopyWith<AiTextOutcomeDto_Failed> get copyWith => _$AiTextOutcomeDto_FailedCopyWithImpl<AiTextOutcomeDto_Failed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiTextOutcomeDto_Failed&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.message, message) || other.message == message)&&(identical(other.retryAfterS, retryAfterS) || other.retryAfterS == retryAfterS));
}


@override
int get hashCode => Object.hash(runtimeType,kind,message,retryAfterS);

@override
String toString() {
  return 'AiTextOutcomeDto.failed(kind: $kind, message: $message, retryAfterS: $retryAfterS)';
}


}

/// @nodoc
abstract mixin class $AiTextOutcomeDto_FailedCopyWith<$Res> implements $AiTextOutcomeDtoCopyWith<$Res> {
  factory $AiTextOutcomeDto_FailedCopyWith(AiTextOutcomeDto_Failed value, $Res Function(AiTextOutcomeDto_Failed) _then) = _$AiTextOutcomeDto_FailedCopyWithImpl;
@useResult
$Res call({
 AiFailureKind kind, String message, BigInt? retryAfterS
});




}
/// @nodoc
class _$AiTextOutcomeDto_FailedCopyWithImpl<$Res>
    implements $AiTextOutcomeDto_FailedCopyWith<$Res> {
  _$AiTextOutcomeDto_FailedCopyWithImpl(this._self, this._then);

  final AiTextOutcomeDto_Failed _self;
  final $Res Function(AiTextOutcomeDto_Failed) _then;

/// Create a copy of AiTextOutcomeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? message = null,Object? retryAfterS = freezed,}) {
  return _then(AiTextOutcomeDto_Failed(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AiFailureKind,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,retryAfterS: freezed == retryAfterS ? _self.retryAfterS : retryAfterS // ignore: cast_nullable_to_non_nullable
as BigInt?,
  ));
}


}

// dart format on
