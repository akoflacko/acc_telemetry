// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HistoryState {

 List<TrackCar> get pairs;/// null = all tracks and cars.
 TrackCar? get filter; bool get cleanOnly; List<Session> get sessions; Map<int, List<Lap>> get laps; Progress? get progress;/// Segment shown on the per-corner progress chart.
 int? get segment; bool get loading; String? get error;
/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryStateCopyWith<HistoryState> get copyWith => _$HistoryStateCopyWithImpl<HistoryState>(this as HistoryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryState&&const DeepCollectionEquality().equals(other.pairs, pairs)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.cleanOnly, cleanOnly) || other.cleanOnly == cleanOnly)&&const DeepCollectionEquality().equals(other.sessions, sessions)&&const DeepCollectionEquality().equals(other.laps, laps)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.segment, segment) || other.segment == segment)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pairs),filter,cleanOnly,const DeepCollectionEquality().hash(sessions),const DeepCollectionEquality().hash(laps),progress,segment,loading,error);

@override
String toString() {
  return 'HistoryState(pairs: $pairs, filter: $filter, cleanOnly: $cleanOnly, sessions: $sessions, laps: $laps, progress: $progress, segment: $segment, loading: $loading, error: $error)';
}


}

/// @nodoc
abstract mixin class $HistoryStateCopyWith<$Res>  {
  factory $HistoryStateCopyWith(HistoryState value, $Res Function(HistoryState) _then) = _$HistoryStateCopyWithImpl;
@useResult
$Res call({
 List<TrackCar> pairs, TrackCar? filter, bool cleanOnly, List<Session> sessions, Map<int, List<Lap>> laps, Progress? progress, int? segment, bool loading, String? error
});


$TrackCarCopyWith<$Res>? get filter;$ProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class _$HistoryStateCopyWithImpl<$Res>
    implements $HistoryStateCopyWith<$Res> {
  _$HistoryStateCopyWithImpl(this._self, this._then);

  final HistoryState _self;
  final $Res Function(HistoryState) _then;

/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pairs = null,Object? filter = freezed,Object? cleanOnly = null,Object? sessions = null,Object? laps = null,Object? progress = freezed,Object? segment = freezed,Object? loading = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
pairs: null == pairs ? _self.pairs : pairs // ignore: cast_nullable_to_non_nullable
as List<TrackCar>,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TrackCar?,cleanOnly: null == cleanOnly ? _self.cleanOnly : cleanOnly // ignore: cast_nullable_to_non_nullable
as bool,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<Session>,laps: null == laps ? _self.laps : laps // ignore: cast_nullable_to_non_nullable
as Map<int, List<Lap>>,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as Progress?,segment: freezed == segment ? _self.segment : segment // ignore: cast_nullable_to_non_nullable
as int?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackCarCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $TrackCarCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [HistoryState].
extension HistoryStatePatterns on HistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryState value)  $default,){
final _that = this;
switch (_that) {
case _HistoryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryState value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TrackCar> pairs,  TrackCar? filter,  bool cleanOnly,  List<Session> sessions,  Map<int, List<Lap>> laps,  Progress? progress,  int? segment,  bool loading,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryState() when $default != null:
return $default(_that.pairs,_that.filter,_that.cleanOnly,_that.sessions,_that.laps,_that.progress,_that.segment,_that.loading,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TrackCar> pairs,  TrackCar? filter,  bool cleanOnly,  List<Session> sessions,  Map<int, List<Lap>> laps,  Progress? progress,  int? segment,  bool loading,  String? error)  $default,) {final _that = this;
switch (_that) {
case _HistoryState():
return $default(_that.pairs,_that.filter,_that.cleanOnly,_that.sessions,_that.laps,_that.progress,_that.segment,_that.loading,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TrackCar> pairs,  TrackCar? filter,  bool cleanOnly,  List<Session> sessions,  Map<int, List<Lap>> laps,  Progress? progress,  int? segment,  bool loading,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _HistoryState() when $default != null:
return $default(_that.pairs,_that.filter,_that.cleanOnly,_that.sessions,_that.laps,_that.progress,_that.segment,_that.loading,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryState extends HistoryState {
  const _HistoryState({final  List<TrackCar> pairs = const <TrackCar>[], this.filter, this.cleanOnly = false, final  List<Session> sessions = const <Session>[], final  Map<int, List<Lap>> laps = const <int, List<Lap>>{}, this.progress, this.segment, this.loading = true, this.error}): _pairs = pairs,_sessions = sessions,_laps = laps,super._();
  

 final  List<TrackCar> _pairs;
@override@JsonKey() List<TrackCar> get pairs {
  if (_pairs is EqualUnmodifiableListView) return _pairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pairs);
}

/// null = all tracks and cars.
@override final  TrackCar? filter;
@override@JsonKey() final  bool cleanOnly;
 final  List<Session> _sessions;
@override@JsonKey() List<Session> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

 final  Map<int, List<Lap>> _laps;
@override@JsonKey() Map<int, List<Lap>> get laps {
  if (_laps is EqualUnmodifiableMapView) return _laps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_laps);
}

@override final  Progress? progress;
/// Segment shown on the per-corner progress chart.
@override final  int? segment;
@override@JsonKey() final  bool loading;
@override final  String? error;

/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryStateCopyWith<_HistoryState> get copyWith => __$HistoryStateCopyWithImpl<_HistoryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryState&&const DeepCollectionEquality().equals(other._pairs, _pairs)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.cleanOnly, cleanOnly) || other.cleanOnly == cleanOnly)&&const DeepCollectionEquality().equals(other._sessions, _sessions)&&const DeepCollectionEquality().equals(other._laps, _laps)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.segment, segment) || other.segment == segment)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_pairs),filter,cleanOnly,const DeepCollectionEquality().hash(_sessions),const DeepCollectionEquality().hash(_laps),progress,segment,loading,error);

@override
String toString() {
  return 'HistoryState(pairs: $pairs, filter: $filter, cleanOnly: $cleanOnly, sessions: $sessions, laps: $laps, progress: $progress, segment: $segment, loading: $loading, error: $error)';
}


}

/// @nodoc
abstract mixin class _$HistoryStateCopyWith<$Res> implements $HistoryStateCopyWith<$Res> {
  factory _$HistoryStateCopyWith(_HistoryState value, $Res Function(_HistoryState) _then) = __$HistoryStateCopyWithImpl;
@override @useResult
$Res call({
 List<TrackCar> pairs, TrackCar? filter, bool cleanOnly, List<Session> sessions, Map<int, List<Lap>> laps, Progress? progress, int? segment, bool loading, String? error
});


@override $TrackCarCopyWith<$Res>? get filter;@override $ProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class __$HistoryStateCopyWithImpl<$Res>
    implements _$HistoryStateCopyWith<$Res> {
  __$HistoryStateCopyWithImpl(this._self, this._then);

  final _HistoryState _self;
  final $Res Function(_HistoryState) _then;

/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pairs = null,Object? filter = freezed,Object? cleanOnly = null,Object? sessions = null,Object? laps = null,Object? progress = freezed,Object? segment = freezed,Object? loading = null,Object? error = freezed,}) {
  return _then(_HistoryState(
pairs: null == pairs ? _self._pairs : pairs // ignore: cast_nullable_to_non_nullable
as List<TrackCar>,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TrackCar?,cleanOnly: null == cleanOnly ? _self.cleanOnly : cleanOnly // ignore: cast_nullable_to_non_nullable
as bool,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<Session>,laps: null == laps ? _self._laps : laps // ignore: cast_nullable_to_non_nullable
as Map<int, List<Lap>>,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as Progress?,segment: freezed == segment ? _self.segment : segment // ignore: cast_nullable_to_non_nullable
as int?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackCarCopyWith<$Res>? get filter {
    if (_self.filter == null) {
    return null;
  }

  return $TrackCarCopyWith<$Res>(_self.filter!, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

// dart format on
