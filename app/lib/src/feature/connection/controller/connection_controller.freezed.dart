// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connection_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConnectionFormState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionFormState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConnectionFormState()';
}


}

/// @nodoc
class $ConnectionFormStateCopyWith<$Res>  {
$ConnectionFormStateCopyWith(ConnectionFormState _, $Res Function(ConnectionFormState) __);
}


/// Adds pattern-matching-related methods to [ConnectionFormState].
extension ConnectionFormStatePatterns on ConnectionFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ConnectionFormLoading value)?  loading,TResult Function( ConnectionFormReady value)?  ready,TResult Function( ConnectionFormSubmitted value)?  submitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ConnectionFormLoading() when loading != null:
return loading(_that);case ConnectionFormReady() when ready != null:
return ready(_that);case ConnectionFormSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ConnectionFormLoading value)  loading,required TResult Function( ConnectionFormReady value)  ready,required TResult Function( ConnectionFormSubmitted value)  submitted,}){
final _that = this;
switch (_that) {
case ConnectionFormLoading():
return loading(_that);case ConnectionFormReady():
return ready(_that);case ConnectionFormSubmitted():
return submitted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ConnectionFormLoading value)?  loading,TResult? Function( ConnectionFormReady value)?  ready,TResult? Function( ConnectionFormSubmitted value)?  submitted,}){
final _that = this;
switch (_that) {
case ConnectionFormLoading() when loading != null:
return loading(_that);case ConnectionFormReady() when ready != null:
return ready(_that);case ConnectionFormSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( ServerAddress? saved,  String? error)?  ready,TResult Function( ServerAddress address)?  submitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ConnectionFormLoading() when loading != null:
return loading();case ConnectionFormReady() when ready != null:
return ready(_that.saved,_that.error);case ConnectionFormSubmitted() when submitted != null:
return submitted(_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( ServerAddress? saved,  String? error)  ready,required TResult Function( ServerAddress address)  submitted,}) {final _that = this;
switch (_that) {
case ConnectionFormLoading():
return loading();case ConnectionFormReady():
return ready(_that.saved,_that.error);case ConnectionFormSubmitted():
return submitted(_that.address);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( ServerAddress? saved,  String? error)?  ready,TResult? Function( ServerAddress address)?  submitted,}) {final _that = this;
switch (_that) {
case ConnectionFormLoading() when loading != null:
return loading();case ConnectionFormReady() when ready != null:
return ready(_that.saved,_that.error);case ConnectionFormSubmitted() when submitted != null:
return submitted(_that.address);case _:
  return null;

}
}

}

/// @nodoc


class ConnectionFormLoading implements ConnectionFormState {
  const ConnectionFormLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionFormLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConnectionFormState.loading()';
}


}




/// @nodoc


class ConnectionFormReady implements ConnectionFormState {
  const ConnectionFormReady({this.saved, this.error});
  

 final  ServerAddress? saved;
 final  String? error;

/// Create a copy of ConnectionFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionFormReadyCopyWith<ConnectionFormReady> get copyWith => _$ConnectionFormReadyCopyWithImpl<ConnectionFormReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionFormReady&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,saved,error);

@override
String toString() {
  return 'ConnectionFormState.ready(saved: $saved, error: $error)';
}


}

/// @nodoc
abstract mixin class $ConnectionFormReadyCopyWith<$Res> implements $ConnectionFormStateCopyWith<$Res> {
  factory $ConnectionFormReadyCopyWith(ConnectionFormReady value, $Res Function(ConnectionFormReady) _then) = _$ConnectionFormReadyCopyWithImpl;
@useResult
$Res call({
 ServerAddress? saved, String? error
});


$ServerAddressCopyWith<$Res>? get saved;

}
/// @nodoc
class _$ConnectionFormReadyCopyWithImpl<$Res>
    implements $ConnectionFormReadyCopyWith<$Res> {
  _$ConnectionFormReadyCopyWithImpl(this._self, this._then);

  final ConnectionFormReady _self;
  final $Res Function(ConnectionFormReady) _then;

/// Create a copy of ConnectionFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? saved = freezed,Object? error = freezed,}) {
  return _then(ConnectionFormReady(
saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as ServerAddress?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ConnectionFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res>? get saved {
    if (_self.saved == null) {
    return null;
  }

  return $ServerAddressCopyWith<$Res>(_self.saved!, (value) {
    return _then(_self.copyWith(saved: value));
  });
}
}

/// @nodoc


class ConnectionFormSubmitted implements ConnectionFormState {
  const ConnectionFormSubmitted(this.address);
  

 final  ServerAddress address;

/// Create a copy of ConnectionFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionFormSubmittedCopyWith<ConnectionFormSubmitted> get copyWith => _$ConnectionFormSubmittedCopyWithImpl<ConnectionFormSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionFormSubmitted&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode => Object.hash(runtimeType,address);

@override
String toString() {
  return 'ConnectionFormState.submitted(address: $address)';
}


}

/// @nodoc
abstract mixin class $ConnectionFormSubmittedCopyWith<$Res> implements $ConnectionFormStateCopyWith<$Res> {
  factory $ConnectionFormSubmittedCopyWith(ConnectionFormSubmitted value, $Res Function(ConnectionFormSubmitted) _then) = _$ConnectionFormSubmittedCopyWithImpl;
@useResult
$Res call({
 ServerAddress address
});


$ServerAddressCopyWith<$Res> get address;

}
/// @nodoc
class _$ConnectionFormSubmittedCopyWithImpl<$Res>
    implements $ConnectionFormSubmittedCopyWith<$Res> {
  _$ConnectionFormSubmittedCopyWithImpl(this._self, this._then);

  final ConnectionFormSubmitted _self;
  final $Res Function(ConnectionFormSubmitted) _then;

/// Create a copy of ConnectionFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? address = null,}) {
  return _then(ConnectionFormSubmitted(
null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as ServerAddress,
  ));
}

/// Create a copy of ConnectionFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res> get address {
  
  return $ServerAddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}

// dart format on
