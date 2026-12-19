// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_folder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameFolder {

/// null: ACC was not found.
 String? get path;/// Chosen by the user rather than found through Steam.
 bool get custom;/// Tracks with edge data.
 int get tracks;
/// Create a copy of GameFolder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameFolderCopyWith<GameFolder> get copyWith => _$GameFolderCopyWithImpl<GameFolder>(this as GameFolder, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameFolder&&(identical(other.path, path) || other.path == path)&&(identical(other.custom, custom) || other.custom == custom)&&(identical(other.tracks, tracks) || other.tracks == tracks));
}


@override
int get hashCode => Object.hash(runtimeType,path,custom,tracks);

@override
String toString() {
  return 'GameFolder(path: $path, custom: $custom, tracks: $tracks)';
}


}

/// @nodoc
abstract mixin class $GameFolderCopyWith<$Res>  {
  factory $GameFolderCopyWith(GameFolder value, $Res Function(GameFolder) _then) = _$GameFolderCopyWithImpl;
@useResult
$Res call({
 String? path, bool custom, int tracks
});




}
/// @nodoc
class _$GameFolderCopyWithImpl<$Res>
    implements $GameFolderCopyWith<$Res> {
  _$GameFolderCopyWithImpl(this._self, this._then);

  final GameFolder _self;
  final $Res Function(GameFolder) _then;

/// Create a copy of GameFolder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = freezed,Object? custom = null,Object? tracks = null,}) {
  return _then(_self.copyWith(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,custom: null == custom ? _self.custom : custom // ignore: cast_nullable_to_non_nullable
as bool,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GameFolder].
extension GameFolderPatterns on GameFolder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameFolder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameFolder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameFolder value)  $default,){
final _that = this;
switch (_that) {
case _GameFolder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameFolder value)?  $default,){
final _that = this;
switch (_that) {
case _GameFolder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? path,  bool custom,  int tracks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameFolder() when $default != null:
return $default(_that.path,_that.custom,_that.tracks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? path,  bool custom,  int tracks)  $default,) {final _that = this;
switch (_that) {
case _GameFolder():
return $default(_that.path,_that.custom,_that.tracks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? path,  bool custom,  int tracks)?  $default,) {final _that = this;
switch (_that) {
case _GameFolder() when $default != null:
return $default(_that.path,_that.custom,_that.tracks);case _:
  return null;

}
}

}

/// @nodoc


class _GameFolder implements GameFolder {
  const _GameFolder({this.path, this.custom = false, this.tracks = 0});
  

/// null: ACC was not found.
@override final  String? path;
/// Chosen by the user rather than found through Steam.
@override@JsonKey() final  bool custom;
/// Tracks with edge data.
@override@JsonKey() final  int tracks;

/// Create a copy of GameFolder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameFolderCopyWith<_GameFolder> get copyWith => __$GameFolderCopyWithImpl<_GameFolder>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameFolder&&(identical(other.path, path) || other.path == path)&&(identical(other.custom, custom) || other.custom == custom)&&(identical(other.tracks, tracks) || other.tracks == tracks));
}


@override
int get hashCode => Object.hash(runtimeType,path,custom,tracks);

@override
String toString() {
  return 'GameFolder(path: $path, custom: $custom, tracks: $tracks)';
}


}

/// @nodoc
abstract mixin class _$GameFolderCopyWith<$Res> implements $GameFolderCopyWith<$Res> {
  factory _$GameFolderCopyWith(_GameFolder value, $Res Function(_GameFolder) _then) = __$GameFolderCopyWithImpl;
@override @useResult
$Res call({
 String? path, bool custom, int tracks
});




}
/// @nodoc
class __$GameFolderCopyWithImpl<$Res>
    implements _$GameFolderCopyWith<$Res> {
  __$GameFolderCopyWithImpl(this._self, this._then);

  final _GameFolder _self;
  final $Res Function(_GameFolder) _then;

/// Create a copy of GameFolder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = freezed,Object? custom = null,Object? tracks = null,}) {
  return _then(_GameFolder(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,custom: null == custom ? _self.custom : custom // ignore: cast_nullable_to_non_nullable
as bool,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
