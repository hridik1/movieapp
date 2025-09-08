// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent()';
}


}

/// @nodoc
class $HomeEventCopyWith<$Res>  {
$HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}


/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _FetchMovieList value)?  fetchMovieList,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FetchMovieList() when fetchMovieList != null:
return fetchMovieList(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _FetchMovieList value)  fetchMovieList,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _FetchMovieList():
return fetchMovieList(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _FetchMovieList value)?  fetchMovieList,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FetchMovieList() when fetchMovieList != null:
return fetchMovieList(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String movieName)?  fetchMovieList,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FetchMovieList() when fetchMovieList != null:
return fetchMovieList(_that.movieName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String movieName)  fetchMovieList,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _FetchMovieList():
return fetchMovieList(_that.movieName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String movieName)?  fetchMovieList,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FetchMovieList() when fetchMovieList != null:
return fetchMovieList(_that.movieName);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements HomeEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent.started()';
}


}




/// @nodoc


class _FetchMovieList implements HomeEvent {
  const _FetchMovieList({required this.movieName});
  

 final  String movieName;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchMovieListCopyWith<_FetchMovieList> get copyWith => __$FetchMovieListCopyWithImpl<_FetchMovieList>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchMovieList&&(identical(other.movieName, movieName) || other.movieName == movieName));
}


@override
int get hashCode => Object.hash(runtimeType,movieName);

@override
String toString() {
  return 'HomeEvent.fetchMovieList(movieName: $movieName)';
}


}

/// @nodoc
abstract mixin class _$FetchMovieListCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory _$FetchMovieListCopyWith(_FetchMovieList value, $Res Function(_FetchMovieList) _then) = __$FetchMovieListCopyWithImpl;
@useResult
$Res call({
 String movieName
});




}
/// @nodoc
class __$FetchMovieListCopyWithImpl<$Res>
    implements _$FetchMovieListCopyWith<$Res> {
  __$FetchMovieListCopyWithImpl(this._self, this._then);

  final _FetchMovieList _self;
  final $Res Function(_FetchMovieList) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? movieName = null,}) {
  return _then(_FetchMovieList(
movieName: null == movieName ? _self.movieName : movieName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HomeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState()';
}


}

/// @nodoc
class $HomeStateCopyWith<$Res>  {
$HomeStateCopyWith(HomeState _, $Res Function(HomeState) __);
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeStateInitial value)?  initial,TResult Function( HomeStateLoading value)?  loading,TResult Function( HomeStateError value)?  error,TResult Function( HomeStateLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeStateInitial() when initial != null:
return initial(_that);case HomeStateLoading() when loading != null:
return loading(_that);case HomeStateError() when error != null:
return error(_that);case HomeStateLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeStateInitial value)  initial,required TResult Function( HomeStateLoading value)  loading,required TResult Function( HomeStateError value)  error,required TResult Function( HomeStateLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case HomeStateInitial():
return initial(_that);case HomeStateLoading():
return loading(_that);case HomeStateError():
return error(_that);case HomeStateLoaded():
return loaded(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeStateInitial value)?  initial,TResult? Function( HomeStateLoading value)?  loading,TResult? Function( HomeStateError value)?  error,TResult? Function( HomeStateLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case HomeStateInitial() when initial != null:
return initial(_that);case HomeStateLoading() when loading != null:
return loading(_that);case HomeStateError() when error != null:
return error(_that);case HomeStateLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String message)?  error,TResult Function( MovieListModel movieList)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeStateInitial() when initial != null:
return initial();case HomeStateLoading() when loading != null:
return loading();case HomeStateError() when error != null:
return error(_that.message);case HomeStateLoaded() when loaded != null:
return loaded(_that.movieList);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String message)  error,required TResult Function( MovieListModel movieList)  loaded,}) {final _that = this;
switch (_that) {
case HomeStateInitial():
return initial();case HomeStateLoading():
return loading();case HomeStateError():
return error(_that.message);case HomeStateLoaded():
return loaded(_that.movieList);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String message)?  error,TResult? Function( MovieListModel movieList)?  loaded,}) {final _that = this;
switch (_that) {
case HomeStateInitial() when initial != null:
return initial();case HomeStateLoading() when loading != null:
return loading();case HomeStateError() when error != null:
return error(_that.message);case HomeStateLoaded() when loaded != null:
return loaded(_that.movieList);case _:
  return null;

}
}

}

/// @nodoc


class HomeStateInitial implements HomeState {
  const HomeStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.initial()';
}


}




/// @nodoc


class HomeStateLoading implements HomeState {
  const HomeStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeState.loading()';
}


}




/// @nodoc


class HomeStateError implements HomeState {
  const HomeStateError({required this.message});
  

 final  String message;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateErrorCopyWith<HomeStateError> get copyWith => _$HomeStateErrorCopyWithImpl<HomeStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStateError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'HomeState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $HomeStateErrorCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory $HomeStateErrorCopyWith(HomeStateError value, $Res Function(HomeStateError) _then) = _$HomeStateErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$HomeStateErrorCopyWithImpl<$Res>
    implements $HomeStateErrorCopyWith<$Res> {
  _$HomeStateErrorCopyWithImpl(this._self, this._then);

  final HomeStateError _self;
  final $Res Function(HomeStateError) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(HomeStateError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class HomeStateLoaded implements HomeState {
  const HomeStateLoaded({required this.movieList});
  

 final  MovieListModel movieList;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateLoadedCopyWith<HomeStateLoaded> get copyWith => _$HomeStateLoadedCopyWithImpl<HomeStateLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStateLoaded&&(identical(other.movieList, movieList) || other.movieList == movieList));
}


@override
int get hashCode => Object.hash(runtimeType,movieList);

@override
String toString() {
  return 'HomeState.loaded(movieList: $movieList)';
}


}

/// @nodoc
abstract mixin class $HomeStateLoadedCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory $HomeStateLoadedCopyWith(HomeStateLoaded value, $Res Function(HomeStateLoaded) _then) = _$HomeStateLoadedCopyWithImpl;
@useResult
$Res call({
 MovieListModel movieList
});




}
/// @nodoc
class _$HomeStateLoadedCopyWithImpl<$Res>
    implements $HomeStateLoadedCopyWith<$Res> {
  _$HomeStateLoadedCopyWithImpl(this._self, this._then);

  final HomeStateLoaded _self;
  final $Res Function(HomeStateLoaded) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? movieList = null,}) {
  return _then(HomeStateLoaded(
movieList: null == movieList ? _self.movieList : movieList // ignore: cast_nullable_to_non_nullable
as MovieListModel,
  ));
}


}

// dart format on
