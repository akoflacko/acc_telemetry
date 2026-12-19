// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsState()';
}


}

/// @nodoc
class $SettingsStateCopyWith<$Res>  {
$SettingsStateCopyWith(SettingsState _, $Res Function(SettingsState) __);
}


/// Adds pattern-matching-related methods to [SettingsState].
extension SettingsStatePatterns on SettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsLoading value)?  loading,TResult Function( SettingsReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsLoading() when loading != null:
return loading(_that);case SettingsReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsLoading value)  loading,required TResult Function( SettingsReady value)  ready,}){
final _that = this;
switch (_that) {
case SettingsLoading():
return loading(_that);case SettingsReady():
return ready(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsLoading value)?  loading,TResult? Function( SettingsReady value)?  ready,}){
final _that = this;
switch (_that) {
case SettingsLoading() when loading != null:
return loading(_that);case SettingsReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( EngineSettings engine,  AnalysisSettings analysis,  AiSettings ai,  GameFolder game,  List<TrackCar> pairs,  List<Lap> referenceLaps,  bool saving,  String? error,  String? saved)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsLoading() when loading != null:
return loading();case SettingsReady() when ready != null:
return ready(_that.engine,_that.analysis,_that.ai,_that.game,_that.pairs,_that.referenceLaps,_that.saving,_that.error,_that.saved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( EngineSettings engine,  AnalysisSettings analysis,  AiSettings ai,  GameFolder game,  List<TrackCar> pairs,  List<Lap> referenceLaps,  bool saving,  String? error,  String? saved)  ready,}) {final _that = this;
switch (_that) {
case SettingsLoading():
return loading();case SettingsReady():
return ready(_that.engine,_that.analysis,_that.ai,_that.game,_that.pairs,_that.referenceLaps,_that.saving,_that.error,_that.saved);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( EngineSettings engine,  AnalysisSettings analysis,  AiSettings ai,  GameFolder game,  List<TrackCar> pairs,  List<Lap> referenceLaps,  bool saving,  String? error,  String? saved)?  ready,}) {final _that = this;
switch (_that) {
case SettingsLoading() when loading != null:
return loading();case SettingsReady() when ready != null:
return ready(_that.engine,_that.analysis,_that.ai,_that.game,_that.pairs,_that.referenceLaps,_that.saving,_that.error,_that.saved);case _:
  return null;

}
}

}

/// @nodoc


class SettingsLoading implements SettingsState {
  const SettingsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsState.loading()';
}


}




/// @nodoc


class SettingsReady implements SettingsState {
  const SettingsReady({required this.engine, required this.analysis, required this.ai, this.game = const GameFolder(), final  List<TrackCar> pairs = const <TrackCar>[], final  List<Lap> referenceLaps = const <Lap>[], this.saving = false, this.error, this.saved}): _pairs = pairs,_referenceLaps = referenceLaps;
  

 final  EngineSettings engine;
 final  AnalysisSettings analysis;
 final  AiSettings ai;
@JsonKey() final  GameFolder game;
 final  List<TrackCar> _pairs;
@JsonKey() List<TrackCar> get pairs {
  if (_pairs is EqualUnmodifiableListView) return _pairs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pairs);
}

 final  List<Lap> _referenceLaps;
@JsonKey() List<Lap> get referenceLaps {
  if (_referenceLaps is EqualUnmodifiableListView) return _referenceLaps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_referenceLaps);
}

@JsonKey() final  bool saving;
 final  String? error;
/// What was saved last, e.g. "Движок перезапущен".
 final  String? saved;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsReadyCopyWith<SettingsReady> get copyWith => _$SettingsReadyCopyWithImpl<SettingsReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsReady&&(identical(other.engine, engine) || other.engine == engine)&&(identical(other.analysis, analysis) || other.analysis == analysis)&&(identical(other.ai, ai) || other.ai == ai)&&(identical(other.game, game) || other.game == game)&&const DeepCollectionEquality().equals(other._pairs, _pairs)&&const DeepCollectionEquality().equals(other._referenceLaps, _referenceLaps)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.error, error) || other.error == error)&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode => Object.hash(runtimeType,engine,analysis,ai,game,const DeepCollectionEquality().hash(_pairs),const DeepCollectionEquality().hash(_referenceLaps),saving,error,saved);

@override
String toString() {
  return 'SettingsState.ready(engine: $engine, analysis: $analysis, ai: $ai, game: $game, pairs: $pairs, referenceLaps: $referenceLaps, saving: $saving, error: $error, saved: $saved)';
}


}

/// @nodoc
abstract mixin class $SettingsReadyCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory $SettingsReadyCopyWith(SettingsReady value, $Res Function(SettingsReady) _then) = _$SettingsReadyCopyWithImpl;
@useResult
$Res call({
 EngineSettings engine, AnalysisSettings analysis, AiSettings ai, GameFolder game, List<TrackCar> pairs, List<Lap> referenceLaps, bool saving, String? error, String? saved
});


$EngineSettingsCopyWith<$Res> get engine;$AnalysisSettingsCopyWith<$Res> get analysis;$AiSettingsCopyWith<$Res> get ai;$GameFolderCopyWith<$Res> get game;

}
/// @nodoc
class _$SettingsReadyCopyWithImpl<$Res>
    implements $SettingsReadyCopyWith<$Res> {
  _$SettingsReadyCopyWithImpl(this._self, this._then);

  final SettingsReady _self;
  final $Res Function(SettingsReady) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? engine = null,Object? analysis = null,Object? ai = null,Object? game = null,Object? pairs = null,Object? referenceLaps = null,Object? saving = null,Object? error = freezed,Object? saved = freezed,}) {
  return _then(SettingsReady(
engine: null == engine ? _self.engine : engine // ignore: cast_nullable_to_non_nullable
as EngineSettings,analysis: null == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as AnalysisSettings,ai: null == ai ? _self.ai : ai // ignore: cast_nullable_to_non_nullable
as AiSettings,game: null == game ? _self.game : game // ignore: cast_nullable_to_non_nullable
as GameFolder,pairs: null == pairs ? _self._pairs : pairs // ignore: cast_nullable_to_non_nullable
as List<TrackCar>,referenceLaps: null == referenceLaps ? _self._referenceLaps : referenceLaps // ignore: cast_nullable_to_non_nullable
as List<Lap>,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EngineSettingsCopyWith<$Res> get engine {
  
  return $EngineSettingsCopyWith<$Res>(_self.engine, (value) {
    return _then(_self.copyWith(engine: value));
  });
}/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnalysisSettingsCopyWith<$Res> get analysis {
  
  return $AnalysisSettingsCopyWith<$Res>(_self.analysis, (value) {
    return _then(_self.copyWith(analysis: value));
  });
}/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AiSettingsCopyWith<$Res> get ai {
  
  return $AiSettingsCopyWith<$Res>(_self.ai, (value) {
    return _then(_self.copyWith(ai: value));
  });
}/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameFolderCopyWith<$Res> get game {
  
  return $GameFolderCopyWith<$Res>(_self.game, (value) {
    return _then(_self.copyWith(game: value));
  });
}
}

// dart format on
