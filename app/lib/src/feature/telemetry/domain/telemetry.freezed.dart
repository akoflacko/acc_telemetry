// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'telemetry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Wheels {

 double get frontLeft; double get frontRight; double get rearLeft; double get rearRight;
/// Create a copy of Wheels
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WheelsCopyWith<Wheels> get copyWith => _$WheelsCopyWithImpl<Wheels>(this as Wheels, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Wheels&&(identical(other.frontLeft, frontLeft) || other.frontLeft == frontLeft)&&(identical(other.frontRight, frontRight) || other.frontRight == frontRight)&&(identical(other.rearLeft, rearLeft) || other.rearLeft == rearLeft)&&(identical(other.rearRight, rearRight) || other.rearRight == rearRight));
}


@override
int get hashCode => Object.hash(runtimeType,frontLeft,frontRight,rearLeft,rearRight);

@override
String toString() {
  return 'Wheels(frontLeft: $frontLeft, frontRight: $frontRight, rearLeft: $rearLeft, rearRight: $rearRight)';
}


}

/// @nodoc
abstract mixin class $WheelsCopyWith<$Res>  {
  factory $WheelsCopyWith(Wheels value, $Res Function(Wheels) _then) = _$WheelsCopyWithImpl;
@useResult
$Res call({
 double frontLeft, double frontRight, double rearLeft, double rearRight
});




}
/// @nodoc
class _$WheelsCopyWithImpl<$Res>
    implements $WheelsCopyWith<$Res> {
  _$WheelsCopyWithImpl(this._self, this._then);

  final Wheels _self;
  final $Res Function(Wheels) _then;

/// Create a copy of Wheels
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? frontLeft = null,Object? frontRight = null,Object? rearLeft = null,Object? rearRight = null,}) {
  return _then(_self.copyWith(
frontLeft: null == frontLeft ? _self.frontLeft : frontLeft // ignore: cast_nullable_to_non_nullable
as double,frontRight: null == frontRight ? _self.frontRight : frontRight // ignore: cast_nullable_to_non_nullable
as double,rearLeft: null == rearLeft ? _self.rearLeft : rearLeft // ignore: cast_nullable_to_non_nullable
as double,rearRight: null == rearRight ? _self.rearRight : rearRight // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Wheels].
extension WheelsPatterns on Wheels {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Wheels value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Wheels() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Wheels value)  $default,){
final _that = this;
switch (_that) {
case _Wheels():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Wheels value)?  $default,){
final _that = this;
switch (_that) {
case _Wheels() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double frontLeft,  double frontRight,  double rearLeft,  double rearRight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Wheels() when $default != null:
return $default(_that.frontLeft,_that.frontRight,_that.rearLeft,_that.rearRight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double frontLeft,  double frontRight,  double rearLeft,  double rearRight)  $default,) {final _that = this;
switch (_that) {
case _Wheels():
return $default(_that.frontLeft,_that.frontRight,_that.rearLeft,_that.rearRight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double frontLeft,  double frontRight,  double rearLeft,  double rearRight)?  $default,) {final _that = this;
switch (_that) {
case _Wheels() when $default != null:
return $default(_that.frontLeft,_that.frontRight,_that.rearLeft,_that.rearRight);case _:
  return null;

}
}

}

/// @nodoc


class _Wheels extends Wheels {
  const _Wheels({this.frontLeft = 0, this.frontRight = 0, this.rearLeft = 0, this.rearRight = 0}): super._();
  

@override@JsonKey() final  double frontLeft;
@override@JsonKey() final  double frontRight;
@override@JsonKey() final  double rearLeft;
@override@JsonKey() final  double rearRight;

/// Create a copy of Wheels
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WheelsCopyWith<_Wheels> get copyWith => __$WheelsCopyWithImpl<_Wheels>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Wheels&&(identical(other.frontLeft, frontLeft) || other.frontLeft == frontLeft)&&(identical(other.frontRight, frontRight) || other.frontRight == frontRight)&&(identical(other.rearLeft, rearLeft) || other.rearLeft == rearLeft)&&(identical(other.rearRight, rearRight) || other.rearRight == rearRight));
}


@override
int get hashCode => Object.hash(runtimeType,frontLeft,frontRight,rearLeft,rearRight);

@override
String toString() {
  return 'Wheels(frontLeft: $frontLeft, frontRight: $frontRight, rearLeft: $rearLeft, rearRight: $rearRight)';
}


}

/// @nodoc
abstract mixin class _$WheelsCopyWith<$Res> implements $WheelsCopyWith<$Res> {
  factory _$WheelsCopyWith(_Wheels value, $Res Function(_Wheels) _then) = __$WheelsCopyWithImpl;
@override @useResult
$Res call({
 double frontLeft, double frontRight, double rearLeft, double rearRight
});




}
/// @nodoc
class __$WheelsCopyWithImpl<$Res>
    implements _$WheelsCopyWith<$Res> {
  __$WheelsCopyWithImpl(this._self, this._then);

  final _Wheels _self;
  final $Res Function(_Wheels) _then;

/// Create a copy of Wheels
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? frontLeft = null,Object? frontRight = null,Object? rearLeft = null,Object? rearRight = null,}) {
  return _then(_Wheels(
frontLeft: null == frontLeft ? _self.frontLeft : frontLeft // ignore: cast_nullable_to_non_nullable
as double,frontRight: null == frontRight ? _self.frontRight : frontRight // ignore: cast_nullable_to_non_nullable
as double,rearLeft: null == rearLeft ? _self.rearLeft : rearLeft // ignore: cast_nullable_to_non_nullable
as double,rearRight: null == rearRight ? _self.rearRight : rearRight // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$Gear {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Gear);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Gear()';
}


}

/// @nodoc
class $GearCopyWith<$Res>  {
$GearCopyWith(Gear _, $Res Function(Gear) __);
}


/// Adds pattern-matching-related methods to [Gear].
extension GearPatterns on Gear {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GearReverse value)?  reverse,TResult Function( GearNeutral value)?  neutral,TResult Function( GearForward value)?  forward,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GearReverse() when reverse != null:
return reverse(_that);case GearNeutral() when neutral != null:
return neutral(_that);case GearForward() when forward != null:
return forward(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GearReverse value)  reverse,required TResult Function( GearNeutral value)  neutral,required TResult Function( GearForward value)  forward,}){
final _that = this;
switch (_that) {
case GearReverse():
return reverse(_that);case GearNeutral():
return neutral(_that);case GearForward():
return forward(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GearReverse value)?  reverse,TResult? Function( GearNeutral value)?  neutral,TResult? Function( GearForward value)?  forward,}){
final _that = this;
switch (_that) {
case GearReverse() when reverse != null:
return reverse(_that);case GearNeutral() when neutral != null:
return neutral(_that);case GearForward() when forward != null:
return forward(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  reverse,TResult Function()?  neutral,TResult Function( int number)?  forward,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GearReverse() when reverse != null:
return reverse();case GearNeutral() when neutral != null:
return neutral();case GearForward() when forward != null:
return forward(_that.number);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  reverse,required TResult Function()  neutral,required TResult Function( int number)  forward,}) {final _that = this;
switch (_that) {
case GearReverse():
return reverse();case GearNeutral():
return neutral();case GearForward():
return forward(_that.number);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  reverse,TResult? Function()?  neutral,TResult? Function( int number)?  forward,}) {final _that = this;
switch (_that) {
case GearReverse() when reverse != null:
return reverse();case GearNeutral() when neutral != null:
return neutral();case GearForward() when forward != null:
return forward(_that.number);case _:
  return null;

}
}

}

/// @nodoc


class GearReverse extends Gear {
  const GearReverse(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearReverse);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Gear.reverse()';
}


}




/// @nodoc


class GearNeutral extends Gear {
  const GearNeutral(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearNeutral);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Gear.neutral()';
}


}




/// @nodoc


class GearForward extends Gear {
  const GearForward(this.number): super._();
  

 final  int number;

/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearForwardCopyWith<GearForward> get copyWith => _$GearForwardCopyWithImpl<GearForward>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearForward&&(identical(other.number, number) || other.number == number));
}


@override
int get hashCode => Object.hash(runtimeType,number);

@override
String toString() {
  return 'Gear.forward(number: $number)';
}


}

/// @nodoc
abstract mixin class $GearForwardCopyWith<$Res> implements $GearCopyWith<$Res> {
  factory $GearForwardCopyWith(GearForward value, $Res Function(GearForward) _then) = _$GearForwardCopyWithImpl;
@useResult
$Res call({
 int number
});




}
/// @nodoc
class _$GearForwardCopyWithImpl<$Res>
    implements $GearForwardCopyWith<$Res> {
  _$GearForwardCopyWithImpl(this._self, this._then);

  final GearForward _self;
  final $Res Function(GearForward) _then;

/// Create a copy of Gear
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? number = null,}) {
  return _then(GearForward(
null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PhysicsSample {

/// km/h
 double get speedKmh;/// rpm
 int get rpm; Gear get gear;/// 0..1
 double get gas;/// 0..1
 double get brake;/// litres
 double get fuel;/// psi
 Wheels get tyrePressure;/// °C
 Wheels get tyreCoreTemp;/// °C
 Wheels get brakeTemp;/// traction control intervening right now
 bool get tcActive;/// ABS intervening right now
 bool get absActive;
/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhysicsSampleCopyWith<PhysicsSample> get copyWith => _$PhysicsSampleCopyWithImpl<PhysicsSample>(this as PhysicsSample, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhysicsSample&&(identical(other.speedKmh, speedKmh) || other.speedKmh == speedKmh)&&(identical(other.rpm, rpm) || other.rpm == rpm)&&(identical(other.gear, gear) || other.gear == gear)&&(identical(other.gas, gas) || other.gas == gas)&&(identical(other.brake, brake) || other.brake == brake)&&(identical(other.fuel, fuel) || other.fuel == fuel)&&(identical(other.tyrePressure, tyrePressure) || other.tyrePressure == tyrePressure)&&(identical(other.tyreCoreTemp, tyreCoreTemp) || other.tyreCoreTemp == tyreCoreTemp)&&(identical(other.brakeTemp, brakeTemp) || other.brakeTemp == brakeTemp)&&(identical(other.tcActive, tcActive) || other.tcActive == tcActive)&&(identical(other.absActive, absActive) || other.absActive == absActive));
}


@override
int get hashCode => Object.hash(runtimeType,speedKmh,rpm,gear,gas,brake,fuel,tyrePressure,tyreCoreTemp,brakeTemp,tcActive,absActive);

@override
String toString() {
  return 'PhysicsSample(speedKmh: $speedKmh, rpm: $rpm, gear: $gear, gas: $gas, brake: $brake, fuel: $fuel, tyrePressure: $tyrePressure, tyreCoreTemp: $tyreCoreTemp, brakeTemp: $brakeTemp, tcActive: $tcActive, absActive: $absActive)';
}


}

/// @nodoc
abstract mixin class $PhysicsSampleCopyWith<$Res>  {
  factory $PhysicsSampleCopyWith(PhysicsSample value, $Res Function(PhysicsSample) _then) = _$PhysicsSampleCopyWithImpl;
@useResult
$Res call({
 double speedKmh, int rpm, Gear gear, double gas, double brake, double fuel, Wheels tyrePressure, Wheels tyreCoreTemp, Wheels brakeTemp, bool tcActive, bool absActive
});


$GearCopyWith<$Res> get gear;$WheelsCopyWith<$Res> get tyrePressure;$WheelsCopyWith<$Res> get tyreCoreTemp;$WheelsCopyWith<$Res> get brakeTemp;

}
/// @nodoc
class _$PhysicsSampleCopyWithImpl<$Res>
    implements $PhysicsSampleCopyWith<$Res> {
  _$PhysicsSampleCopyWithImpl(this._self, this._then);

  final PhysicsSample _self;
  final $Res Function(PhysicsSample) _then;

/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? speedKmh = null,Object? rpm = null,Object? gear = null,Object? gas = null,Object? brake = null,Object? fuel = null,Object? tyrePressure = null,Object? tyreCoreTemp = null,Object? brakeTemp = null,Object? tcActive = null,Object? absActive = null,}) {
  return _then(_self.copyWith(
speedKmh: null == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double,rpm: null == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as int,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as Gear,gas: null == gas ? _self.gas : gas // ignore: cast_nullable_to_non_nullable
as double,brake: null == brake ? _self.brake : brake // ignore: cast_nullable_to_non_nullable
as double,fuel: null == fuel ? _self.fuel : fuel // ignore: cast_nullable_to_non_nullable
as double,tyrePressure: null == tyrePressure ? _self.tyrePressure : tyrePressure // ignore: cast_nullable_to_non_nullable
as Wheels,tyreCoreTemp: null == tyreCoreTemp ? _self.tyreCoreTemp : tyreCoreTemp // ignore: cast_nullable_to_non_nullable
as Wheels,brakeTemp: null == brakeTemp ? _self.brakeTemp : brakeTemp // ignore: cast_nullable_to_non_nullable
as Wheels,tcActive: null == tcActive ? _self.tcActive : tcActive // ignore: cast_nullable_to_non_nullable
as bool,absActive: null == absActive ? _self.absActive : absActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearCopyWith<$Res> get gear {
  
  return $GearCopyWith<$Res>(_self.gear, (value) {
    return _then(_self.copyWith(gear: value));
  });
}/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WheelsCopyWith<$Res> get tyrePressure {
  
  return $WheelsCopyWith<$Res>(_self.tyrePressure, (value) {
    return _then(_self.copyWith(tyrePressure: value));
  });
}/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WheelsCopyWith<$Res> get tyreCoreTemp {
  
  return $WheelsCopyWith<$Res>(_self.tyreCoreTemp, (value) {
    return _then(_self.copyWith(tyreCoreTemp: value));
  });
}/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WheelsCopyWith<$Res> get brakeTemp {
  
  return $WheelsCopyWith<$Res>(_self.brakeTemp, (value) {
    return _then(_self.copyWith(brakeTemp: value));
  });
}
}


/// Adds pattern-matching-related methods to [PhysicsSample].
extension PhysicsSamplePatterns on PhysicsSample {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhysicsSample value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhysicsSample() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhysicsSample value)  $default,){
final _that = this;
switch (_that) {
case _PhysicsSample():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhysicsSample value)?  $default,){
final _that = this;
switch (_that) {
case _PhysicsSample() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double speedKmh,  int rpm,  Gear gear,  double gas,  double brake,  double fuel,  Wheels tyrePressure,  Wheels tyreCoreTemp,  Wheels brakeTemp,  bool tcActive,  bool absActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhysicsSample() when $default != null:
return $default(_that.speedKmh,_that.rpm,_that.gear,_that.gas,_that.brake,_that.fuel,_that.tyrePressure,_that.tyreCoreTemp,_that.brakeTemp,_that.tcActive,_that.absActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double speedKmh,  int rpm,  Gear gear,  double gas,  double brake,  double fuel,  Wheels tyrePressure,  Wheels tyreCoreTemp,  Wheels brakeTemp,  bool tcActive,  bool absActive)  $default,) {final _that = this;
switch (_that) {
case _PhysicsSample():
return $default(_that.speedKmh,_that.rpm,_that.gear,_that.gas,_that.brake,_that.fuel,_that.tyrePressure,_that.tyreCoreTemp,_that.brakeTemp,_that.tcActive,_that.absActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double speedKmh,  int rpm,  Gear gear,  double gas,  double brake,  double fuel,  Wheels tyrePressure,  Wheels tyreCoreTemp,  Wheels brakeTemp,  bool tcActive,  bool absActive)?  $default,) {final _that = this;
switch (_that) {
case _PhysicsSample() when $default != null:
return $default(_that.speedKmh,_that.rpm,_that.gear,_that.gas,_that.brake,_that.fuel,_that.tyrePressure,_that.tyreCoreTemp,_that.brakeTemp,_that.tcActive,_that.absActive);case _:
  return null;

}
}

}

/// @nodoc


class _PhysicsSample implements PhysicsSample {
  const _PhysicsSample({this.speedKmh = 0, this.rpm = 0, this.gear = const Gear.neutral(), this.gas = 0, this.brake = 0, this.fuel = 0, this.tyrePressure = Wheels.zero, this.tyreCoreTemp = Wheels.zero, this.brakeTemp = Wheels.zero, this.tcActive = false, this.absActive = false});
  

/// km/h
@override@JsonKey() final  double speedKmh;
/// rpm
@override@JsonKey() final  int rpm;
@override@JsonKey() final  Gear gear;
/// 0..1
@override@JsonKey() final  double gas;
/// 0..1
@override@JsonKey() final  double brake;
/// litres
@override@JsonKey() final  double fuel;
/// psi
@override@JsonKey() final  Wheels tyrePressure;
/// °C
@override@JsonKey() final  Wheels tyreCoreTemp;
/// °C
@override@JsonKey() final  Wheels brakeTemp;
/// traction control intervening right now
@override@JsonKey() final  bool tcActive;
/// ABS intervening right now
@override@JsonKey() final  bool absActive;

/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhysicsSampleCopyWith<_PhysicsSample> get copyWith => __$PhysicsSampleCopyWithImpl<_PhysicsSample>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhysicsSample&&(identical(other.speedKmh, speedKmh) || other.speedKmh == speedKmh)&&(identical(other.rpm, rpm) || other.rpm == rpm)&&(identical(other.gear, gear) || other.gear == gear)&&(identical(other.gas, gas) || other.gas == gas)&&(identical(other.brake, brake) || other.brake == brake)&&(identical(other.fuel, fuel) || other.fuel == fuel)&&(identical(other.tyrePressure, tyrePressure) || other.tyrePressure == tyrePressure)&&(identical(other.tyreCoreTemp, tyreCoreTemp) || other.tyreCoreTemp == tyreCoreTemp)&&(identical(other.brakeTemp, brakeTemp) || other.brakeTemp == brakeTemp)&&(identical(other.tcActive, tcActive) || other.tcActive == tcActive)&&(identical(other.absActive, absActive) || other.absActive == absActive));
}


@override
int get hashCode => Object.hash(runtimeType,speedKmh,rpm,gear,gas,brake,fuel,tyrePressure,tyreCoreTemp,brakeTemp,tcActive,absActive);

@override
String toString() {
  return 'PhysicsSample(speedKmh: $speedKmh, rpm: $rpm, gear: $gear, gas: $gas, brake: $brake, fuel: $fuel, tyrePressure: $tyrePressure, tyreCoreTemp: $tyreCoreTemp, brakeTemp: $brakeTemp, tcActive: $tcActive, absActive: $absActive)';
}


}

/// @nodoc
abstract mixin class _$PhysicsSampleCopyWith<$Res> implements $PhysicsSampleCopyWith<$Res> {
  factory _$PhysicsSampleCopyWith(_PhysicsSample value, $Res Function(_PhysicsSample) _then) = __$PhysicsSampleCopyWithImpl;
@override @useResult
$Res call({
 double speedKmh, int rpm, Gear gear, double gas, double brake, double fuel, Wheels tyrePressure, Wheels tyreCoreTemp, Wheels brakeTemp, bool tcActive, bool absActive
});


@override $GearCopyWith<$Res> get gear;@override $WheelsCopyWith<$Res> get tyrePressure;@override $WheelsCopyWith<$Res> get tyreCoreTemp;@override $WheelsCopyWith<$Res> get brakeTemp;

}
/// @nodoc
class __$PhysicsSampleCopyWithImpl<$Res>
    implements _$PhysicsSampleCopyWith<$Res> {
  __$PhysicsSampleCopyWithImpl(this._self, this._then);

  final _PhysicsSample _self;
  final $Res Function(_PhysicsSample) _then;

/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? speedKmh = null,Object? rpm = null,Object? gear = null,Object? gas = null,Object? brake = null,Object? fuel = null,Object? tyrePressure = null,Object? tyreCoreTemp = null,Object? brakeTemp = null,Object? tcActive = null,Object? absActive = null,}) {
  return _then(_PhysicsSample(
speedKmh: null == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double,rpm: null == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as int,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as Gear,gas: null == gas ? _self.gas : gas // ignore: cast_nullable_to_non_nullable
as double,brake: null == brake ? _self.brake : brake // ignore: cast_nullable_to_non_nullable
as double,fuel: null == fuel ? _self.fuel : fuel // ignore: cast_nullable_to_non_nullable
as double,tyrePressure: null == tyrePressure ? _self.tyrePressure : tyrePressure // ignore: cast_nullable_to_non_nullable
as Wheels,tyreCoreTemp: null == tyreCoreTemp ? _self.tyreCoreTemp : tyreCoreTemp // ignore: cast_nullable_to_non_nullable
as Wheels,brakeTemp: null == brakeTemp ? _self.brakeTemp : brakeTemp // ignore: cast_nullable_to_non_nullable
as Wheels,tcActive: null == tcActive ? _self.tcActive : tcActive // ignore: cast_nullable_to_non_nullable
as bool,absActive: null == absActive ? _self.absActive : absActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearCopyWith<$Res> get gear {
  
  return $GearCopyWith<$Res>(_self.gear, (value) {
    return _then(_self.copyWith(gear: value));
  });
}/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WheelsCopyWith<$Res> get tyrePressure {
  
  return $WheelsCopyWith<$Res>(_self.tyrePressure, (value) {
    return _then(_self.copyWith(tyrePressure: value));
  });
}/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WheelsCopyWith<$Res> get tyreCoreTemp {
  
  return $WheelsCopyWith<$Res>(_self.tyreCoreTemp, (value) {
    return _then(_self.copyWith(tyreCoreTemp: value));
  });
}/// Create a copy of PhysicsSample
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WheelsCopyWith<$Res> get brakeTemp {
  
  return $WheelsCopyWith<$Res>(_self.brakeTemp, (value) {
    return _then(_self.copyWith(brakeTemp: value));
  });
}
}

/// @nodoc
mixin _$GraphicsSample {

 AccStatus get status; SessionType get session; Duration get currentLap;/// null until a lap was completed
 Duration? get lastLap;/// null until a lap was completed
 Duration? get bestLap;/// negative = faster than the best lap
 Duration get delta; int get position; int get completedLaps;/// litres per lap; 0 = unknown yet
 double get fuelPerLap; RaceFlag get flag; int get tcLevel; int get absLevel;/// 0..1 along the lap
 double get trackPosition; int get sessionIndex;
/// Create a copy of GraphicsSample
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GraphicsSampleCopyWith<GraphicsSample> get copyWith => _$GraphicsSampleCopyWithImpl<GraphicsSample>(this as GraphicsSample, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GraphicsSample&&(identical(other.status, status) || other.status == status)&&(identical(other.session, session) || other.session == session)&&(identical(other.currentLap, currentLap) || other.currentLap == currentLap)&&(identical(other.lastLap, lastLap) || other.lastLap == lastLap)&&(identical(other.bestLap, bestLap) || other.bestLap == bestLap)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.position, position) || other.position == position)&&(identical(other.completedLaps, completedLaps) || other.completedLaps == completedLaps)&&(identical(other.fuelPerLap, fuelPerLap) || other.fuelPerLap == fuelPerLap)&&(identical(other.flag, flag) || other.flag == flag)&&(identical(other.tcLevel, tcLevel) || other.tcLevel == tcLevel)&&(identical(other.absLevel, absLevel) || other.absLevel == absLevel)&&(identical(other.trackPosition, trackPosition) || other.trackPosition == trackPosition)&&(identical(other.sessionIndex, sessionIndex) || other.sessionIndex == sessionIndex));
}


@override
int get hashCode => Object.hash(runtimeType,status,session,currentLap,lastLap,bestLap,delta,position,completedLaps,fuelPerLap,flag,tcLevel,absLevel,trackPosition,sessionIndex);

@override
String toString() {
  return 'GraphicsSample(status: $status, session: $session, currentLap: $currentLap, lastLap: $lastLap, bestLap: $bestLap, delta: $delta, position: $position, completedLaps: $completedLaps, fuelPerLap: $fuelPerLap, flag: $flag, tcLevel: $tcLevel, absLevel: $absLevel, trackPosition: $trackPosition, sessionIndex: $sessionIndex)';
}


}

/// @nodoc
abstract mixin class $GraphicsSampleCopyWith<$Res>  {
  factory $GraphicsSampleCopyWith(GraphicsSample value, $Res Function(GraphicsSample) _then) = _$GraphicsSampleCopyWithImpl;
@useResult
$Res call({
 AccStatus status, SessionType session, Duration currentLap, Duration? lastLap, Duration? bestLap, Duration delta, int position, int completedLaps, double fuelPerLap, RaceFlag flag, int tcLevel, int absLevel, double trackPosition, int sessionIndex
});




}
/// @nodoc
class _$GraphicsSampleCopyWithImpl<$Res>
    implements $GraphicsSampleCopyWith<$Res> {
  _$GraphicsSampleCopyWithImpl(this._self, this._then);

  final GraphicsSample _self;
  final $Res Function(GraphicsSample) _then;

/// Create a copy of GraphicsSample
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? session = null,Object? currentLap = null,Object? lastLap = freezed,Object? bestLap = freezed,Object? delta = null,Object? position = null,Object? completedLaps = null,Object? fuelPerLap = null,Object? flag = null,Object? tcLevel = null,Object? absLevel = null,Object? trackPosition = null,Object? sessionIndex = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccStatus,session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as SessionType,currentLap: null == currentLap ? _self.currentLap : currentLap // ignore: cast_nullable_to_non_nullable
as Duration,lastLap: freezed == lastLap ? _self.lastLap : lastLap // ignore: cast_nullable_to_non_nullable
as Duration?,bestLap: freezed == bestLap ? _self.bestLap : bestLap // ignore: cast_nullable_to_non_nullable
as Duration?,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as Duration,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,completedLaps: null == completedLaps ? _self.completedLaps : completedLaps // ignore: cast_nullable_to_non_nullable
as int,fuelPerLap: null == fuelPerLap ? _self.fuelPerLap : fuelPerLap // ignore: cast_nullable_to_non_nullable
as double,flag: null == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as RaceFlag,tcLevel: null == tcLevel ? _self.tcLevel : tcLevel // ignore: cast_nullable_to_non_nullable
as int,absLevel: null == absLevel ? _self.absLevel : absLevel // ignore: cast_nullable_to_non_nullable
as int,trackPosition: null == trackPosition ? _self.trackPosition : trackPosition // ignore: cast_nullable_to_non_nullable
as double,sessionIndex: null == sessionIndex ? _self.sessionIndex : sessionIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GraphicsSample].
extension GraphicsSamplePatterns on GraphicsSample {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GraphicsSample value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GraphicsSample() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GraphicsSample value)  $default,){
final _that = this;
switch (_that) {
case _GraphicsSample():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GraphicsSample value)?  $default,){
final _that = this;
switch (_that) {
case _GraphicsSample() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AccStatus status,  SessionType session,  Duration currentLap,  Duration? lastLap,  Duration? bestLap,  Duration delta,  int position,  int completedLaps,  double fuelPerLap,  RaceFlag flag,  int tcLevel,  int absLevel,  double trackPosition,  int sessionIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GraphicsSample() when $default != null:
return $default(_that.status,_that.session,_that.currentLap,_that.lastLap,_that.bestLap,_that.delta,_that.position,_that.completedLaps,_that.fuelPerLap,_that.flag,_that.tcLevel,_that.absLevel,_that.trackPosition,_that.sessionIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AccStatus status,  SessionType session,  Duration currentLap,  Duration? lastLap,  Duration? bestLap,  Duration delta,  int position,  int completedLaps,  double fuelPerLap,  RaceFlag flag,  int tcLevel,  int absLevel,  double trackPosition,  int sessionIndex)  $default,) {final _that = this;
switch (_that) {
case _GraphicsSample():
return $default(_that.status,_that.session,_that.currentLap,_that.lastLap,_that.bestLap,_that.delta,_that.position,_that.completedLaps,_that.fuelPerLap,_that.flag,_that.tcLevel,_that.absLevel,_that.trackPosition,_that.sessionIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AccStatus status,  SessionType session,  Duration currentLap,  Duration? lastLap,  Duration? bestLap,  Duration delta,  int position,  int completedLaps,  double fuelPerLap,  RaceFlag flag,  int tcLevel,  int absLevel,  double trackPosition,  int sessionIndex)?  $default,) {final _that = this;
switch (_that) {
case _GraphicsSample() when $default != null:
return $default(_that.status,_that.session,_that.currentLap,_that.lastLap,_that.bestLap,_that.delta,_that.position,_that.completedLaps,_that.fuelPerLap,_that.flag,_that.tcLevel,_that.absLevel,_that.trackPosition,_that.sessionIndex);case _:
  return null;

}
}

}

/// @nodoc


class _GraphicsSample implements GraphicsSample {
  const _GraphicsSample({this.status = AccStatus.unknown, this.session = SessionType.unknown, this.currentLap = Duration.zero, this.lastLap, this.bestLap, this.delta = Duration.zero, this.position = 0, this.completedLaps = 0, this.fuelPerLap = 0, this.flag = RaceFlag.none, this.tcLevel = 0, this.absLevel = 0, this.trackPosition = 0, this.sessionIndex = 0});
  

@override@JsonKey() final  AccStatus status;
@override@JsonKey() final  SessionType session;
@override@JsonKey() final  Duration currentLap;
/// null until a lap was completed
@override final  Duration? lastLap;
/// null until a lap was completed
@override final  Duration? bestLap;
/// negative = faster than the best lap
@override@JsonKey() final  Duration delta;
@override@JsonKey() final  int position;
@override@JsonKey() final  int completedLaps;
/// litres per lap; 0 = unknown yet
@override@JsonKey() final  double fuelPerLap;
@override@JsonKey() final  RaceFlag flag;
@override@JsonKey() final  int tcLevel;
@override@JsonKey() final  int absLevel;
/// 0..1 along the lap
@override@JsonKey() final  double trackPosition;
@override@JsonKey() final  int sessionIndex;

/// Create a copy of GraphicsSample
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GraphicsSampleCopyWith<_GraphicsSample> get copyWith => __$GraphicsSampleCopyWithImpl<_GraphicsSample>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GraphicsSample&&(identical(other.status, status) || other.status == status)&&(identical(other.session, session) || other.session == session)&&(identical(other.currentLap, currentLap) || other.currentLap == currentLap)&&(identical(other.lastLap, lastLap) || other.lastLap == lastLap)&&(identical(other.bestLap, bestLap) || other.bestLap == bestLap)&&(identical(other.delta, delta) || other.delta == delta)&&(identical(other.position, position) || other.position == position)&&(identical(other.completedLaps, completedLaps) || other.completedLaps == completedLaps)&&(identical(other.fuelPerLap, fuelPerLap) || other.fuelPerLap == fuelPerLap)&&(identical(other.flag, flag) || other.flag == flag)&&(identical(other.tcLevel, tcLevel) || other.tcLevel == tcLevel)&&(identical(other.absLevel, absLevel) || other.absLevel == absLevel)&&(identical(other.trackPosition, trackPosition) || other.trackPosition == trackPosition)&&(identical(other.sessionIndex, sessionIndex) || other.sessionIndex == sessionIndex));
}


@override
int get hashCode => Object.hash(runtimeType,status,session,currentLap,lastLap,bestLap,delta,position,completedLaps,fuelPerLap,flag,tcLevel,absLevel,trackPosition,sessionIndex);

@override
String toString() {
  return 'GraphicsSample(status: $status, session: $session, currentLap: $currentLap, lastLap: $lastLap, bestLap: $bestLap, delta: $delta, position: $position, completedLaps: $completedLaps, fuelPerLap: $fuelPerLap, flag: $flag, tcLevel: $tcLevel, absLevel: $absLevel, trackPosition: $trackPosition, sessionIndex: $sessionIndex)';
}


}

/// @nodoc
abstract mixin class _$GraphicsSampleCopyWith<$Res> implements $GraphicsSampleCopyWith<$Res> {
  factory _$GraphicsSampleCopyWith(_GraphicsSample value, $Res Function(_GraphicsSample) _then) = __$GraphicsSampleCopyWithImpl;
@override @useResult
$Res call({
 AccStatus status, SessionType session, Duration currentLap, Duration? lastLap, Duration? bestLap, Duration delta, int position, int completedLaps, double fuelPerLap, RaceFlag flag, int tcLevel, int absLevel, double trackPosition, int sessionIndex
});




}
/// @nodoc
class __$GraphicsSampleCopyWithImpl<$Res>
    implements _$GraphicsSampleCopyWith<$Res> {
  __$GraphicsSampleCopyWithImpl(this._self, this._then);

  final _GraphicsSample _self;
  final $Res Function(_GraphicsSample) _then;

/// Create a copy of GraphicsSample
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? session = null,Object? currentLap = null,Object? lastLap = freezed,Object? bestLap = freezed,Object? delta = null,Object? position = null,Object? completedLaps = null,Object? fuelPerLap = null,Object? flag = null,Object? tcLevel = null,Object? absLevel = null,Object? trackPosition = null,Object? sessionIndex = null,}) {
  return _then(_GraphicsSample(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccStatus,session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as SessionType,currentLap: null == currentLap ? _self.currentLap : currentLap // ignore: cast_nullable_to_non_nullable
as Duration,lastLap: freezed == lastLap ? _self.lastLap : lastLap // ignore: cast_nullable_to_non_nullable
as Duration?,bestLap: freezed == bestLap ? _self.bestLap : bestLap // ignore: cast_nullable_to_non_nullable
as Duration?,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as Duration,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,completedLaps: null == completedLaps ? _self.completedLaps : completedLaps // ignore: cast_nullable_to_non_nullable
as int,fuelPerLap: null == fuelPerLap ? _self.fuelPerLap : fuelPerLap // ignore: cast_nullable_to_non_nullable
as double,flag: null == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as RaceFlag,tcLevel: null == tcLevel ? _self.tcLevel : tcLevel // ignore: cast_nullable_to_non_nullable
as int,absLevel: null == absLevel ? _self.absLevel : absLevel // ignore: cast_nullable_to_non_nullable
as int,trackPosition: null == trackPosition ? _self.trackPosition : trackPosition // ignore: cast_nullable_to_non_nullable
as double,sessionIndex: null == sessionIndex ? _self.sessionIndex : sessionIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SessionInfo {

 String get carModel; String get track;/// rpm
 int get maxRpm;/// litres
 double get maxFuel; String get sharedMemoryVersion;
/// Create a copy of SessionInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionInfoCopyWith<SessionInfo> get copyWith => _$SessionInfoCopyWithImpl<SessionInfo>(this as SessionInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionInfo&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.track, track) || other.track == track)&&(identical(other.maxRpm, maxRpm) || other.maxRpm == maxRpm)&&(identical(other.maxFuel, maxFuel) || other.maxFuel == maxFuel)&&(identical(other.sharedMemoryVersion, sharedMemoryVersion) || other.sharedMemoryVersion == sharedMemoryVersion));
}


@override
int get hashCode => Object.hash(runtimeType,carModel,track,maxRpm,maxFuel,sharedMemoryVersion);

@override
String toString() {
  return 'SessionInfo(carModel: $carModel, track: $track, maxRpm: $maxRpm, maxFuel: $maxFuel, sharedMemoryVersion: $sharedMemoryVersion)';
}


}

/// @nodoc
abstract mixin class $SessionInfoCopyWith<$Res>  {
  factory $SessionInfoCopyWith(SessionInfo value, $Res Function(SessionInfo) _then) = _$SessionInfoCopyWithImpl;
@useResult
$Res call({
 String carModel, String track, int maxRpm, double maxFuel, String sharedMemoryVersion
});




}
/// @nodoc
class _$SessionInfoCopyWithImpl<$Res>
    implements $SessionInfoCopyWith<$Res> {
  _$SessionInfoCopyWithImpl(this._self, this._then);

  final SessionInfo _self;
  final $Res Function(SessionInfo) _then;

/// Create a copy of SessionInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? carModel = null,Object? track = null,Object? maxRpm = null,Object? maxFuel = null,Object? sharedMemoryVersion = null,}) {
  return _then(_self.copyWith(
carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,maxRpm: null == maxRpm ? _self.maxRpm : maxRpm // ignore: cast_nullable_to_non_nullable
as int,maxFuel: null == maxFuel ? _self.maxFuel : maxFuel // ignore: cast_nullable_to_non_nullable
as double,sharedMemoryVersion: null == sharedMemoryVersion ? _self.sharedMemoryVersion : sharedMemoryVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionInfo].
extension SessionInfoPatterns on SessionInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionInfo value)  $default,){
final _that = this;
switch (_that) {
case _SessionInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionInfo value)?  $default,){
final _that = this;
switch (_that) {
case _SessionInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String carModel,  String track,  int maxRpm,  double maxFuel,  String sharedMemoryVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionInfo() when $default != null:
return $default(_that.carModel,_that.track,_that.maxRpm,_that.maxFuel,_that.sharedMemoryVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String carModel,  String track,  int maxRpm,  double maxFuel,  String sharedMemoryVersion)  $default,) {final _that = this;
switch (_that) {
case _SessionInfo():
return $default(_that.carModel,_that.track,_that.maxRpm,_that.maxFuel,_that.sharedMemoryVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String carModel,  String track,  int maxRpm,  double maxFuel,  String sharedMemoryVersion)?  $default,) {final _that = this;
switch (_that) {
case _SessionInfo() when $default != null:
return $default(_that.carModel,_that.track,_that.maxRpm,_that.maxFuel,_that.sharedMemoryVersion);case _:
  return null;

}
}

}

/// @nodoc


class _SessionInfo implements SessionInfo {
  const _SessionInfo({this.carModel = '', this.track = '', this.maxRpm = 0, this.maxFuel = 0, this.sharedMemoryVersion = ''});
  

@override@JsonKey() final  String carModel;
@override@JsonKey() final  String track;
/// rpm
@override@JsonKey() final  int maxRpm;
/// litres
@override@JsonKey() final  double maxFuel;
@override@JsonKey() final  String sharedMemoryVersion;

/// Create a copy of SessionInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionInfoCopyWith<_SessionInfo> get copyWith => __$SessionInfoCopyWithImpl<_SessionInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionInfo&&(identical(other.carModel, carModel) || other.carModel == carModel)&&(identical(other.track, track) || other.track == track)&&(identical(other.maxRpm, maxRpm) || other.maxRpm == maxRpm)&&(identical(other.maxFuel, maxFuel) || other.maxFuel == maxFuel)&&(identical(other.sharedMemoryVersion, sharedMemoryVersion) || other.sharedMemoryVersion == sharedMemoryVersion));
}


@override
int get hashCode => Object.hash(runtimeType,carModel,track,maxRpm,maxFuel,sharedMemoryVersion);

@override
String toString() {
  return 'SessionInfo(carModel: $carModel, track: $track, maxRpm: $maxRpm, maxFuel: $maxFuel, sharedMemoryVersion: $sharedMemoryVersion)';
}


}

/// @nodoc
abstract mixin class _$SessionInfoCopyWith<$Res> implements $SessionInfoCopyWith<$Res> {
  factory _$SessionInfoCopyWith(_SessionInfo value, $Res Function(_SessionInfo) _then) = __$SessionInfoCopyWithImpl;
@override @useResult
$Res call({
 String carModel, String track, int maxRpm, double maxFuel, String sharedMemoryVersion
});




}
/// @nodoc
class __$SessionInfoCopyWithImpl<$Res>
    implements _$SessionInfoCopyWith<$Res> {
  __$SessionInfoCopyWithImpl(this._self, this._then);

  final _SessionInfo _self;
  final $Res Function(_SessionInfo) _then;

/// Create a copy of SessionInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? carModel = null,Object? track = null,Object? maxRpm = null,Object? maxFuel = null,Object? sharedMemoryVersion = null,}) {
  return _then(_SessionInfo(
carModel: null == carModel ? _self.carModel : carModel // ignore: cast_nullable_to_non_nullable
as String,track: null == track ? _self.track : track // ignore: cast_nullable_to_non_nullable
as String,maxRpm: null == maxRpm ? _self.maxRpm : maxRpm // ignore: cast_nullable_to_non_nullable
as int,maxFuel: null == maxFuel ? _self.maxFuel : maxFuel // ignore: cast_nullable_to_non_nullable
as double,sharedMemoryVersion: null == sharedMemoryVersion ? _self.sharedMemoryVersion : sharedMemoryVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BridgeInfo {

 BridgeState get state; AccStatus get accStatus; bool get mock; int get protocolVersion; String get bridgeVersion; String get message;
/// Create a copy of BridgeInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BridgeInfoCopyWith<BridgeInfo> get copyWith => _$BridgeInfoCopyWithImpl<BridgeInfo>(this as BridgeInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeInfo&&(identical(other.state, state) || other.state == state)&&(identical(other.accStatus, accStatus) || other.accStatus == accStatus)&&(identical(other.mock, mock) || other.mock == mock)&&(identical(other.protocolVersion, protocolVersion) || other.protocolVersion == protocolVersion)&&(identical(other.bridgeVersion, bridgeVersion) || other.bridgeVersion == bridgeVersion)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,state,accStatus,mock,protocolVersion,bridgeVersion,message);

@override
String toString() {
  return 'BridgeInfo(state: $state, accStatus: $accStatus, mock: $mock, protocolVersion: $protocolVersion, bridgeVersion: $bridgeVersion, message: $message)';
}


}

/// @nodoc
abstract mixin class $BridgeInfoCopyWith<$Res>  {
  factory $BridgeInfoCopyWith(BridgeInfo value, $Res Function(BridgeInfo) _then) = _$BridgeInfoCopyWithImpl;
@useResult
$Res call({
 BridgeState state, AccStatus accStatus, bool mock, int protocolVersion, String bridgeVersion, String message
});




}
/// @nodoc
class _$BridgeInfoCopyWithImpl<$Res>
    implements $BridgeInfoCopyWith<$Res> {
  _$BridgeInfoCopyWithImpl(this._self, this._then);

  final BridgeInfo _self;
  final $Res Function(BridgeInfo) _then;

/// Create a copy of BridgeInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? accStatus = null,Object? mock = null,Object? protocolVersion = null,Object? bridgeVersion = null,Object? message = null,}) {
  return _then(_self.copyWith(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as BridgeState,accStatus: null == accStatus ? _self.accStatus : accStatus // ignore: cast_nullable_to_non_nullable
as AccStatus,mock: null == mock ? _self.mock : mock // ignore: cast_nullable_to_non_nullable
as bool,protocolVersion: null == protocolVersion ? _self.protocolVersion : protocolVersion // ignore: cast_nullable_to_non_nullable
as int,bridgeVersion: null == bridgeVersion ? _self.bridgeVersion : bridgeVersion // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BridgeInfo].
extension BridgeInfoPatterns on BridgeInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BridgeInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BridgeInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BridgeInfo value)  $default,){
final _that = this;
switch (_that) {
case _BridgeInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BridgeInfo value)?  $default,){
final _that = this;
switch (_that) {
case _BridgeInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BridgeState state,  AccStatus accStatus,  bool mock,  int protocolVersion,  String bridgeVersion,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BridgeInfo() when $default != null:
return $default(_that.state,_that.accStatus,_that.mock,_that.protocolVersion,_that.bridgeVersion,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BridgeState state,  AccStatus accStatus,  bool mock,  int protocolVersion,  String bridgeVersion,  String message)  $default,) {final _that = this;
switch (_that) {
case _BridgeInfo():
return $default(_that.state,_that.accStatus,_that.mock,_that.protocolVersion,_that.bridgeVersion,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BridgeState state,  AccStatus accStatus,  bool mock,  int protocolVersion,  String bridgeVersion,  String message)?  $default,) {final _that = this;
switch (_that) {
case _BridgeInfo() when $default != null:
return $default(_that.state,_that.accStatus,_that.mock,_that.protocolVersion,_that.bridgeVersion,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _BridgeInfo implements BridgeInfo {
  const _BridgeInfo({this.state = BridgeState.unknown, this.accStatus = AccStatus.unknown, this.mock = false, this.protocolVersion = 0, this.bridgeVersion = '', this.message = ''});
  

@override@JsonKey() final  BridgeState state;
@override@JsonKey() final  AccStatus accStatus;
@override@JsonKey() final  bool mock;
@override@JsonKey() final  int protocolVersion;
@override@JsonKey() final  String bridgeVersion;
@override@JsonKey() final  String message;

/// Create a copy of BridgeInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BridgeInfoCopyWith<_BridgeInfo> get copyWith => __$BridgeInfoCopyWithImpl<_BridgeInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BridgeInfo&&(identical(other.state, state) || other.state == state)&&(identical(other.accStatus, accStatus) || other.accStatus == accStatus)&&(identical(other.mock, mock) || other.mock == mock)&&(identical(other.protocolVersion, protocolVersion) || other.protocolVersion == protocolVersion)&&(identical(other.bridgeVersion, bridgeVersion) || other.bridgeVersion == bridgeVersion)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,state,accStatus,mock,protocolVersion,bridgeVersion,message);

@override
String toString() {
  return 'BridgeInfo(state: $state, accStatus: $accStatus, mock: $mock, protocolVersion: $protocolVersion, bridgeVersion: $bridgeVersion, message: $message)';
}


}

/// @nodoc
abstract mixin class _$BridgeInfoCopyWith<$Res> implements $BridgeInfoCopyWith<$Res> {
  factory _$BridgeInfoCopyWith(_BridgeInfo value, $Res Function(_BridgeInfo) _then) = __$BridgeInfoCopyWithImpl;
@override @useResult
$Res call({
 BridgeState state, AccStatus accStatus, bool mock, int protocolVersion, String bridgeVersion, String message
});




}
/// @nodoc
class __$BridgeInfoCopyWithImpl<$Res>
    implements _$BridgeInfoCopyWith<$Res> {
  __$BridgeInfoCopyWithImpl(this._self, this._then);

  final _BridgeInfo _self;
  final $Res Function(_BridgeInfo) _then;

/// Create a copy of BridgeInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? accStatus = null,Object? mock = null,Object? protocolVersion = null,Object? bridgeVersion = null,Object? message = null,}) {
  return _then(_BridgeInfo(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as BridgeState,accStatus: null == accStatus ? _self.accStatus : accStatus // ignore: cast_nullable_to_non_nullable
as AccStatus,mock: null == mock ? _self.mock : mock // ignore: cast_nullable_to_non_nullable
as bool,protocolVersion: null == protocolVersion ? _self.protocolVersion : protocolVersion // ignore: cast_nullable_to_non_nullable
as int,bridgeVersion: null == bridgeVersion ? _self.bridgeVersion : bridgeVersion // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$TelemetryEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TelemetryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TelemetryEvent()';
}


}

/// @nodoc
class $TelemetryEventCopyWith<$Res>  {
$TelemetryEventCopyWith(TelemetryEvent _, $Res Function(TelemetryEvent) __);
}


/// Adds pattern-matching-related methods to [TelemetryEvent].
extension TelemetryEventPatterns on TelemetryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PhysicsEvent value)?  physics,TResult Function( GraphicsEvent value)?  graphics,TResult Function( SessionEvent value)?  session,TResult Function( BridgeEvent value)?  bridge,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PhysicsEvent() when physics != null:
return physics(_that);case GraphicsEvent() when graphics != null:
return graphics(_that);case SessionEvent() when session != null:
return session(_that);case BridgeEvent() when bridge != null:
return bridge(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PhysicsEvent value)  physics,required TResult Function( GraphicsEvent value)  graphics,required TResult Function( SessionEvent value)  session,required TResult Function( BridgeEvent value)  bridge,}){
final _that = this;
switch (_that) {
case PhysicsEvent():
return physics(_that);case GraphicsEvent():
return graphics(_that);case SessionEvent():
return session(_that);case BridgeEvent():
return bridge(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PhysicsEvent value)?  physics,TResult? Function( GraphicsEvent value)?  graphics,TResult? Function( SessionEvent value)?  session,TResult? Function( BridgeEvent value)?  bridge,}){
final _that = this;
switch (_that) {
case PhysicsEvent() when physics != null:
return physics(_that);case GraphicsEvent() when graphics != null:
return graphics(_that);case SessionEvent() when session != null:
return session(_that);case BridgeEvent() when bridge != null:
return bridge(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( PhysicsSample sample)?  physics,TResult Function( GraphicsSample sample)?  graphics,TResult Function( SessionInfo info)?  session,TResult Function( BridgeInfo info)?  bridge,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PhysicsEvent() when physics != null:
return physics(_that.sample);case GraphicsEvent() when graphics != null:
return graphics(_that.sample);case SessionEvent() when session != null:
return session(_that.info);case BridgeEvent() when bridge != null:
return bridge(_that.info);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( PhysicsSample sample)  physics,required TResult Function( GraphicsSample sample)  graphics,required TResult Function( SessionInfo info)  session,required TResult Function( BridgeInfo info)  bridge,}) {final _that = this;
switch (_that) {
case PhysicsEvent():
return physics(_that.sample);case GraphicsEvent():
return graphics(_that.sample);case SessionEvent():
return session(_that.info);case BridgeEvent():
return bridge(_that.info);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( PhysicsSample sample)?  physics,TResult? Function( GraphicsSample sample)?  graphics,TResult? Function( SessionInfo info)?  session,TResult? Function( BridgeInfo info)?  bridge,}) {final _that = this;
switch (_that) {
case PhysicsEvent() when physics != null:
return physics(_that.sample);case GraphicsEvent() when graphics != null:
return graphics(_that.sample);case SessionEvent() when session != null:
return session(_that.info);case BridgeEvent() when bridge != null:
return bridge(_that.info);case _:
  return null;

}
}

}

/// @nodoc


class PhysicsEvent implements TelemetryEvent {
  const PhysicsEvent(this.sample);
  

 final  PhysicsSample sample;

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhysicsEventCopyWith<PhysicsEvent> get copyWith => _$PhysicsEventCopyWithImpl<PhysicsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhysicsEvent&&(identical(other.sample, sample) || other.sample == sample));
}


@override
int get hashCode => Object.hash(runtimeType,sample);

@override
String toString() {
  return 'TelemetryEvent.physics(sample: $sample)';
}


}

/// @nodoc
abstract mixin class $PhysicsEventCopyWith<$Res> implements $TelemetryEventCopyWith<$Res> {
  factory $PhysicsEventCopyWith(PhysicsEvent value, $Res Function(PhysicsEvent) _then) = _$PhysicsEventCopyWithImpl;
@useResult
$Res call({
 PhysicsSample sample
});


$PhysicsSampleCopyWith<$Res> get sample;

}
/// @nodoc
class _$PhysicsEventCopyWithImpl<$Res>
    implements $PhysicsEventCopyWith<$Res> {
  _$PhysicsEventCopyWithImpl(this._self, this._then);

  final PhysicsEvent _self;
  final $Res Function(PhysicsEvent) _then;

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sample = null,}) {
  return _then(PhysicsEvent(
null == sample ? _self.sample : sample // ignore: cast_nullable_to_non_nullable
as PhysicsSample,
  ));
}

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhysicsSampleCopyWith<$Res> get sample {
  
  return $PhysicsSampleCopyWith<$Res>(_self.sample, (value) {
    return _then(_self.copyWith(sample: value));
  });
}
}

/// @nodoc


class GraphicsEvent implements TelemetryEvent {
  const GraphicsEvent(this.sample);
  

 final  GraphicsSample sample;

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GraphicsEventCopyWith<GraphicsEvent> get copyWith => _$GraphicsEventCopyWithImpl<GraphicsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GraphicsEvent&&(identical(other.sample, sample) || other.sample == sample));
}


@override
int get hashCode => Object.hash(runtimeType,sample);

@override
String toString() {
  return 'TelemetryEvent.graphics(sample: $sample)';
}


}

/// @nodoc
abstract mixin class $GraphicsEventCopyWith<$Res> implements $TelemetryEventCopyWith<$Res> {
  factory $GraphicsEventCopyWith(GraphicsEvent value, $Res Function(GraphicsEvent) _then) = _$GraphicsEventCopyWithImpl;
@useResult
$Res call({
 GraphicsSample sample
});


$GraphicsSampleCopyWith<$Res> get sample;

}
/// @nodoc
class _$GraphicsEventCopyWithImpl<$Res>
    implements $GraphicsEventCopyWith<$Res> {
  _$GraphicsEventCopyWithImpl(this._self, this._then);

  final GraphicsEvent _self;
  final $Res Function(GraphicsEvent) _then;

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sample = null,}) {
  return _then(GraphicsEvent(
null == sample ? _self.sample : sample // ignore: cast_nullable_to_non_nullable
as GraphicsSample,
  ));
}

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GraphicsSampleCopyWith<$Res> get sample {
  
  return $GraphicsSampleCopyWith<$Res>(_self.sample, (value) {
    return _then(_self.copyWith(sample: value));
  });
}
}

/// @nodoc


class SessionEvent implements TelemetryEvent {
  const SessionEvent(this.info);
  

 final  SessionInfo info;

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionEventCopyWith<SessionEvent> get copyWith => _$SessionEventCopyWithImpl<SessionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionEvent&&(identical(other.info, info) || other.info == info));
}


@override
int get hashCode => Object.hash(runtimeType,info);

@override
String toString() {
  return 'TelemetryEvent.session(info: $info)';
}


}

/// @nodoc
abstract mixin class $SessionEventCopyWith<$Res> implements $TelemetryEventCopyWith<$Res> {
  factory $SessionEventCopyWith(SessionEvent value, $Res Function(SessionEvent) _then) = _$SessionEventCopyWithImpl;
@useResult
$Res call({
 SessionInfo info
});


$SessionInfoCopyWith<$Res> get info;

}
/// @nodoc
class _$SessionEventCopyWithImpl<$Res>
    implements $SessionEventCopyWith<$Res> {
  _$SessionEventCopyWithImpl(this._self, this._then);

  final SessionEvent _self;
  final $Res Function(SessionEvent) _then;

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? info = null,}) {
  return _then(SessionEvent(
null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as SessionInfo,
  ));
}

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionInfoCopyWith<$Res> get info {
  
  return $SessionInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}

/// @nodoc


class BridgeEvent implements TelemetryEvent {
  const BridgeEvent(this.info);
  

 final  BridgeInfo info;

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BridgeEventCopyWith<BridgeEvent> get copyWith => _$BridgeEventCopyWithImpl<BridgeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeEvent&&(identical(other.info, info) || other.info == info));
}


@override
int get hashCode => Object.hash(runtimeType,info);

@override
String toString() {
  return 'TelemetryEvent.bridge(info: $info)';
}


}

/// @nodoc
abstract mixin class $BridgeEventCopyWith<$Res> implements $TelemetryEventCopyWith<$Res> {
  factory $BridgeEventCopyWith(BridgeEvent value, $Res Function(BridgeEvent) _then) = _$BridgeEventCopyWithImpl;
@useResult
$Res call({
 BridgeInfo info
});


$BridgeInfoCopyWith<$Res> get info;

}
/// @nodoc
class _$BridgeEventCopyWithImpl<$Res>
    implements $BridgeEventCopyWith<$Res> {
  _$BridgeEventCopyWithImpl(this._self, this._then);

  final BridgeEvent _self;
  final $Res Function(BridgeEvent) _then;

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? info = null,}) {
  return _then(BridgeEvent(
null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as BridgeInfo,
  ));
}

/// Create a copy of TelemetryEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BridgeInfoCopyWith<$Res> get info {
  
  return $BridgeInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}

/// @nodoc
mixin _$LinkState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LinkState()';
}


}

/// @nodoc
class $LinkStateCopyWith<$Res>  {
$LinkStateCopyWith(LinkState _, $Res Function(LinkState) __);
}


/// Adds pattern-matching-related methods to [LinkState].
extension LinkStatePatterns on LinkState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LinkIdle value)?  idle,TResult Function( LinkConnecting value)?  connecting,TResult Function( LinkConnected value)?  connected,TResult Function( LinkReconnecting value)?  reconnecting,TResult Function( LinkSuspended value)?  suspended,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LinkIdle() when idle != null:
return idle(_that);case LinkConnecting() when connecting != null:
return connecting(_that);case LinkConnected() when connected != null:
return connected(_that);case LinkReconnecting() when reconnecting != null:
return reconnecting(_that);case LinkSuspended() when suspended != null:
return suspended(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LinkIdle value)  idle,required TResult Function( LinkConnecting value)  connecting,required TResult Function( LinkConnected value)  connected,required TResult Function( LinkReconnecting value)  reconnecting,required TResult Function( LinkSuspended value)  suspended,}){
final _that = this;
switch (_that) {
case LinkIdle():
return idle(_that);case LinkConnecting():
return connecting(_that);case LinkConnected():
return connected(_that);case LinkReconnecting():
return reconnecting(_that);case LinkSuspended():
return suspended(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LinkIdle value)?  idle,TResult? Function( LinkConnecting value)?  connecting,TResult? Function( LinkConnected value)?  connected,TResult? Function( LinkReconnecting value)?  reconnecting,TResult? Function( LinkSuspended value)?  suspended,}){
final _that = this;
switch (_that) {
case LinkIdle() when idle != null:
return idle(_that);case LinkConnecting() when connecting != null:
return connecting(_that);case LinkConnected() when connected != null:
return connected(_that);case LinkReconnecting() when reconnecting != null:
return reconnecting(_that);case LinkSuspended() when suspended != null:
return suspended(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? reason)?  idle,TResult Function( int attempt)?  connecting,TResult Function()?  connected,TResult Function( int attempt,  Duration delay,  String reason)?  reconnecting,TResult Function()?  suspended,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LinkIdle() when idle != null:
return idle(_that.reason);case LinkConnecting() when connecting != null:
return connecting(_that.attempt);case LinkConnected() when connected != null:
return connected();case LinkReconnecting() when reconnecting != null:
return reconnecting(_that.attempt,_that.delay,_that.reason);case LinkSuspended() when suspended != null:
return suspended();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? reason)  idle,required TResult Function( int attempt)  connecting,required TResult Function()  connected,required TResult Function( int attempt,  Duration delay,  String reason)  reconnecting,required TResult Function()  suspended,}) {final _that = this;
switch (_that) {
case LinkIdle():
return idle(_that.reason);case LinkConnecting():
return connecting(_that.attempt);case LinkConnected():
return connected();case LinkReconnecting():
return reconnecting(_that.attempt,_that.delay,_that.reason);case LinkSuspended():
return suspended();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? reason)?  idle,TResult? Function( int attempt)?  connecting,TResult? Function()?  connected,TResult? Function( int attempt,  Duration delay,  String reason)?  reconnecting,TResult? Function()?  suspended,}) {final _that = this;
switch (_that) {
case LinkIdle() when idle != null:
return idle(_that.reason);case LinkConnecting() when connecting != null:
return connecting(_that.attempt);case LinkConnected() when connected != null:
return connected();case LinkReconnecting() when reconnecting != null:
return reconnecting(_that.attempt,_that.delay,_that.reason);case LinkSuspended() when suspended != null:
return suspended();case _:
  return null;

}
}

}

/// @nodoc


class LinkIdle extends LinkState {
  const LinkIdle({this.reason}): super._();
  

 final  String? reason;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkIdleCopyWith<LinkIdle> get copyWith => _$LinkIdleCopyWithImpl<LinkIdle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkIdle&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'LinkState.idle(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $LinkIdleCopyWith<$Res> implements $LinkStateCopyWith<$Res> {
  factory $LinkIdleCopyWith(LinkIdle value, $Res Function(LinkIdle) _then) = _$LinkIdleCopyWithImpl;
@useResult
$Res call({
 String? reason
});




}
/// @nodoc
class _$LinkIdleCopyWithImpl<$Res>
    implements $LinkIdleCopyWith<$Res> {
  _$LinkIdleCopyWithImpl(this._self, this._then);

  final LinkIdle _self;
  final $Res Function(LinkIdle) _then;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(LinkIdle(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class LinkConnecting extends LinkState {
  const LinkConnecting({required this.attempt}): super._();
  

 final  int attempt;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkConnectingCopyWith<LinkConnecting> get copyWith => _$LinkConnectingCopyWithImpl<LinkConnecting>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkConnecting&&(identical(other.attempt, attempt) || other.attempt == attempt));
}


@override
int get hashCode => Object.hash(runtimeType,attempt);

@override
String toString() {
  return 'LinkState.connecting(attempt: $attempt)';
}


}

/// @nodoc
abstract mixin class $LinkConnectingCopyWith<$Res> implements $LinkStateCopyWith<$Res> {
  factory $LinkConnectingCopyWith(LinkConnecting value, $Res Function(LinkConnecting) _then) = _$LinkConnectingCopyWithImpl;
@useResult
$Res call({
 int attempt
});




}
/// @nodoc
class _$LinkConnectingCopyWithImpl<$Res>
    implements $LinkConnectingCopyWith<$Res> {
  _$LinkConnectingCopyWithImpl(this._self, this._then);

  final LinkConnecting _self;
  final $Res Function(LinkConnecting) _then;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? attempt = null,}) {
  return _then(LinkConnecting(
attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class LinkConnected extends LinkState {
  const LinkConnected(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkConnected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LinkState.connected()';
}


}




/// @nodoc


class LinkReconnecting extends LinkState {
  const LinkReconnecting({required this.attempt, required this.delay, required this.reason}): super._();
  

 final  int attempt;
 final  Duration delay;
 final  String reason;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkReconnectingCopyWith<LinkReconnecting> get copyWith => _$LinkReconnectingCopyWithImpl<LinkReconnecting>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkReconnecting&&(identical(other.attempt, attempt) || other.attempt == attempt)&&(identical(other.delay, delay) || other.delay == delay)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,attempt,delay,reason);

@override
String toString() {
  return 'LinkState.reconnecting(attempt: $attempt, delay: $delay, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $LinkReconnectingCopyWith<$Res> implements $LinkStateCopyWith<$Res> {
  factory $LinkReconnectingCopyWith(LinkReconnecting value, $Res Function(LinkReconnecting) _then) = _$LinkReconnectingCopyWithImpl;
@useResult
$Res call({
 int attempt, Duration delay, String reason
});




}
/// @nodoc
class _$LinkReconnectingCopyWithImpl<$Res>
    implements $LinkReconnectingCopyWith<$Res> {
  _$LinkReconnectingCopyWithImpl(this._self, this._then);

  final LinkReconnecting _self;
  final $Res Function(LinkReconnecting) _then;

/// Create a copy of LinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? attempt = null,Object? delay = null,Object? reason = null,}) {
  return _then(LinkReconnecting(
attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,delay: null == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as Duration,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LinkSuspended extends LinkState {
  const LinkSuspended(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkSuspended);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LinkState.suspended()';
}


}




// dart format on
