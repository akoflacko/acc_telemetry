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
mixin _$AiPreview {

 String get provider; String get model; String get system; String get user;/// A cached answer exists: pressing the button shows it without a request.
 bool get cached;
/// Create a copy of AiPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiPreviewCopyWith<AiPreview> get copyWith => _$AiPreviewCopyWithImpl<AiPreview>(this as AiPreview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiPreview&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.model, model) || other.model == model)&&(identical(other.system, system) || other.system == system)&&(identical(other.user, user) || other.user == user)&&(identical(other.cached, cached) || other.cached == cached));
}


@override
int get hashCode => Object.hash(runtimeType,provider,model,system,user,cached);

@override
String toString() {
  return 'AiPreview(provider: $provider, model: $model, system: $system, user: $user, cached: $cached)';
}


}

/// @nodoc
abstract mixin class $AiPreviewCopyWith<$Res>  {
  factory $AiPreviewCopyWith(AiPreview value, $Res Function(AiPreview) _then) = _$AiPreviewCopyWithImpl;
@useResult
$Res call({
 String provider, String model, String system, String user, bool cached
});




}
/// @nodoc
class _$AiPreviewCopyWithImpl<$Res>
    implements $AiPreviewCopyWith<$Res> {
  _$AiPreviewCopyWithImpl(this._self, this._then);

  final AiPreview _self;
  final $Res Function(AiPreview) _then;

/// Create a copy of AiPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = null,Object? model = null,Object? system = null,Object? user = null,Object? cached = null,}) {
  return _then(_self.copyWith(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,system: null == system ? _self.system : system // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as String,cached: null == cached ? _self.cached : cached // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AiPreview].
extension AiPreviewPatterns on AiPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiPreview() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiPreview value)  $default,){
final _that = this;
switch (_that) {
case _AiPreview():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiPreview value)?  $default,){
final _that = this;
switch (_that) {
case _AiPreview() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String provider,  String model,  String system,  String user,  bool cached)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiPreview() when $default != null:
return $default(_that.provider,_that.model,_that.system,_that.user,_that.cached);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String provider,  String model,  String system,  String user,  bool cached)  $default,) {final _that = this;
switch (_that) {
case _AiPreview():
return $default(_that.provider,_that.model,_that.system,_that.user,_that.cached);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String provider,  String model,  String system,  String user,  bool cached)?  $default,) {final _that = this;
switch (_that) {
case _AiPreview() when $default != null:
return $default(_that.provider,_that.model,_that.system,_that.user,_that.cached);case _:
  return null;

}
}

}

/// @nodoc


class _AiPreview implements AiPreview {
  const _AiPreview({required this.provider, required this.model, required this.system, required this.user, required this.cached});
  

@override final  String provider;
@override final  String model;
@override final  String system;
@override final  String user;
/// A cached answer exists: pressing the button shows it without a request.
@override final  bool cached;

/// Create a copy of AiPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiPreviewCopyWith<_AiPreview> get copyWith => __$AiPreviewCopyWithImpl<_AiPreview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiPreview&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.model, model) || other.model == model)&&(identical(other.system, system) || other.system == system)&&(identical(other.user, user) || other.user == user)&&(identical(other.cached, cached) || other.cached == cached));
}


@override
int get hashCode => Object.hash(runtimeType,provider,model,system,user,cached);

@override
String toString() {
  return 'AiPreview(provider: $provider, model: $model, system: $system, user: $user, cached: $cached)';
}


}

/// @nodoc
abstract mixin class _$AiPreviewCopyWith<$Res> implements $AiPreviewCopyWith<$Res> {
  factory _$AiPreviewCopyWith(_AiPreview value, $Res Function(_AiPreview) _then) = __$AiPreviewCopyWithImpl;
@override @useResult
$Res call({
 String provider, String model, String system, String user, bool cached
});




}
/// @nodoc
class __$AiPreviewCopyWithImpl<$Res>
    implements _$AiPreviewCopyWith<$Res> {
  __$AiPreviewCopyWithImpl(this._self, this._then);

  final _AiPreview _self;
  final $Res Function(_AiPreview) _then;

/// Create a copy of AiPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = null,Object? model = null,Object? system = null,Object? user = null,Object? cached = null,}) {
  return _then(_AiPreview(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,system: null == system ? _self.system : system // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as String,cached: null == cached ? _self.cached : cached // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$AiLoss {

 String get segment; double get timeLostS; String get reason;
/// Create a copy of AiLoss
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiLossCopyWith<AiLoss> get copyWith => _$AiLossCopyWithImpl<AiLoss>(this as AiLoss, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiLoss&&(identical(other.segment, segment) || other.segment == segment)&&(identical(other.timeLostS, timeLostS) || other.timeLostS == timeLostS)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,segment,timeLostS,reason);

@override
String toString() {
  return 'AiLoss(segment: $segment, timeLostS: $timeLostS, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $AiLossCopyWith<$Res>  {
  factory $AiLossCopyWith(AiLoss value, $Res Function(AiLoss) _then) = _$AiLossCopyWithImpl;
@useResult
$Res call({
 String segment, double timeLostS, String reason
});




}
/// @nodoc
class _$AiLossCopyWithImpl<$Res>
    implements $AiLossCopyWith<$Res> {
  _$AiLossCopyWithImpl(this._self, this._then);

  final AiLoss _self;
  final $Res Function(AiLoss) _then;

/// Create a copy of AiLoss
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? segment = null,Object? timeLostS = null,Object? reason = null,}) {
  return _then(_self.copyWith(
segment: null == segment ? _self.segment : segment // ignore: cast_nullable_to_non_nullable
as String,timeLostS: null == timeLostS ? _self.timeLostS : timeLostS // ignore: cast_nullable_to_non_nullable
as double,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AiLoss].
extension AiLossPatterns on AiLoss {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiLoss value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiLoss() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiLoss value)  $default,){
final _that = this;
switch (_that) {
case _AiLoss():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiLoss value)?  $default,){
final _that = this;
switch (_that) {
case _AiLoss() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String segment,  double timeLostS,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiLoss() when $default != null:
return $default(_that.segment,_that.timeLostS,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String segment,  double timeLostS,  String reason)  $default,) {final _that = this;
switch (_that) {
case _AiLoss():
return $default(_that.segment,_that.timeLostS,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String segment,  double timeLostS,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _AiLoss() when $default != null:
return $default(_that.segment,_that.timeLostS,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _AiLoss implements AiLoss {
  const _AiLoss({required this.segment, required this.timeLostS, required this.reason});
  

@override final  String segment;
@override final  double timeLostS;
@override final  String reason;

/// Create a copy of AiLoss
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiLossCopyWith<_AiLoss> get copyWith => __$AiLossCopyWithImpl<_AiLoss>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiLoss&&(identical(other.segment, segment) || other.segment == segment)&&(identical(other.timeLostS, timeLostS) || other.timeLostS == timeLostS)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,segment,timeLostS,reason);

@override
String toString() {
  return 'AiLoss(segment: $segment, timeLostS: $timeLostS, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$AiLossCopyWith<$Res> implements $AiLossCopyWith<$Res> {
  factory _$AiLossCopyWith(_AiLoss value, $Res Function(_AiLoss) _then) = __$AiLossCopyWithImpl;
@override @useResult
$Res call({
 String segment, double timeLostS, String reason
});




}
/// @nodoc
class __$AiLossCopyWithImpl<$Res>
    implements _$AiLossCopyWith<$Res> {
  __$AiLossCopyWithImpl(this._self, this._then);

  final _AiLoss _self;
  final $Res Function(_AiLoss) _then;

/// Create a copy of AiLoss
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? segment = null,Object? timeLostS = null,Object? reason = null,}) {
  return _then(_AiLoss(
segment: null == segment ? _self.segment : segment // ignore: cast_nullable_to_non_nullable
as String,timeLostS: null == timeLostS ? _self.timeLostS : timeLostS // ignore: cast_nullable_to_non_nullable
as double,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AiAdvice {

 String get segment; String get advice;
/// Create a copy of AiAdvice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiAdviceCopyWith<AiAdvice> get copyWith => _$AiAdviceCopyWithImpl<AiAdvice>(this as AiAdvice, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiAdvice&&(identical(other.segment, segment) || other.segment == segment)&&(identical(other.advice, advice) || other.advice == advice));
}


@override
int get hashCode => Object.hash(runtimeType,segment,advice);

@override
String toString() {
  return 'AiAdvice(segment: $segment, advice: $advice)';
}


}

/// @nodoc
abstract mixin class $AiAdviceCopyWith<$Res>  {
  factory $AiAdviceCopyWith(AiAdvice value, $Res Function(AiAdvice) _then) = _$AiAdviceCopyWithImpl;
@useResult
$Res call({
 String segment, String advice
});




}
/// @nodoc
class _$AiAdviceCopyWithImpl<$Res>
    implements $AiAdviceCopyWith<$Res> {
  _$AiAdviceCopyWithImpl(this._self, this._then);

  final AiAdvice _self;
  final $Res Function(AiAdvice) _then;

/// Create a copy of AiAdvice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? segment = null,Object? advice = null,}) {
  return _then(_self.copyWith(
segment: null == segment ? _self.segment : segment // ignore: cast_nullable_to_non_nullable
as String,advice: null == advice ? _self.advice : advice // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AiAdvice].
extension AiAdvicePatterns on AiAdvice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiAdvice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiAdvice() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiAdvice value)  $default,){
final _that = this;
switch (_that) {
case _AiAdvice():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiAdvice value)?  $default,){
final _that = this;
switch (_that) {
case _AiAdvice() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String segment,  String advice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiAdvice() when $default != null:
return $default(_that.segment,_that.advice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String segment,  String advice)  $default,) {final _that = this;
switch (_that) {
case _AiAdvice():
return $default(_that.segment,_that.advice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String segment,  String advice)?  $default,) {final _that = this;
switch (_that) {
case _AiAdvice() when $default != null:
return $default(_that.segment,_that.advice);case _:
  return null;

}
}

}

/// @nodoc


class _AiAdvice implements AiAdvice {
  const _AiAdvice({required this.segment, required this.advice});
  

@override final  String segment;
@override final  String advice;

/// Create a copy of AiAdvice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiAdviceCopyWith<_AiAdvice> get copyWith => __$AiAdviceCopyWithImpl<_AiAdvice>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiAdvice&&(identical(other.segment, segment) || other.segment == segment)&&(identical(other.advice, advice) || other.advice == advice));
}


@override
int get hashCode => Object.hash(runtimeType,segment,advice);

@override
String toString() {
  return 'AiAdvice(segment: $segment, advice: $advice)';
}


}

/// @nodoc
abstract mixin class _$AiAdviceCopyWith<$Res> implements $AiAdviceCopyWith<$Res> {
  factory _$AiAdviceCopyWith(_AiAdvice value, $Res Function(_AiAdvice) _then) = __$AiAdviceCopyWithImpl;
@override @useResult
$Res call({
 String segment, String advice
});




}
/// @nodoc
class __$AiAdviceCopyWithImpl<$Res>
    implements _$AiAdviceCopyWith<$Res> {
  __$AiAdviceCopyWithImpl(this._self, this._then);

  final _AiAdvice _self;
  final $Res Function(_AiAdvice) _then;

/// Create a copy of AiAdvice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? segment = null,Object? advice = null,}) {
  return _then(_AiAdvice(
segment: null == segment ? _self.segment : segment // ignore: cast_nullable_to_non_nullable
as String,advice: null == advice ? _self.advice : advice // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AiAnswer {

 String get summary; List<AiLoss> get topLosses; List<AiAdvice> get corners; bool get fromCache; DateTime get createdAt; String get provider; String get model;
/// Create a copy of AiAnswer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiAnswerCopyWith<AiAnswer> get copyWith => _$AiAnswerCopyWithImpl<AiAnswer>(this as AiAnswer, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiAnswer&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.topLosses, topLosses)&&const DeepCollectionEquality().equals(other.corners, corners)&&(identical(other.fromCache, fromCache) || other.fromCache == fromCache)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.model, model) || other.model == model));
}


@override
int get hashCode => Object.hash(runtimeType,summary,const DeepCollectionEquality().hash(topLosses),const DeepCollectionEquality().hash(corners),fromCache,createdAt,provider,model);

@override
String toString() {
  return 'AiAnswer(summary: $summary, topLosses: $topLosses, corners: $corners, fromCache: $fromCache, createdAt: $createdAt, provider: $provider, model: $model)';
}


}

/// @nodoc
abstract mixin class $AiAnswerCopyWith<$Res>  {
  factory $AiAnswerCopyWith(AiAnswer value, $Res Function(AiAnswer) _then) = _$AiAnswerCopyWithImpl;
@useResult
$Res call({
 String summary, List<AiLoss> topLosses, List<AiAdvice> corners, bool fromCache, DateTime createdAt, String provider, String model
});




}
/// @nodoc
class _$AiAnswerCopyWithImpl<$Res>
    implements $AiAnswerCopyWith<$Res> {
  _$AiAnswerCopyWithImpl(this._self, this._then);

  final AiAnswer _self;
  final $Res Function(AiAnswer) _then;

/// Create a copy of AiAnswer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? topLosses = null,Object? corners = null,Object? fromCache = null,Object? createdAt = null,Object? provider = null,Object? model = null,}) {
  return _then(_self.copyWith(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,topLosses: null == topLosses ? _self.topLosses : topLosses // ignore: cast_nullable_to_non_nullable
as List<AiLoss>,corners: null == corners ? _self.corners : corners // ignore: cast_nullable_to_non_nullable
as List<AiAdvice>,fromCache: null == fromCache ? _self.fromCache : fromCache // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AiAnswer].
extension AiAnswerPatterns on AiAnswer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiAnswer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiAnswer() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiAnswer value)  $default,){
final _that = this;
switch (_that) {
case _AiAnswer():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiAnswer value)?  $default,){
final _that = this;
switch (_that) {
case _AiAnswer() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String summary,  List<AiLoss> topLosses,  List<AiAdvice> corners,  bool fromCache,  DateTime createdAt,  String provider,  String model)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiAnswer() when $default != null:
return $default(_that.summary,_that.topLosses,_that.corners,_that.fromCache,_that.createdAt,_that.provider,_that.model);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String summary,  List<AiLoss> topLosses,  List<AiAdvice> corners,  bool fromCache,  DateTime createdAt,  String provider,  String model)  $default,) {final _that = this;
switch (_that) {
case _AiAnswer():
return $default(_that.summary,_that.topLosses,_that.corners,_that.fromCache,_that.createdAt,_that.provider,_that.model);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String summary,  List<AiLoss> topLosses,  List<AiAdvice> corners,  bool fromCache,  DateTime createdAt,  String provider,  String model)?  $default,) {final _that = this;
switch (_that) {
case _AiAnswer() when $default != null:
return $default(_that.summary,_that.topLosses,_that.corners,_that.fromCache,_that.createdAt,_that.provider,_that.model);case _:
  return null;

}
}

}

/// @nodoc


class _AiAnswer implements AiAnswer {
  const _AiAnswer({required this.summary, required final  List<AiLoss> topLosses, required final  List<AiAdvice> corners, required this.fromCache, required this.createdAt, required this.provider, required this.model}): _topLosses = topLosses,_corners = corners;
  

@override final  String summary;
 final  List<AiLoss> _topLosses;
@override List<AiLoss> get topLosses {
  if (_topLosses is EqualUnmodifiableListView) return _topLosses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topLosses);
}

 final  List<AiAdvice> _corners;
@override List<AiAdvice> get corners {
  if (_corners is EqualUnmodifiableListView) return _corners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_corners);
}

@override final  bool fromCache;
@override final  DateTime createdAt;
@override final  String provider;
@override final  String model;

/// Create a copy of AiAnswer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiAnswerCopyWith<_AiAnswer> get copyWith => __$AiAnswerCopyWithImpl<_AiAnswer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiAnswer&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._topLosses, _topLosses)&&const DeepCollectionEquality().equals(other._corners, _corners)&&(identical(other.fromCache, fromCache) || other.fromCache == fromCache)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.model, model) || other.model == model));
}


@override
int get hashCode => Object.hash(runtimeType,summary,const DeepCollectionEquality().hash(_topLosses),const DeepCollectionEquality().hash(_corners),fromCache,createdAt,provider,model);

@override
String toString() {
  return 'AiAnswer(summary: $summary, topLosses: $topLosses, corners: $corners, fromCache: $fromCache, createdAt: $createdAt, provider: $provider, model: $model)';
}


}

/// @nodoc
abstract mixin class _$AiAnswerCopyWith<$Res> implements $AiAnswerCopyWith<$Res> {
  factory _$AiAnswerCopyWith(_AiAnswer value, $Res Function(_AiAnswer) _then) = __$AiAnswerCopyWithImpl;
@override @useResult
$Res call({
 String summary, List<AiLoss> topLosses, List<AiAdvice> corners, bool fromCache, DateTime createdAt, String provider, String model
});




}
/// @nodoc
class __$AiAnswerCopyWithImpl<$Res>
    implements _$AiAnswerCopyWith<$Res> {
  __$AiAnswerCopyWithImpl(this._self, this._then);

  final _AiAnswer _self;
  final $Res Function(_AiAnswer) _then;

/// Create a copy of AiAnswer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? topLosses = null,Object? corners = null,Object? fromCache = null,Object? createdAt = null,Object? provider = null,Object? model = null,}) {
  return _then(_AiAnswer(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,topLosses: null == topLosses ? _self._topLosses : topLosses // ignore: cast_nullable_to_non_nullable
as List<AiLoss>,corners: null == corners ? _self._corners : corners // ignore: cast_nullable_to_non_nullable
as List<AiAdvice>,fromCache: null == fromCache ? _self.fromCache : fromCache // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AiResult<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiResult<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AiResult<$T>()';
}


}

/// @nodoc
class $AiResultCopyWith<T,$Res>  {
$AiResultCopyWith(AiResult<T> _, $Res Function(AiResult<T>) __);
}


/// Adds pattern-matching-related methods to [AiResult].
extension AiResultPatterns<T> on AiResult<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AiOk<T> value)?  ok,TResult Function( AiFailed<T> value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AiOk() when ok != null:
return ok(_that);case AiFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AiOk<T> value)  ok,required TResult Function( AiFailed<T> value)  failed,}){
final _that = this;
switch (_that) {
case AiOk():
return ok(_that);case AiFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AiOk<T> value)?  ok,TResult? Function( AiFailed<T> value)?  failed,}){
final _that = this;
switch (_that) {
case AiOk() when ok != null:
return ok(_that);case AiFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T value)?  ok,TResult Function( AiFailureKind kind,  String message,  Duration? retryAfter)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AiOk() when ok != null:
return ok(_that.value);case AiFailed() when failed != null:
return failed(_that.kind,_that.message,_that.retryAfter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T value)  ok,required TResult Function( AiFailureKind kind,  String message,  Duration? retryAfter)  failed,}) {final _that = this;
switch (_that) {
case AiOk():
return ok(_that.value);case AiFailed():
return failed(_that.kind,_that.message,_that.retryAfter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T value)?  ok,TResult? Function( AiFailureKind kind,  String message,  Duration? retryAfter)?  failed,}) {final _that = this;
switch (_that) {
case AiOk() when ok != null:
return ok(_that.value);case AiFailed() when failed != null:
return failed(_that.kind,_that.message,_that.retryAfter);case _:
  return null;

}
}

}

/// @nodoc


class AiOk<T> implements AiResult<T> {
  const AiOk(this.value);
  

 final  T value;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiOkCopyWith<T, AiOk<T>> get copyWith => _$AiOkCopyWithImpl<T, AiOk<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiOk<T>&&const DeepCollectionEquality().equals(other.value, value));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(value));

@override
String toString() {
  return 'AiResult<$T>.ok(value: $value)';
}


}

/// @nodoc
abstract mixin class $AiOkCopyWith<T,$Res> implements $AiResultCopyWith<T, $Res> {
  factory $AiOkCopyWith(AiOk<T> value, $Res Function(AiOk<T>) _then) = _$AiOkCopyWithImpl;
@useResult
$Res call({
 T value
});




}
/// @nodoc
class _$AiOkCopyWithImpl<T,$Res>
    implements $AiOkCopyWith<T, $Res> {
  _$AiOkCopyWithImpl(this._self, this._then);

  final AiOk<T> _self;
  final $Res Function(AiOk<T>) _then;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = freezed,}) {
  return _then(AiOk<T>(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class AiFailed<T> implements AiResult<T> {
  const AiFailed({required this.kind, required this.message, this.retryAfter});
  

 final  AiFailureKind kind;
 final  String message;
 final  Duration? retryAfter;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiFailedCopyWith<T, AiFailed<T>> get copyWith => _$AiFailedCopyWithImpl<T, AiFailed<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiFailed<T>&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.message, message) || other.message == message)&&(identical(other.retryAfter, retryAfter) || other.retryAfter == retryAfter));
}


@override
int get hashCode => Object.hash(runtimeType,kind,message,retryAfter);

@override
String toString() {
  return 'AiResult<$T>.failed(kind: $kind, message: $message, retryAfter: $retryAfter)';
}


}

/// @nodoc
abstract mixin class $AiFailedCopyWith<T,$Res> implements $AiResultCopyWith<T, $Res> {
  factory $AiFailedCopyWith(AiFailed<T> value, $Res Function(AiFailed<T>) _then) = _$AiFailedCopyWithImpl;
@useResult
$Res call({
 AiFailureKind kind, String message, Duration? retryAfter
});




}
/// @nodoc
class _$AiFailedCopyWithImpl<T,$Res>
    implements $AiFailedCopyWith<T, $Res> {
  _$AiFailedCopyWithImpl(this._self, this._then);

  final AiFailed<T> _self;
  final $Res Function(AiFailed<T>) _then;

/// Create a copy of AiResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? message = null,Object? retryAfter = freezed,}) {
  return _then(AiFailed<T>(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AiFailureKind,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,retryAfter: freezed == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}


}

/// @nodoc
mixin _$AiSettings {

 AiProvider get provider; String get model; String get baseUrl; bool get hasKey;
/// Create a copy of AiSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiSettingsCopyWith<AiSettings> get copyWith => _$AiSettingsCopyWithImpl<AiSettings>(this as AiSettings, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiSettings&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.model, model) || other.model == model)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.hasKey, hasKey) || other.hasKey == hasKey));
}


@override
int get hashCode => Object.hash(runtimeType,provider,model,baseUrl,hasKey);

@override
String toString() {
  return 'AiSettings(provider: $provider, model: $model, baseUrl: $baseUrl, hasKey: $hasKey)';
}


}

/// @nodoc
abstract mixin class $AiSettingsCopyWith<$Res>  {
  factory $AiSettingsCopyWith(AiSettings value, $Res Function(AiSettings) _then) = _$AiSettingsCopyWithImpl;
@useResult
$Res call({
 AiProvider provider, String model, String baseUrl, bool hasKey
});




}
/// @nodoc
class _$AiSettingsCopyWithImpl<$Res>
    implements $AiSettingsCopyWith<$Res> {
  _$AiSettingsCopyWithImpl(this._self, this._then);

  final AiSettings _self;
  final $Res Function(AiSettings) _then;

/// Create a copy of AiSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provider = null,Object? model = null,Object? baseUrl = null,Object? hasKey = null,}) {
  return _then(_self.copyWith(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as AiProvider,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,hasKey: null == hasKey ? _self.hasKey : hasKey // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AiSettings].
extension AiSettingsPatterns on AiSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiSettings value)  $default,){
final _that = this;
switch (_that) {
case _AiSettings():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AiSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AiProvider provider,  String model,  String baseUrl,  bool hasKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiSettings() when $default != null:
return $default(_that.provider,_that.model,_that.baseUrl,_that.hasKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AiProvider provider,  String model,  String baseUrl,  bool hasKey)  $default,) {final _that = this;
switch (_that) {
case _AiSettings():
return $default(_that.provider,_that.model,_that.baseUrl,_that.hasKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AiProvider provider,  String model,  String baseUrl,  bool hasKey)?  $default,) {final _that = this;
switch (_that) {
case _AiSettings() when $default != null:
return $default(_that.provider,_that.model,_that.baseUrl,_that.hasKey);case _:
  return null;

}
}

}

/// @nodoc


class _AiSettings implements AiSettings {
  const _AiSettings({this.provider = AiProvider.gemini, this.model = 'gemini-2.5-flash', this.baseUrl = 'https://generativelanguage.googleapis.com', this.hasKey = false});
  

@override@JsonKey() final  AiProvider provider;
@override@JsonKey() final  String model;
@override@JsonKey() final  String baseUrl;
@override@JsonKey() final  bool hasKey;

/// Create a copy of AiSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiSettingsCopyWith<_AiSettings> get copyWith => __$AiSettingsCopyWithImpl<_AiSettings>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiSettings&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.model, model) || other.model == model)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.hasKey, hasKey) || other.hasKey == hasKey));
}


@override
int get hashCode => Object.hash(runtimeType,provider,model,baseUrl,hasKey);

@override
String toString() {
  return 'AiSettings(provider: $provider, model: $model, baseUrl: $baseUrl, hasKey: $hasKey)';
}


}

/// @nodoc
abstract mixin class _$AiSettingsCopyWith<$Res> implements $AiSettingsCopyWith<$Res> {
  factory _$AiSettingsCopyWith(_AiSettings value, $Res Function(_AiSettings) _then) = __$AiSettingsCopyWithImpl;
@override @useResult
$Res call({
 AiProvider provider, String model, String baseUrl, bool hasKey
});




}
/// @nodoc
class __$AiSettingsCopyWithImpl<$Res>
    implements _$AiSettingsCopyWith<$Res> {
  __$AiSettingsCopyWithImpl(this._self, this._then);

  final _AiSettings _self;
  final $Res Function(_AiSettings) _then;

/// Create a copy of AiSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provider = null,Object? model = null,Object? baseUrl = null,Object? hasKey = null,}) {
  return _then(_AiSettings(
provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as AiProvider,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,hasKey: null == hasKey ? _self.hasKey : hasKey // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ReferenceChoice {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferenceChoice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReferenceChoice()';
}


}

/// @nodoc
class $ReferenceChoiceCopyWith<$Res>  {
$ReferenceChoiceCopyWith(ReferenceChoice _, $Res Function(ReferenceChoice) __);
}


/// Adds pattern-matching-related methods to [ReferenceChoice].
extension ReferenceChoicePatterns on ReferenceChoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReferenceBest value)?  best,TResult Function( ReferenceLap value)?  lap,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReferenceBest() when best != null:
return best(_that);case ReferenceLap() when lap != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReferenceBest value)  best,required TResult Function( ReferenceLap value)  lap,}){
final _that = this;
switch (_that) {
case ReferenceBest():
return best(_that);case ReferenceLap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReferenceBest value)?  best,TResult? Function( ReferenceLap value)?  lap,}){
final _that = this;
switch (_that) {
case ReferenceBest() when best != null:
return best(_that);case ReferenceLap() when lap != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  best,TResult Function( int lapId)?  lap,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReferenceBest() when best != null:
return best();case ReferenceLap() when lap != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  best,required TResult Function( int lapId)  lap,}) {final _that = this;
switch (_that) {
case ReferenceBest():
return best();case ReferenceLap():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  best,TResult? Function( int lapId)?  lap,}) {final _that = this;
switch (_that) {
case ReferenceBest() when best != null:
return best();case ReferenceLap() when lap != null:
return lap(_that.lapId);case _:
  return null;

}
}

}

/// @nodoc


class ReferenceBest implements ReferenceChoice {
  const ReferenceBest();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferenceBest);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReferenceChoice.best()';
}


}




/// @nodoc


class ReferenceLap implements ReferenceChoice {
  const ReferenceLap(this.lapId);
  

 final  int lapId;

/// Create a copy of ReferenceChoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReferenceLapCopyWith<ReferenceLap> get copyWith => _$ReferenceLapCopyWithImpl<ReferenceLap>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReferenceLap&&(identical(other.lapId, lapId) || other.lapId == lapId));
}


@override
int get hashCode => Object.hash(runtimeType,lapId);

@override
String toString() {
  return 'ReferenceChoice.lap(lapId: $lapId)';
}


}

/// @nodoc
abstract mixin class $ReferenceLapCopyWith<$Res> implements $ReferenceChoiceCopyWith<$Res> {
  factory $ReferenceLapCopyWith(ReferenceLap value, $Res Function(ReferenceLap) _then) = _$ReferenceLapCopyWithImpl;
@useResult
$Res call({
 int lapId
});




}
/// @nodoc
class _$ReferenceLapCopyWithImpl<$Res>
    implements $ReferenceLapCopyWith<$Res> {
  _$ReferenceLapCopyWithImpl(this._self, this._then);

  final ReferenceLap _self;
  final $Res Function(ReferenceLap) _then;

/// Create a copy of ReferenceChoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lapId = null,}) {
  return _then(ReferenceLap(
null == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$AnalysisSettings {

/// null = the last session's
 String? get track;/// null = the last session's
 String? get carModel; ReferenceChoice get reference; double get pressureLow; double get pressureHigh; int get gridPoints;
/// Create a copy of AnalysisSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisSettingsCopyWith<AnalysisSettings> get copyWith => _$AnalysisSettingsCopyWithImpl<AnalysisSettings>(this as AnalysisSettings, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisSettings&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.pressureLow, pressureLow) || other.pressureLow == pressureLow)&&(identical(other.pressureHigh, pressureHigh) || other.pressureHigh == pressureHigh)&&(identical(other.gridPoints, gridPoints) || other.gridPoints == gridPoints));
}


@override
int get hashCode => Object.hash(runtimeType,track,carModel,reference,pressureLow,pressureHigh,gridPoints);

@override
String toString() {
  return 'AnalysisSettings(track: $track, carModel: $carModel, reference: $reference, pressureLow: $pressureLow, pressureHigh: $pressureHigh, gridPoints: $gridPoints)';
}


}

/// @nodoc
abstract mixin class $AnalysisSettingsCopyWith<$Res>  {
  factory $AnalysisSettingsCopyWith(AnalysisSettings value, $Res Function(AnalysisSettings) _then) = _$AnalysisSettingsCopyWithImpl;
@useResult
$Res call({
 String? track, String? carModel, ReferenceChoice reference, double pressureLow, double pressureHigh, int gridPoints
});


$ReferenceChoiceCopyWith<$Res> get reference;

}
/// @nodoc
class _$AnalysisSettingsCopyWithImpl<$Res>
    implements $AnalysisSettingsCopyWith<$Res> {
  _$AnalysisSettingsCopyWithImpl(this._self, this._then);

  final AnalysisSettings _self;
  final $Res Function(AnalysisSettings) _then;

/// Create a copy of AnalysisSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? track = freezed,Object? carModel = freezed,Object? reference = null,Object? pressureLow = null,Object? pressureHigh = null,Object? gridPoints = null,}) {
  return _then(_self.copyWith(
track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String?,carModel: freezed == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String?,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as ReferenceChoice,pressureLow: null == pressureLow ? _self.pressureLow : pressureLow // ignore: cast_nullable_to_non_nullable
as double,pressureHigh: null == pressureHigh ? _self.pressureHigh : pressureHigh // ignore: cast_nullable_to_non_nullable
as double,gridPoints: null == gridPoints ? _self.gridPoints : gridPoints // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AnalysisSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReferenceChoiceCopyWith<$Res> get reference {
  
  return $ReferenceChoiceCopyWith<$Res>(_self.reference, (value) {
    return _then(_self.copyWith(reference: value));
  });
}
}


/// Adds pattern-matching-related methods to [AnalysisSettings].
extension AnalysisSettingsPatterns on AnalysisSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalysisSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalysisSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalysisSettings value)  $default,){
final _that = this;
switch (_that) {
case _AnalysisSettings():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalysisSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AnalysisSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? track,  String? carModel,  ReferenceChoice reference,  double pressureLow,  double pressureHigh,  int gridPoints)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalysisSettings() when $default != null:
return $default(_that.track,_that.carModel,_that.reference,_that.pressureLow,_that.pressureHigh,_that.gridPoints);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? track,  String? carModel,  ReferenceChoice reference,  double pressureLow,  double pressureHigh,  int gridPoints)  $default,) {final _that = this;
switch (_that) {
case _AnalysisSettings():
return $default(_that.track,_that.carModel,_that.reference,_that.pressureLow,_that.pressureHigh,_that.gridPoints);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? track,  String? carModel,  ReferenceChoice reference,  double pressureLow,  double pressureHigh,  int gridPoints)?  $default,) {final _that = this;
switch (_that) {
case _AnalysisSettings() when $default != null:
return $default(_that.track,_that.carModel,_that.reference,_that.pressureLow,_that.pressureHigh,_that.gridPoints);case _:
  return null;

}
}

}

/// @nodoc


class _AnalysisSettings implements AnalysisSettings {
  const _AnalysisSettings({this.track, this.carModel, this.reference = const ReferenceChoice.best(), this.pressureLow = 26.0, this.pressureHigh = 27.5, this.gridPoints = 2000});
  

/// null = the last session's
@override final  String? track;
/// null = the last session's
@override final  String? carModel;
@override@JsonKey() final  ReferenceChoice reference;
@override@JsonKey() final  double pressureLow;
@override@JsonKey() final  double pressureHigh;
@override@JsonKey() final  int gridPoints;

/// Create a copy of AnalysisSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalysisSettingsCopyWith<_AnalysisSettings> get copyWith => __$AnalysisSettingsCopyWithImpl<_AnalysisSettings>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalysisSettings&&(identical(other.track, track) || other.track == track)&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.pressureLow, pressureLow) || other.pressureLow == pressureLow)&&(identical(other.pressureHigh, pressureHigh) || other.pressureHigh == pressureHigh)&&(identical(other.gridPoints, gridPoints) || other.gridPoints == gridPoints));
}


@override
int get hashCode => Object.hash(runtimeType,track,carModel,reference,pressureLow,pressureHigh,gridPoints);

@override
String toString() {
  return 'AnalysisSettings(track: $track, carModel: $carModel, reference: $reference, pressureLow: $pressureLow, pressureHigh: $pressureHigh, gridPoints: $gridPoints)';
}


}

/// @nodoc
abstract mixin class _$AnalysisSettingsCopyWith<$Res> implements $AnalysisSettingsCopyWith<$Res> {
  factory _$AnalysisSettingsCopyWith(_AnalysisSettings value, $Res Function(_AnalysisSettings) _then) = __$AnalysisSettingsCopyWithImpl;
@override @useResult
$Res call({
 String? track, String? carModel, ReferenceChoice reference, double pressureLow, double pressureHigh, int gridPoints
});


@override $ReferenceChoiceCopyWith<$Res> get reference;

}
/// @nodoc
class __$AnalysisSettingsCopyWithImpl<$Res>
    implements _$AnalysisSettingsCopyWith<$Res> {
  __$AnalysisSettingsCopyWithImpl(this._self, this._then);

  final _AnalysisSettings _self;
  final $Res Function(_AnalysisSettings) _then;

/// Create a copy of AnalysisSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? track = freezed,Object? carModel = freezed,Object? reference = null,Object? pressureLow = null,Object? pressureHigh = null,Object? gridPoints = null,}) {
  return _then(_AnalysisSettings(
track: freezed == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String?,carModel: freezed == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String?,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as ReferenceChoice,pressureLow: null == pressureLow ? _self.pressureLow : pressureLow // ignore: cast_nullable_to_non_nullable
as double,pressureHigh: null == pressureHigh ? _self.pressureHigh : pressureHigh // ignore: cast_nullable_to_non_nullable
as double,gridPoints: null == gridPoints ? _self.gridPoints : gridPoints // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AnalysisSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReferenceChoiceCopyWith<$Res> get reference {
  
  return $ReferenceChoiceCopyWith<$Res>(_self.reference, (value) {
    return _then(_self.copyWith(reference: value));
  });
}
}

// dart format on
