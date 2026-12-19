// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrackState {

 TrackCar? get pair; List<Lap> get laps; List<Lap> get references; int? get lapId;/// null = the configured reference (own best by default).
 int? get referenceId; LapAnalysis? get analysis;/// Index into `analysis.segments`.
 int? get selectedSegment; bool get loading; String? get error;/// One-off message (saved, exported, import warning).
 String? get notice;
/// Create a copy of TrackState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackStateCopyWith<TrackState> get copyWith => _$TrackStateCopyWithImpl<TrackState>(this as TrackState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackState&&(identical(other.pair, pair) || other.pair == pair)&&const DeepCollectionEquality().equals(other.laps, laps)&&const DeepCollectionEquality().equals(other.references, references)&&(identical(other.lapId, lapId) || other.lapId == lapId)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.analysis, analysis) || other.analysis == analysis)&&(identical(other.selectedSegment, selectedSegment) || other.selectedSegment == selectedSegment)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode => Object.hash(runtimeType,pair,const DeepCollectionEquality().hash(laps),const DeepCollectionEquality().hash(references),lapId,referenceId,analysis,selectedSegment,loading,error,notice);

@override
String toString() {
  return 'TrackState(pair: $pair, laps: $laps, references: $references, lapId: $lapId, referenceId: $referenceId, analysis: $analysis, selectedSegment: $selectedSegment, loading: $loading, error: $error, notice: $notice)';
}


}

/// @nodoc
abstract mixin class $TrackStateCopyWith<$Res>  {
  factory $TrackStateCopyWith(TrackState value, $Res Function(TrackState) _then) = _$TrackStateCopyWithImpl;
@useResult
$Res call({
 TrackCar? pair, List<Lap> laps, List<Lap> references, int? lapId, int? referenceId, LapAnalysis? analysis, int? selectedSegment, bool loading, String? error, String? notice
});


$TrackCarCopyWith<$Res>? get pair;$LapAnalysisCopyWith<$Res>? get analysis;

}
/// @nodoc
class _$TrackStateCopyWithImpl<$Res>
    implements $TrackStateCopyWith<$Res> {
  _$TrackStateCopyWithImpl(this._self, this._then);

  final TrackState _self;
  final $Res Function(TrackState) _then;

/// Create a copy of TrackState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pair = freezed,Object? laps = null,Object? references = null,Object? lapId = freezed,Object? referenceId = freezed,Object? analysis = freezed,Object? selectedSegment = freezed,Object? loading = null,Object? error = freezed,Object? notice = freezed,}) {
  return _then(_self.copyWith(
pair: freezed == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as TrackCar?,laps: null == laps ? _self.laps : laps // ignore: cast_nullable_to_non_nullable
as List<Lap>,references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as List<Lap>,lapId: freezed == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as int?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as int?,analysis: freezed == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as LapAnalysis?,selectedSegment: freezed == selectedSegment ? _self.selectedSegment : selectedSegment // ignore: cast_nullable_to_non_nullable
as int?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of TrackState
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
}/// Create a copy of TrackState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapAnalysisCopyWith<$Res>? get analysis {
    if (_self.analysis == null) {
    return null;
  }

  return $LapAnalysisCopyWith<$Res>(_self.analysis!, (value) {
    return _then(_self.copyWith(analysis: value));
  });
}
}


/// Adds pattern-matching-related methods to [TrackState].
extension TrackStatePatterns on TrackState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackState value)  $default,){
final _that = this;
switch (_that) {
case _TrackState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackState value)?  $default,){
final _that = this;
switch (_that) {
case _TrackState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TrackCar? pair,  List<Lap> laps,  List<Lap> references,  int? lapId,  int? referenceId,  LapAnalysis? analysis,  int? selectedSegment,  bool loading,  String? error,  String? notice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackState() when $default != null:
return $default(_that.pair,_that.laps,_that.references,_that.lapId,_that.referenceId,_that.analysis,_that.selectedSegment,_that.loading,_that.error,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TrackCar? pair,  List<Lap> laps,  List<Lap> references,  int? lapId,  int? referenceId,  LapAnalysis? analysis,  int? selectedSegment,  bool loading,  String? error,  String? notice)  $default,) {final _that = this;
switch (_that) {
case _TrackState():
return $default(_that.pair,_that.laps,_that.references,_that.lapId,_that.referenceId,_that.analysis,_that.selectedSegment,_that.loading,_that.error,_that.notice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TrackCar? pair,  List<Lap> laps,  List<Lap> references,  int? lapId,  int? referenceId,  LapAnalysis? analysis,  int? selectedSegment,  bool loading,  String? error,  String? notice)?  $default,) {final _that = this;
switch (_that) {
case _TrackState() when $default != null:
return $default(_that.pair,_that.laps,_that.references,_that.lapId,_that.referenceId,_that.analysis,_that.selectedSegment,_that.loading,_that.error,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class _TrackState extends TrackState {
  const _TrackState({this.pair, final  List<Lap> laps = const <Lap>[], final  List<Lap> references = const <Lap>[], this.lapId, this.referenceId, this.analysis, this.selectedSegment, this.loading = false, this.error, this.notice}): _laps = laps,_references = references,super._();
  

@override final  TrackCar? pair;
 final  List<Lap> _laps;
@override@JsonKey() List<Lap> get laps {
  if (_laps is EqualUnmodifiableListView) return _laps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_laps);
}

 final  List<Lap> _references;
@override@JsonKey() List<Lap> get references {
  if (_references is EqualUnmodifiableListView) return _references;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_references);
}

@override final  int? lapId;
/// null = the configured reference (own best by default).
@override final  int? referenceId;
@override final  LapAnalysis? analysis;
/// Index into `analysis.segments`.
@override final  int? selectedSegment;
@override@JsonKey() final  bool loading;
@override final  String? error;
/// One-off message (saved, exported, import warning).
@override final  String? notice;

/// Create a copy of TrackState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackStateCopyWith<_TrackState> get copyWith => __$TrackStateCopyWithImpl<_TrackState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackState&&(identical(other.pair, pair) || other.pair == pair)&&const DeepCollectionEquality().equals(other._laps, _laps)&&const DeepCollectionEquality().equals(other._references, _references)&&(identical(other.lapId, lapId) || other.lapId == lapId)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.analysis, analysis) || other.analysis == analysis)&&(identical(other.selectedSegment, selectedSegment) || other.selectedSegment == selectedSegment)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode => Object.hash(runtimeType,pair,const DeepCollectionEquality().hash(_laps),const DeepCollectionEquality().hash(_references),lapId,referenceId,analysis,selectedSegment,loading,error,notice);

@override
String toString() {
  return 'TrackState(pair: $pair, laps: $laps, references: $references, lapId: $lapId, referenceId: $referenceId, analysis: $analysis, selectedSegment: $selectedSegment, loading: $loading, error: $error, notice: $notice)';
}


}

/// @nodoc
abstract mixin class _$TrackStateCopyWith<$Res> implements $TrackStateCopyWith<$Res> {
  factory _$TrackStateCopyWith(_TrackState value, $Res Function(_TrackState) _then) = __$TrackStateCopyWithImpl;
@override @useResult
$Res call({
 TrackCar? pair, List<Lap> laps, List<Lap> references, int? lapId, int? referenceId, LapAnalysis? analysis, int? selectedSegment, bool loading, String? error, String? notice
});


@override $TrackCarCopyWith<$Res>? get pair;@override $LapAnalysisCopyWith<$Res>? get analysis;

}
/// @nodoc
class __$TrackStateCopyWithImpl<$Res>
    implements _$TrackStateCopyWith<$Res> {
  __$TrackStateCopyWithImpl(this._self, this._then);

  final _TrackState _self;
  final $Res Function(_TrackState) _then;

/// Create a copy of TrackState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pair = freezed,Object? laps = null,Object? references = null,Object? lapId = freezed,Object? referenceId = freezed,Object? analysis = freezed,Object? selectedSegment = freezed,Object? loading = null,Object? error = freezed,Object? notice = freezed,}) {
  return _then(_TrackState(
pair: freezed == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as TrackCar?,laps: null == laps ? _self._laps : laps // ignore: cast_nullable_to_non_nullable
as List<Lap>,references: null == references ? _self._references : references // ignore: cast_nullable_to_non_nullable
as List<Lap>,lapId: freezed == lapId ? _self.lapId : lapId // ignore: cast_nullable_to_non_nullable
as int?,referenceId: freezed == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as int?,analysis: freezed == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as LapAnalysis?,selectedSegment: freezed == selectedSegment ? _self.selectedSegment : selectedSegment // ignore: cast_nullable_to_non_nullable
as int?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of TrackState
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
}/// Create a copy of TrackState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LapAnalysisCopyWith<$Res>? get analysis {
    if (_self.analysis == null) {
    return null;
  }

  return $LapAnalysisCopyWith<$Res>(_self.analysis!, (value) {
    return _then(_self.copyWith(analysis: value));
  });
}
}

// dart format on
