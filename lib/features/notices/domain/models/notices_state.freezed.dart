// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticesState {

 List<Notice> get notices; NoticeFilter get activeFilter; Set<String> get expandedIds; Set<String> get inFlightIds; bool get isLoading; bool get isRefreshing; bool get isMarkingAllRead; bool get hasError; bool get failNextLoadOnce; bool get failNextSaveOnce;
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&const DeepCollectionEquality().equals(other.expandedIds, expandedIds)&&const DeepCollectionEquality().equals(other.inFlightIds, inFlightIds)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.hasError, hasError) || other.hasError == hasError)&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),activeFilter,const DeepCollectionEquality().hash(expandedIds),const DeepCollectionEquality().hash(inFlightIds),isLoading,isRefreshing,isMarkingAllRead,hasError,failNextLoadOnce,failNextSaveOnce);

@override
String toString() {
  return 'NoticesState(notices: $notices, activeFilter: $activeFilter, expandedIds: $expandedIds, inFlightIds: $inFlightIds, isLoading: $isLoading, isRefreshing: $isRefreshing, isMarkingAllRead: $isMarkingAllRead, hasError: $hasError, failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce)';
}


}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res>  {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter activeFilter, Set<String> expandedIds, Set<String> inFlightIds, bool isLoading, bool isRefreshing, bool isMarkingAllRead, bool hasError, bool failNextLoadOnce, bool failNextSaveOnce
});




}
/// @nodoc
class _$NoticesStateCopyWithImpl<$Res>
    implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._self, this._then);

  final NoticesState _self;
  final $Res Function(NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? activeFilter = null,Object? expandedIds = null,Object? inFlightIds = null,Object? isLoading = null,Object? isRefreshing = null,Object? isMarkingAllRead = null,Object? hasError = null,Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,}) {
  return _then(_self.copyWith(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightIds: null == inFlightIds ? _self.inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,hasError: null == hasError ? _self.hasError : hasError // ignore: cast_nullable_to_non_nullable
as bool,failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticesState].
extension NoticesStatePatterns on NoticesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter activeFilter,  Set<String> expandedIds,  Set<String> inFlightIds,  bool isLoading,  bool isRefreshing,  bool isMarkingAllRead,  bool hasError,  bool failNextLoadOnce,  bool failNextSaveOnce)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.activeFilter,_that.expandedIds,_that.inFlightIds,_that.isLoading,_that.isRefreshing,_that.isMarkingAllRead,_that.hasError,_that.failNextLoadOnce,_that.failNextSaveOnce);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter activeFilter,  Set<String> expandedIds,  Set<String> inFlightIds,  bool isLoading,  bool isRefreshing,  bool isMarkingAllRead,  bool hasError,  bool failNextLoadOnce,  bool failNextSaveOnce)  $default,) {final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that.notices,_that.activeFilter,_that.expandedIds,_that.inFlightIds,_that.isLoading,_that.isRefreshing,_that.isMarkingAllRead,_that.hasError,_that.failNextLoadOnce,_that.failNextSaveOnce);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter activeFilter,  Set<String> expandedIds,  Set<String> inFlightIds,  bool isLoading,  bool isRefreshing,  bool isMarkingAllRead,  bool hasError,  bool failNextLoadOnce,  bool failNextSaveOnce)?  $default,) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.activeFilter,_that.expandedIds,_that.inFlightIds,_that.isLoading,_that.isRefreshing,_that.isMarkingAllRead,_that.hasError,_that.failNextLoadOnce,_that.failNextSaveOnce);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesState extends NoticesState {
  const _NoticesState({this.notices = const [], this.activeFilter = NoticeFilter.all, this.expandedIds = const {}, this.inFlightIds = const {}, this.isLoading = false, this.isRefreshing = false, this.isMarkingAllRead = false, this.hasError = false, this.failNextLoadOnce = false, this.failNextSaveOnce = false}): super._();
  

@override@JsonKey() final  List<Notice> notices;
@override@JsonKey() final  NoticeFilter activeFilter;
@override@JsonKey() final  Set<String> expandedIds;
@override@JsonKey() final  Set<String> inFlightIds;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isRefreshing;
@override@JsonKey() final  bool isMarkingAllRead;
@override@JsonKey() final  bool hasError;
@override@JsonKey() final  bool failNextLoadOnce;
@override@JsonKey() final  bool failNextSaveOnce;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&const DeepCollectionEquality().equals(other.expandedIds, expandedIds)&&const DeepCollectionEquality().equals(other.inFlightIds, inFlightIds)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.hasError, hasError) || other.hasError == hasError)&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),activeFilter,const DeepCollectionEquality().hash(expandedIds),const DeepCollectionEquality().hash(inFlightIds),isLoading,isRefreshing,isMarkingAllRead,hasError,failNextLoadOnce,failNextSaveOnce);

@override
String toString() {
  return 'NoticesState(notices: $notices, activeFilter: $activeFilter, expandedIds: $expandedIds, inFlightIds: $inFlightIds, isLoading: $isLoading, isRefreshing: $isRefreshing, isMarkingAllRead: $isMarkingAllRead, hasError: $hasError, failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce)';
}


}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter activeFilter, Set<String> expandedIds, Set<String> inFlightIds, bool isLoading, bool isRefreshing, bool isMarkingAllRead, bool hasError, bool failNextLoadOnce, bool failNextSaveOnce
});




}
/// @nodoc
class __$NoticesStateCopyWithImpl<$Res>
    implements _$NoticesStateCopyWith<$Res> {
  __$NoticesStateCopyWithImpl(this._self, this._then);

  final _NoticesState _self;
  final $Res Function(_NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? activeFilter = null,Object? expandedIds = null,Object? inFlightIds = null,Object? isLoading = null,Object? isRefreshing = null,Object? isMarkingAllRead = null,Object? hasError = null,Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,}) {
  return _then(_NoticesState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightIds: null == inFlightIds ? _self.inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,hasError: null == hasError ? _self.hasError : hasError // ignore: cast_nullable_to_non_nullable
as bool,failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
