// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {

 List<TrackCar> get pairs; TrackCar? get pair; Overview? get overview;/// Surroundings of the live car, for the pair being driven.
 LiveTrack? get liveTrack; bool get loading; String? get error;/// The last recording event, shown as a notice.
 LapEvent? get lastEvent;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&const DeepCollectionEquality().equals(other.pairs, pairs)&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.liveTrack, liveTrack) || other.liveTrack == liveTrack)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastEvent, lastEvent) || other.lastEvent == lastEvent));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pairs),pair,overview,liveTrack,loading,error,lastEvent);

@override
String toString() {
  return 'HomeState(pairs: $pairs, pair: $pair, overview: $overview, liveTrack: $liveTrack, loading: $loading, error: $error, lastEvent: $lastEvent)';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 List<TrackCar> pairs, TrackCar? pair, Overview? overview, LiveTrack? liveTrack, bool loading, String? error, LapEvent? lastEvent
});


$TrackCarCopyWith<$Res>? get pair;$OverviewCopyWith<$Res>? get overview;$LiveTrackCopyWith<$Res>? get liveTrack;$LapEventCopyWith<$Res>? get lastEvent;

}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pairs = null,Object? pair = freezed,Object? overview = freezed,Object? liveTrack = freezed,Object? loading = null,Object? error = freezed,Object? lastEvent = freezed,}) {
  return _then(_self.copyWith(
pairs: null == pairs ? _self.pairs : pairs // ignore: cast_nullable_to_non_nullable
as List<TrackCar>,pair: freezed == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as TrackCar?,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as Overview?,liveTrack: freezed == liveTrack ? _self.liveTrack : liveTrack // ignore: cast_nullable_to_non_nullable
as LiveTrack?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastEvent: freezed == lastEvent ? _self.lastEvent : lastEvent // ignore: cast_nullable_to_non_nullable
as LapEvent?,
  ));
}
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackCarCopyWith<$Res>? get pair {
    if (_self.pair == null) {
    return null;
  }

  return $TrackCarCopyWith<$Res>(_self.pair!, (value) {
    return _then(_self.copyWith(pair: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewCopyWith<$Res>? get overview {
    if (_self.overview == null) {
    return null;
  }

  return $OverviewCopyWith<$Res>(_self.overview!, (value) {
    return _then(_self.copyWith(overview: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LiveTrackCopyWith<$Res>? get liveTrack {
    if (_self.liveTrack == null) {
    return null;
  }

  return $LiveTrackCopyWith<$Res>(_self.liveTrack!, (value) {
    return _then(_self.copyWith(liveTrack: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapEventCopyWith<$Res>? get lastEvent {
    if (_self.lastEvent == null) {
    return null;
  }

  return $LapEventCopyWith<$Res>(_self.lastEvent!, (value) {
    return _then(_self.copyWith(lastEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TrackCar> pairs,  TrackCar? pair,  Overview? overview,  LiveTrack? liveTrack,  bool loading,  String? error,  LapEvent? lastEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.pairs,_that.pair,_that.overview,_that.liveTrack,_that.loading,_that.error,_that.lastEvent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TrackCar> pairs,  TrackCar? pair,  Overview? overview,  LiveTrack? liveTrack,  bool loading,  String? error,  LapEvent? lastEvent)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.pairs,_that.pair,_that.overview,_that.liveTrack,_that.loading,_that.error,_that.lastEvent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TrackCar> pairs,  TrackCar? pair,  Overview? overview,  LiveTrack? liveTrack,  bool loading,  String? error,  LapEvent? lastEvent)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.pairs,_that.pair,_that.overview,_that.liveTrack,_that.loading,_that.error,_that.lastEvent);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState implements HomeState {
  const _HomeState({final  List<TrackCar> pairs = const <TrackCar>[], this.pair, this.overview, this.liveTrack, this.loading = true, this.error, this.lastEvent}): _pairs = pairs;
  

 final  List<TrackCar> _pairs;
@override@JsonKey() List<TrackCar> get pairs {
  if (_pairs is EqualUnmodifiableListView) return _pairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pairs);
}

@override final  TrackCar? pair;
@override final  Overview? overview;
/// Surroundings of the live car, for the pair being driven.
@override final  LiveTrack? liveTrack;
@override@JsonKey() final  bool loading;
@override final  String? error;
/// The last recording event, shown as a notice.
@override final  LapEvent? lastEvent;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&const DeepCollectionEquality().equals(other._pairs, _pairs)&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.liveTrack, liveTrack) || other.liveTrack == liveTrack)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.lastEvent, lastEvent) || other.lastEvent == lastEvent));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_pairs),pair,overview,liveTrack,loading,error,lastEvent);

@override
String toString() {
  return 'HomeState(pairs: $pairs, pair: $pair, overview: $overview, liveTrack: $liveTrack, loading: $loading, error: $error, lastEvent: $lastEvent)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 List<TrackCar> pairs, TrackCar? pair, Overview? overview, LiveTrack? liveTrack, bool loading, String? error, LapEvent? lastEvent
});


@override $TrackCarCopyWith<$Res>? get pair;@override $OverviewCopyWith<$Res>? get overview;@override $LiveTrackCopyWith<$Res>? get liveTrack;@override $LapEventCopyWith<$Res>? get lastEvent;

}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pairs = null,Object? pair = freezed,Object? overview = freezed,Object? liveTrack = freezed,Object? loading = null,Object? error = freezed,Object? lastEvent = freezed,}) {
  return _then(_HomeState(
pairs: null == pairs ? _self._pairs : pairs // ignore: cast_nullable_to_non_nullable
as List<TrackCar>,pair: freezed == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as TrackCar?,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as Overview?,liveTrack: freezed == liveTrack ? _self.liveTrack : liveTrack // ignore: cast_nullable_to_non_nullable
as LiveTrack?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,lastEvent: freezed == lastEvent ? _self.lastEvent : lastEvent // ignore: cast_nullable_to_non_nullable
as LapEvent?,
  ));
}

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackCarCopyWith<$Res>? get pair {
    if (_self.pair == null) {
    return null;
  }

  return $TrackCarCopyWith<$Res>(_self.pair!, (value) {
    return _then(_self.copyWith(pair: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewCopyWith<$Res>? get overview {
    if (_self.overview == null) {
    return null;
  }

  return $OverviewCopyWith<$Res>(_self.overview!, (value) {
    return _then(_self.copyWith(overview: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LiveTrackCopyWith<$Res>? get liveTrack {
    if (_self.liveTrack == null) {
    return null;
  }

  return $LiveTrackCopyWith<$Res>(_self.liveTrack!, (value) {
    return _then(_self.copyWith(liveTrack: value));
  });
}/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapEventCopyWith<$Res>? get lastEvent {
    if (_self.lastEvent == null) {
    return null;
  }

  return $LapEventCopyWith<$Res>(_self.lastEvent!, (value) {
    return _then(_self.copyWith(lastEvent: value));
  });
}
}

// dart format on
