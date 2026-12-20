// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'car_trace.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CarShape {

 double get frontAxle; double get rearAxle; double get trackWidth;
/// Create a copy of CarShape
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarShapeCopyWith<CarShape> get copyWith => _$CarShapeCopyWithImpl<CarShape>(this as CarShape, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarShape&&(identical(other.frontAxle, frontAxle) || other.frontAxle == frontAxle)&&(identical(other.rearAxle, rearAxle) || other.rearAxle == rearAxle)&&(identical(other.trackWidth, trackWidth) || other.trackWidth == trackWidth));
}


@override
int get hashCode => Object.hash(runtimeType,frontAxle,rearAxle,trackWidth);

@override
String toString() {
  return 'CarShape(frontAxle: $frontAxle, rearAxle: $rearAxle, trackWidth: $trackWidth)';
}


}

/// @nodoc
abstract mixin class $CarShapeCopyWith<$Res>  {
  factory $CarShapeCopyWith(CarShape value, $Res Function(CarShape) _then) = _$CarShapeCopyWithImpl;
@useResult
$Res call({
 double frontAxle, double rearAxle, double trackWidth
});




}
/// @nodoc
class _$CarShapeCopyWithImpl<$Res>
    implements $CarShapeCopyWith<$Res> {
  _$CarShapeCopyWithImpl(this._self, this._then);

  final CarShape _self;
  final $Res Function(CarShape) _then;

/// Create a copy of CarShape
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? frontAxle = null,Object? rearAxle = null,Object? trackWidth = null,}) {
  return _then(_self.copyWith(
frontAxle: null == frontAxle ? _self.frontAxle : frontAxle // ignore: cast_nullable_to_non_nullable
as double,rearAxle: null == rearAxle ? _self.rearAxle : rearAxle // ignore: cast_nullable_to_non_nullable
as double,trackWidth: null == trackWidth ? _self.trackWidth : trackWidth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CarShape].
extension CarShapePatterns on CarShape {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarShape value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarShape() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarShape value)  $default,){
final _that = this;
switch (_that) {
case _CarShape():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarShape value)?  $default,){
final _that = this;
switch (_that) {
case _CarShape() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double frontAxle,  double rearAxle,  double trackWidth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarShape() when $default != null:
return $default(_that.frontAxle,_that.rearAxle,_that.trackWidth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double frontAxle,  double rearAxle,  double trackWidth)  $default,) {final _that = this;
switch (_that) {
case _CarShape():
return $default(_that.frontAxle,_that.rearAxle,_that.trackWidth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double frontAxle,  double rearAxle,  double trackWidth)?  $default,) {final _that = this;
switch (_that) {
case _CarShape() when $default != null:
return $default(_that.frontAxle,_that.rearAxle,_that.trackWidth);case _:
  return null;

}
}

}

/// @nodoc


class _CarShape implements CarShape {
  const _CarShape({this.frontAxle = 1.4, this.rearAxle = 1.35, this.trackWidth = 1.7});
  

@override@JsonKey() final  double frontAxle;
@override@JsonKey() final  double rearAxle;
@override@JsonKey() final  double trackWidth;

/// Create a copy of CarShape
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarShapeCopyWith<_CarShape> get copyWith => __$CarShapeCopyWithImpl<_CarShape>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarShape&&(identical(other.frontAxle, frontAxle) || other.frontAxle == frontAxle)&&(identical(other.rearAxle, rearAxle) || other.rearAxle == rearAxle)&&(identical(other.trackWidth, trackWidth) || other.trackWidth == trackWidth));
}


@override
int get hashCode => Object.hash(runtimeType,frontAxle,rearAxle,trackWidth);

@override
String toString() {
  return 'CarShape(frontAxle: $frontAxle, rearAxle: $rearAxle, trackWidth: $trackWidth)';
}


}

/// @nodoc
abstract mixin class _$CarShapeCopyWith<$Res> implements $CarShapeCopyWith<$Res> {
  factory _$CarShapeCopyWith(_CarShape value, $Res Function(_CarShape) _then) = __$CarShapeCopyWithImpl;
@override @useResult
$Res call({
 double frontAxle, double rearAxle, double trackWidth
});




}
/// @nodoc
class __$CarShapeCopyWithImpl<$Res>
    implements _$CarShapeCopyWith<$Res> {
  __$CarShapeCopyWithImpl(this._self, this._then);

  final _CarShape _self;
  final $Res Function(_CarShape) _then;

/// Create a copy of CarShape
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? frontAxle = null,Object? rearAxle = null,Object? trackWidth = null,}) {
  return _then(_CarShape(
frontAxle: null == frontAxle ? _self.frontAxle : frontAxle // ignore: cast_nullable_to_non_nullable
as double,rearAxle: null == rearAxle ? _self.rearAxle : rearAxle // ignore: cast_nullable_to_non_nullable
as double,trackWidth: null == trackWidth ? _self.trackWidth : trackWidth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$CarPose {

 double get x; double get z;/// Direction of the nose.
 double get heading;/// Direction of travel.
 double get travel;/// Slide of the rear axle, rad, see [rearSlide].
 double get slide;/// False: the nose was not recorded, [heading] equals [travel].
 bool get headingMeasured; CarShape get shape;
/// Create a copy of CarPose
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarPoseCopyWith<CarPose> get copyWith => _$CarPoseCopyWithImpl<CarPose>(this as CarPose, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarPose&&(identical(other.x, x) || other.x == x)&&(identical(other.z, z) || other.z == z)&&(identical(other.heading, heading) || other.heading == heading)&&(identical(other.travel, travel) || other.travel == travel)&&(identical(other.slide, slide) || other.slide == slide)&&(identical(other.headingMeasured, headingMeasured) || other.headingMeasured == headingMeasured)&&(identical(other.shape, shape) || other.shape == shape));
}


@override
int get hashCode => Object.hash(runtimeType,x,z,heading,travel,slide,headingMeasured,shape);

@override
String toString() {
  return 'CarPose(x: $x, z: $z, heading: $heading, travel: $travel, slide: $slide, headingMeasured: $headingMeasured, shape: $shape)';
}


}

/// @nodoc
abstract mixin class $CarPoseCopyWith<$Res>  {
  factory $CarPoseCopyWith(CarPose value, $Res Function(CarPose) _then) = _$CarPoseCopyWithImpl;
@useResult
$Res call({
 double x, double z, double heading, double travel, double slide, bool headingMeasured, CarShape shape
});


$CarShapeCopyWith<$Res> get shape;

}
/// @nodoc
class _$CarPoseCopyWithImpl<$Res>
    implements $CarPoseCopyWith<$Res> {
  _$CarPoseCopyWithImpl(this._self, this._then);

  final CarPose _self;
  final $Res Function(CarPose) _then;

/// Create a copy of CarPose
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? x = null,Object? z = null,Object? heading = null,Object? travel = null,Object? slide = null,Object? headingMeasured = null,Object? shape = null,}) {
  return _then(_self.copyWith(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,z: null == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as double,heading: null == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double,travel: null == travel ? _self.travel : travel // ignore: cast_nullable_to_non_nullable
as double,slide: null == slide ? _self.slide : slide // ignore: cast_nullable_to_non_nullable
as double,headingMeasured: null == headingMeasured ? _self.headingMeasured : headingMeasured // ignore: cast_nullable_to_non_nullable
as bool,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as CarShape,
  ));
}
/// Create a copy of CarPose
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarShapeCopyWith<$Res> get shape {
  
  return $CarShapeCopyWith<$Res>(_self.shape, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}


/// Adds pattern-matching-related methods to [CarPose].
extension CarPosePatterns on CarPose {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarPose value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarPose() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarPose value)  $default,){
final _that = this;
switch (_that) {
case _CarPose():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarPose value)?  $default,){
final _that = this;
switch (_that) {
case _CarPose() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double x,  double z,  double heading,  double travel,  double slide,  bool headingMeasured,  CarShape shape)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarPose() when $default != null:
return $default(_that.x,_that.z,_that.heading,_that.travel,_that.slide,_that.headingMeasured,_that.shape);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double x,  double z,  double heading,  double travel,  double slide,  bool headingMeasured,  CarShape shape)  $default,) {final _that = this;
switch (_that) {
case _CarPose():
return $default(_that.x,_that.z,_that.heading,_that.travel,_that.slide,_that.headingMeasured,_that.shape);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double x,  double z,  double heading,  double travel,  double slide,  bool headingMeasured,  CarShape shape)?  $default,) {final _that = this;
switch (_that) {
case _CarPose() when $default != null:
return $default(_that.x,_that.z,_that.heading,_that.travel,_that.slide,_that.headingMeasured,_that.shape);case _:
  return null;

}
}

}

/// @nodoc


class _CarPose implements CarPose {
  const _CarPose({required this.x, required this.z, required this.heading, required this.travel, this.slide = 0, this.headingMeasured = true, this.shape = const CarShape()});
  

@override final  double x;
@override final  double z;
/// Direction of the nose.
@override final  double heading;
/// Direction of travel.
@override final  double travel;
/// Slide of the rear axle, rad, see [rearSlide].
@override@JsonKey() final  double slide;
/// False: the nose was not recorded, [heading] equals [travel].
@override@JsonKey() final  bool headingMeasured;
@override@JsonKey() final  CarShape shape;

/// Create a copy of CarPose
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarPoseCopyWith<_CarPose> get copyWith => __$CarPoseCopyWithImpl<_CarPose>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarPose&&(identical(other.x, x) || other.x == x)&&(identical(other.z, z) || other.z == z)&&(identical(other.heading, heading) || other.heading == heading)&&(identical(other.travel, travel) || other.travel == travel)&&(identical(other.slide, slide) || other.slide == slide)&&(identical(other.headingMeasured, headingMeasured) || other.headingMeasured == headingMeasured)&&(identical(other.shape, shape) || other.shape == shape));
}


@override
int get hashCode => Object.hash(runtimeType,x,z,heading,travel,slide,headingMeasured,shape);

@override
String toString() {
  return 'CarPose(x: $x, z: $z, heading: $heading, travel: $travel, slide: $slide, headingMeasured: $headingMeasured, shape: $shape)';
}


}

/// @nodoc
abstract mixin class _$CarPoseCopyWith<$Res> implements $CarPoseCopyWith<$Res> {
  factory _$CarPoseCopyWith(_CarPose value, $Res Function(_CarPose) _then) = __$CarPoseCopyWithImpl;
@override @useResult
$Res call({
 double x, double z, double heading, double travel, double slide, bool headingMeasured, CarShape shape
});


@override $CarShapeCopyWith<$Res> get shape;

}
/// @nodoc
class __$CarPoseCopyWithImpl<$Res>
    implements _$CarPoseCopyWith<$Res> {
  __$CarPoseCopyWithImpl(this._self, this._then);

  final _CarPose _self;
  final $Res Function(_CarPose) _then;

/// Create a copy of CarPose
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? x = null,Object? z = null,Object? heading = null,Object? travel = null,Object? slide = null,Object? headingMeasured = null,Object? shape = null,}) {
  return _then(_CarPose(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,z: null == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as double,heading: null == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double,travel: null == travel ? _self.travel : travel // ignore: cast_nullable_to_non_nullable
as double,slide: null == slide ? _self.slide : slide // ignore: cast_nullable_to_non_nullable
as double,headingMeasured: null == headingMeasured ? _self.headingMeasured : headingMeasured // ignore: cast_nullable_to_non_nullable
as bool,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as CarShape,
  ));
}

/// Create a copy of CarPose
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarShapeCopyWith<$Res> get shape {
  
  return $CarShapeCopyWith<$Res>(_self.shape, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}

/// @nodoc
mixin _$CarTrace {

/// Lap time at each point, ms.
 Float32List get time; Float32List get x; Float32List get z; Float32List get heading; bool get headingMeasured; CarShape get shape;
/// Create a copy of CarTrace
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarTraceCopyWith<CarTrace> get copyWith => _$CarTraceCopyWithImpl<CarTrace>(this as CarTrace, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarTrace&&const DeepCollectionEquality().equals(other.time, time)&&const DeepCollectionEquality().equals(other.x, x)&&const DeepCollectionEquality().equals(other.z, z)&&const DeepCollectionEquality().equals(other.heading, heading)&&(identical(other.headingMeasured, headingMeasured) || other.headingMeasured == headingMeasured)&&(identical(other.shape, shape) || other.shape == shape));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(time),const DeepCollectionEquality().hash(x),const DeepCollectionEquality().hash(z),const DeepCollectionEquality().hash(heading),headingMeasured,shape);

@override
String toString() {
  return 'CarTrace(time: $time, x: $x, z: $z, heading: $heading, headingMeasured: $headingMeasured, shape: $shape)';
}


}

/// @nodoc
abstract mixin class $CarTraceCopyWith<$Res>  {
  factory $CarTraceCopyWith(CarTrace value, $Res Function(CarTrace) _then) = _$CarTraceCopyWithImpl;
@useResult
$Res call({
 Float32List time, Float32List x, Float32List z, Float32List heading, bool headingMeasured, CarShape shape
});


$CarShapeCopyWith<$Res> get shape;

}
/// @nodoc
class _$CarTraceCopyWithImpl<$Res>
    implements $CarTraceCopyWith<$Res> {
  _$CarTraceCopyWithImpl(this._self, this._then);

  final CarTrace _self;
  final $Res Function(CarTrace) _then;

/// Create a copy of CarTrace
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? x = null,Object? z = null,Object? heading = null,Object? headingMeasured = null,Object? shape = null,}) {
  return _then(_self.copyWith(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Float32List,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as Float32List,z: null == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as Float32List,heading: null == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as Float32List,headingMeasured: null == headingMeasured ? _self.headingMeasured : headingMeasured // ignore: cast_nullable_to_non_nullable
as bool,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as CarShape,
  ));
}
/// Create a copy of CarTrace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarShapeCopyWith<$Res> get shape {
  
  return $CarShapeCopyWith<$Res>(_self.shape, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}


/// Adds pattern-matching-related methods to [CarTrace].
extension CarTracePatterns on CarTrace {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarTrace value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarTrace() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarTrace value)  $default,){
final _that = this;
switch (_that) {
case _CarTrace():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarTrace value)?  $default,){
final _that = this;
switch (_that) {
case _CarTrace() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Float32List time,  Float32List x,  Float32List z,  Float32List heading,  bool headingMeasured,  CarShape shape)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarTrace() when $default != null:
return $default(_that.time,_that.x,_that.z,_that.heading,_that.headingMeasured,_that.shape);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Float32List time,  Float32List x,  Float32List z,  Float32List heading,  bool headingMeasured,  CarShape shape)  $default,) {final _that = this;
switch (_that) {
case _CarTrace():
return $default(_that.time,_that.x,_that.z,_that.heading,_that.headingMeasured,_that.shape);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Float32List time,  Float32List x,  Float32List z,  Float32List heading,  bool headingMeasured,  CarShape shape)?  $default,) {final _that = this;
switch (_that) {
case _CarTrace() when $default != null:
return $default(_that.time,_that.x,_that.z,_that.heading,_that.headingMeasured,_that.shape);case _:
  return null;

}
}

}

/// @nodoc


class _CarTrace extends CarTrace {
  const _CarTrace({required this.time, required this.x, required this.z, required this.heading, required this.headingMeasured, this.shape = const CarShape()}): super._();
  

/// Lap time at each point, ms.
@override final  Float32List time;
@override final  Float32List x;
@override final  Float32List z;
@override final  Float32List heading;
@override final  bool headingMeasured;
@override@JsonKey() final  CarShape shape;

/// Create a copy of CarTrace
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarTraceCopyWith<_CarTrace> get copyWith => __$CarTraceCopyWithImpl<_CarTrace>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarTrace&&const DeepCollectionEquality().equals(other.time, time)&&const DeepCollectionEquality().equals(other.x, x)&&const DeepCollectionEquality().equals(other.z, z)&&const DeepCollectionEquality().equals(other.heading, heading)&&(identical(other.headingMeasured, headingMeasured) || other.headingMeasured == headingMeasured)&&(identical(other.shape, shape) || other.shape == shape));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(time),const DeepCollectionEquality().hash(x),const DeepCollectionEquality().hash(z),const DeepCollectionEquality().hash(heading),headingMeasured,shape);

@override
String toString() {
  return 'CarTrace(time: $time, x: $x, z: $z, heading: $heading, headingMeasured: $headingMeasured, shape: $shape)';
}


}

/// @nodoc
abstract mixin class _$CarTraceCopyWith<$Res> implements $CarTraceCopyWith<$Res> {
  factory _$CarTraceCopyWith(_CarTrace value, $Res Function(_CarTrace) _then) = __$CarTraceCopyWithImpl;
@override @useResult
$Res call({
 Float32List time, Float32List x, Float32List z, Float32List heading, bool headingMeasured, CarShape shape
});


@override $CarShapeCopyWith<$Res> get shape;

}
/// @nodoc
class __$CarTraceCopyWithImpl<$Res>
    implements _$CarTraceCopyWith<$Res> {
  __$CarTraceCopyWithImpl(this._self, this._then);

  final _CarTrace _self;
  final $Res Function(_CarTrace) _then;

/// Create a copy of CarTrace
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? x = null,Object? z = null,Object? heading = null,Object? headingMeasured = null,Object? shape = null,}) {
  return _then(_CarTrace(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as Float32List,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as Float32List,z: null == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as Float32List,heading: null == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as Float32List,headingMeasured: null == headingMeasured ? _self.headingMeasured : headingMeasured // ignore: cast_nullable_to_non_nullable
as bool,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as CarShape,
  ));
}

/// Create a copy of CarTrace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarShapeCopyWith<$Res> get shape {
  
  return $CarShapeCopyWith<$Res>(_self.shape, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}

/// @nodoc
mixin _$TrackEdges {

 Float32List get leftX; Float32List get leftZ; Float32List get rightX; Float32List get rightZ;
/// Create a copy of TrackEdges
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackEdgesCopyWith<TrackEdges> get copyWith => _$TrackEdgesCopyWithImpl<TrackEdges>(this as TrackEdges, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackEdges&&const DeepCollectionEquality().equals(other.leftX, leftX)&&const DeepCollectionEquality().equals(other.leftZ, leftZ)&&const DeepCollectionEquality().equals(other.rightX, rightX)&&const DeepCollectionEquality().equals(other.rightZ, rightZ));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(leftX),const DeepCollectionEquality().hash(leftZ),const DeepCollectionEquality().hash(rightX),const DeepCollectionEquality().hash(rightZ));

@override
String toString() {
  return 'TrackEdges(leftX: $leftX, leftZ: $leftZ, rightX: $rightX, rightZ: $rightZ)';
}


}

/// @nodoc
abstract mixin class $TrackEdgesCopyWith<$Res>  {
  factory $TrackEdgesCopyWith(TrackEdges value, $Res Function(TrackEdges) _then) = _$TrackEdgesCopyWithImpl;
@useResult
$Res call({
 Float32List leftX, Float32List leftZ, Float32List rightX, Float32List rightZ
});




}
/// @nodoc
class _$TrackEdgesCopyWithImpl<$Res>
    implements $TrackEdgesCopyWith<$Res> {
  _$TrackEdgesCopyWithImpl(this._self, this._then);

  final TrackEdges _self;
  final $Res Function(TrackEdges) _then;

/// Create a copy of TrackEdges
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leftX = null,Object? leftZ = null,Object? rightX = null,Object? rightZ = null,}) {
  return _then(_self.copyWith(
leftX: null == leftX ? _self.leftX : leftX // ignore: cast_nullable_to_non_nullable
as Float32List,leftZ: null == leftZ ? _self.leftZ : leftZ // ignore: cast_nullable_to_non_nullable
as Float32List,rightX: null == rightX ? _self.rightX : rightX // ignore: cast_nullable_to_non_nullable
as Float32List,rightZ: null == rightZ ? _self.rightZ : rightZ // ignore: cast_nullable_to_non_nullable
as Float32List,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackEdges].
extension TrackEdgesPatterns on TrackEdges {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackEdges value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackEdges() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackEdges value)  $default,){
final _that = this;
switch (_that) {
case _TrackEdges():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackEdges value)?  $default,){
final _that = this;
switch (_that) {
case _TrackEdges() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Float32List leftX,  Float32List leftZ,  Float32List rightX,  Float32List rightZ)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackEdges() when $default != null:
return $default(_that.leftX,_that.leftZ,_that.rightX,_that.rightZ);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Float32List leftX,  Float32List leftZ,  Float32List rightX,  Float32List rightZ)  $default,) {final _that = this;
switch (_that) {
case _TrackEdges():
return $default(_that.leftX,_that.leftZ,_that.rightX,_that.rightZ);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Float32List leftX,  Float32List leftZ,  Float32List rightX,  Float32List rightZ)?  $default,) {final _that = this;
switch (_that) {
case _TrackEdges() when $default != null:
return $default(_that.leftX,_that.leftZ,_that.rightX,_that.rightZ);case _:
  return null;

}
}

}

/// @nodoc


class _TrackEdges implements TrackEdges {
  const _TrackEdges({required this.leftX, required this.leftZ, required this.rightX, required this.rightZ});
  

@override final  Float32List leftX;
@override final  Float32List leftZ;
@override final  Float32List rightX;
@override final  Float32List rightZ;

/// Create a copy of TrackEdges
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackEdgesCopyWith<_TrackEdges> get copyWith => __$TrackEdgesCopyWithImpl<_TrackEdges>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackEdges&&const DeepCollectionEquality().equals(other.leftX, leftX)&&const DeepCollectionEquality().equals(other.leftZ, leftZ)&&const DeepCollectionEquality().equals(other.rightX, rightX)&&const DeepCollectionEquality().equals(other.rightZ, rightZ));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(leftX),const DeepCollectionEquality().hash(leftZ),const DeepCollectionEquality().hash(rightX),const DeepCollectionEquality().hash(rightZ));

@override
String toString() {
  return 'TrackEdges(leftX: $leftX, leftZ: $leftZ, rightX: $rightX, rightZ: $rightZ)';
}


}

/// @nodoc
abstract mixin class _$TrackEdgesCopyWith<$Res> implements $TrackEdgesCopyWith<$Res> {
  factory _$TrackEdgesCopyWith(_TrackEdges value, $Res Function(_TrackEdges) _then) = __$TrackEdgesCopyWithImpl;
@override @useResult
$Res call({
 Float32List leftX, Float32List leftZ, Float32List rightX, Float32List rightZ
});




}
/// @nodoc
class __$TrackEdgesCopyWithImpl<$Res>
    implements _$TrackEdgesCopyWith<$Res> {
  __$TrackEdgesCopyWithImpl(this._self, this._then);

  final _TrackEdges _self;
  final $Res Function(_TrackEdges) _then;

/// Create a copy of TrackEdges
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leftX = null,Object? leftZ = null,Object? rightX = null,Object? rightZ = null,}) {
  return _then(_TrackEdges(
leftX: null == leftX ? _self.leftX : leftX // ignore: cast_nullable_to_non_nullable
as Float32List,leftZ: null == leftZ ? _self.leftZ : leftZ // ignore: cast_nullable_to_non_nullable
as Float32List,rightX: null == rightX ? _self.rightX : rightX // ignore: cast_nullable_to_non_nullable
as Float32List,rightZ: null == rightZ ? _self.rightZ : rightZ // ignore: cast_nullable_to_non_nullable
as Float32List,
  ));
}


}

/// @nodoc
mixin _$LiveTrack {

 TrackEdges? get edges; CarTrace? get best;
/// Create a copy of LiveTrack
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveTrackCopyWith<LiveTrack> get copyWith => _$LiveTrackCopyWithImpl<LiveTrack>(this as LiveTrack, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveTrack&&(identical(other.edges, edges) || other.edges == edges)&&(identical(other.best, best) || other.best == best));
}


@override
int get hashCode => Object.hash(runtimeType,edges,best);

@override
String toString() {
  return 'LiveTrack(edges: $edges, best: $best)';
}


}

/// @nodoc
abstract mixin class $LiveTrackCopyWith<$Res>  {
  factory $LiveTrackCopyWith(LiveTrack value, $Res Function(LiveTrack) _then) = _$LiveTrackCopyWithImpl;
@useResult
$Res call({
 TrackEdges? edges, CarTrace? best
});


$TrackEdgesCopyWith<$Res>? get edges;$CarTraceCopyWith<$Res>? get best;

}
/// @nodoc
class _$LiveTrackCopyWithImpl<$Res>
    implements $LiveTrackCopyWith<$Res> {
  _$LiveTrackCopyWithImpl(this._self, this._then);

  final LiveTrack _self;
  final $Res Function(LiveTrack) _then;

/// Create a copy of LiveTrack
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? edges = freezed,Object? best = freezed,}) {
  return _then(_self.copyWith(
edges: freezed == edges ? _self.edges : edges // ignore: cast_nullable_to_non_nullable
as TrackEdges?,best: freezed == best ? _self.best : best // ignore: cast_nullable_to_non_nullable
as CarTrace?,
  ));
}
/// Create a copy of LiveTrack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackEdgesCopyWith<$Res>? get edges {
    if (_self.edges == null) {
    return null;
  }

  return $TrackEdgesCopyWith<$Res>(_self.edges!, (value) {
    return _then(_self.copyWith(edges: value));
  });
}/// Create a copy of LiveTrack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarTraceCopyWith<$Res>? get best {
    if (_self.best == null) {
    return null;
  }

  return $CarTraceCopyWith<$Res>(_self.best!, (value) {
    return _then(_self.copyWith(best: value));
  });
}
}


/// Adds pattern-matching-related methods to [LiveTrack].
extension LiveTrackPatterns on LiveTrack {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveTrack value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveTrack() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveTrack value)  $default,){
final _that = this;
switch (_that) {
case _LiveTrack():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveTrack value)?  $default,){
final _that = this;
switch (_that) {
case _LiveTrack() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TrackEdges? edges,  CarTrace? best)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveTrack() when $default != null:
return $default(_that.edges,_that.best);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TrackEdges? edges,  CarTrace? best)  $default,) {final _that = this;
switch (_that) {
case _LiveTrack():
return $default(_that.edges,_that.best);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TrackEdges? edges,  CarTrace? best)?  $default,) {final _that = this;
switch (_that) {
case _LiveTrack() when $default != null:
return $default(_that.edges,_that.best);case _:
  return null;

}
}

}

/// @nodoc


class _LiveTrack implements LiveTrack {
  const _LiveTrack({this.edges, this.best});
  

@override final  TrackEdges? edges;
@override final  CarTrace? best;

/// Create a copy of LiveTrack
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveTrackCopyWith<_LiveTrack> get copyWith => __$LiveTrackCopyWithImpl<_LiveTrack>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveTrack&&(identical(other.edges, edges) || other.edges == edges)&&(identical(other.best, best) || other.best == best));
}


@override
int get hashCode => Object.hash(runtimeType,edges,best);

@override
String toString() {
  return 'LiveTrack(edges: $edges, best: $best)';
}


}

/// @nodoc
abstract mixin class _$LiveTrackCopyWith<$Res> implements $LiveTrackCopyWith<$Res> {
  factory _$LiveTrackCopyWith(_LiveTrack value, $Res Function(_LiveTrack) _then) = __$LiveTrackCopyWithImpl;
@override @useResult
$Res call({
 TrackEdges? edges, CarTrace? best
});


@override $TrackEdgesCopyWith<$Res>? get edges;@override $CarTraceCopyWith<$Res>? get best;

}
/// @nodoc
class __$LiveTrackCopyWithImpl<$Res>
    implements _$LiveTrackCopyWith<$Res> {
  __$LiveTrackCopyWithImpl(this._self, this._then);

  final _LiveTrack _self;
  final $Res Function(_LiveTrack) _then;

/// Create a copy of LiveTrack
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? edges = freezed,Object? best = freezed,}) {
  return _then(_LiveTrack(
edges: freezed == edges ? _self.edges : edges // ignore: cast_nullable_to_non_nullable
as TrackEdges?,best: freezed == best ? _self.best : best // ignore: cast_nullable_to_non_nullable
as CarTrace?,
  ));
}

/// Create a copy of LiveTrack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackEdgesCopyWith<$Res>? get edges {
    if (_self.edges == null) {
    return null;
  }

  return $TrackEdgesCopyWith<$Res>(_self.edges!, (value) {
    return _then(_self.copyWith(edges: value));
  });
}/// Create a copy of LiveTrack
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarTraceCopyWith<$Res>? get best {
    if (_self.best == null) {
    return null;
  }

  return $CarTraceCopyWith<$Res>(_self.best!, (value) {
    return _then(_self.copyWith(best: value));
  });
}
}

// dart format on
