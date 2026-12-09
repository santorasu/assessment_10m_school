// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticesState {

 List<Notice> get notices; NoticeFilter get filter; NoticeCategory? get category; String? get expandedId;/// Ids with an in-flight save; also the double-tap guard.
 Set<String> get pendingIds; bool get markingAll;
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.expandedId, _this.expandedId) || other.expandedId == _this.expandedId)&&const DeepCollectionEquality().equals(other.pendingIds, _this.pendingIds)&&(identical(other.markingAll, _this.markingAll) || other.markingAll == _this.markingAll));
}


@override
int get hashCode {
  final _this = this as NoticesState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.filter,_this.category,_this.expandedId,const DeepCollectionEquality().hash(_this.pendingIds),_this.markingAll);
}

@override
String toString() {
  final _this = this as NoticesState;
  return 'NoticesState(notices: ${_this.notices}, filter: ${_this.filter}, category: ${_this.category}, expandedId: ${_this.expandedId}, pendingIds: ${_this.pendingIds}, markingAll: ${_this.markingAll})';
}


}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res>  {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter filter, NoticeCategory? category, String? expandedId, Set<String> pendingIds, bool markingAll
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
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? filter = null,Object? category = freezed,Object? expandedId = freezed,Object? pendingIds = null,Object? markingAll = null,}) {
  return _then(NoticesState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,pendingIds: null == pendingIds ? _self.pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,markingAll: null == markingAll ? _self.markingAll : markingAll // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? category,  String? expandedId,  Set<String> pendingIds,  bool markingAll)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.filter,_that.category,_that.expandedId,_that.pendingIds,_that.markingAll);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? category,  String? expandedId,  Set<String> pendingIds,  bool markingAll)  $default,) {final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that.notices,_that.filter,_that.category,_that.expandedId,_that.pendingIds,_that.markingAll);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? category,  String? expandedId,  Set<String> pendingIds,  bool markingAll)?  $default,) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.filter,_that.category,_that.expandedId,_that.pendingIds,_that.markingAll);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesState extends NoticesState {
  const _NoticesState({ List<Notice> notices = const <Notice>[], this.filter = NoticeFilter.all, this.category, this.expandedId,  Set<String> pendingIds = const <String>{}, this.markingAll = false}): _notices = notices,_pendingIds = pendingIds,super._();
  

 final  List<Notice> _notices;
@override@JsonKey() List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter filter;
@override final  NoticeCategory? category;
@override final  String? expandedId;
/// Ids with an in-flight save; also the double-tap guard.
 final  Set<String> _pendingIds;
/// Ids with an in-flight save; also the double-tap guard.
@override@JsonKey() Set<String> get pendingIds {
  if (_pendingIds is EqualUnmodifiableSetView) return _pendingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingIds);
}

@override@JsonKey() final  bool markingAll;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesState&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.category, category) || other.category == category)&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId)&&const DeepCollectionEquality().equals(other.pendingIds, _pendingIds)&&(identical(other.markingAll, markingAll) || other.markingAll == markingAll));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),filter,category,expandedId,const DeepCollectionEquality().hash(_pendingIds),markingAll);
}

@override
String toString() {
    return 'NoticesState(notices: $notices, filter: $filter, category: $category, expandedId: $expandedId, pendingIds: $pendingIds, markingAll: $markingAll)';
}


}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter filter, NoticeCategory? category, String? expandedId, Set<String> pendingIds, bool markingAll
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
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? filter = null,Object? category = freezed,Object? expandedId = freezed,Object? pendingIds = null,Object? markingAll = null,}) {
  return _then(_NoticesState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as String?,pendingIds: null == pendingIds ? _self._pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,markingAll: null == markingAll ? _self.markingAll : markingAll // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
