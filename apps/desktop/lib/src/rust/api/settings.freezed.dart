// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReferenceDto {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferenceDto);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReferenceDto()';
}


}

/// @nodoc
class $ReferenceDtoCopyWith<$Res>  {
$ReferenceDtoCopyWith(ReferenceDto _, $Res Function(ReferenceDto) __);
}


/// Adds pattern-matching-related methods to [ReferenceDto].
extension ReferenceDtoPatterns on ReferenceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReferenceDto_Best value)?  best,TResult Function( ReferenceDto_Lap value)?  lap,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReferenceDto_Best() when best != null:
return best(_that);case ReferenceDto_Lap() when lap != null:
return lap(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReferenceDto_Best value)  best,required TResult Function( ReferenceDto_Lap value)  lap,}){
final _that = this;
switch (_that) {
case ReferenceDto_Best():
return best(_that);case ReferenceDto_Lap():
return lap(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReferenceDto_Best value)?  best,TResult? Function( ReferenceDto_Lap value)?  lap,}){
final _that = this;
switch (_that) {
case ReferenceDto_Best() when best != null:
return best(_that);case ReferenceDto_Lap() when lap != null:
return lap(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  best,TResult Function( PlatformInt64 lapId)?  lap,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReferenceDto_Best() when best != null:
return best();case ReferenceDto_Lap() when lap != null:
return lap(_that.lapId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  best,required TResult Function( PlatformInt64 lapId)  lap,}) {final _that = this;
switch (_that) {
case ReferenceDto_Best():
return best();case ReferenceDto_Lap():
return lap(_that.lapId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  best,TResult? Function( PlatformInt64 lapId)?  lap,}) {final _that = this;
switch (_that) {
case ReferenceDto_Best() when best != null:
return best();case ReferenceDto_Lap() when lap != null:
return lap(_that.lapId);case _:
  return null;

}
}

}

/// @nodoc


class ReferenceDto_Best extends ReferenceDto {
  const ReferenceDto_Best(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferenceDto_Best);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReferenceDto.best()';
}


}




/// @nodoc


class ReferenceDto_Lap extends ReferenceDto {
  const ReferenceDto_Lap({required this.lapId}): super._();
  

 final  PlatformInt64 lapId;

/// Create a copy of ReferenceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReferenceDto_LapCopyWith<ReferenceDto_Lap> get copyWith => _$ReferenceDto_LapCopyWithImpl<ReferenceDto_Lap>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferenceDto_Lap&&(identical(other.lapId, lapId) || other.lapId == lapId));
}


@override
int get hashCode => Object.hash(runtimeType,lapId);

@override
String toString() {
  return 'ReferenceDto.lap(lapId: $lapId)';
}


}

/// @nodoc
abstract mixin class $ReferenceDto_LapCopyWith<$Res> implements $ReferenceDtoCopyWith<$Res> {
  factory $ReferenceDto_LapCopyWith(ReferenceDto_Lap value, $Res Function(ReferenceDto_Lap) _then) = _$ReferenceDto_LapCopyWithImpl;
@useResult
$Res call({
 PlatformInt64 lapId
});




}
/// @nodoc
class _$ReferenceDto_LapCopyWithImpl<$Res>
    implements $ReferenceDto_LapCopyWith<$Res> {
  _$ReferenceDto_LapCopyWithImpl(this._self, this._then);

  final ReferenceDto_Lap _self;
  final $Res Function(ReferenceDto_Lap) _then;

/// Create a copy of ReferenceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lapId = null,}) {
  return _then(ReferenceDto_Lap(
lapId: null == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as PlatformInt64,
  ));
}


}

// dart format on
