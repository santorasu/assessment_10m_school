// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticeDto {

 String get id; String get category;@JsonKey(name: 'title_en') String get titleEn;@JsonKey(name: 'title_bn') String get titleBn;@JsonKey(name: 'body_en') String get bodyEn;@JsonKey(name: 'body_bn') String get bodyBn;@JsonKey(name: 'published_at') String get publishedAt;@JsonKey(name: 'is_read') bool get isRead;@JsonKey(name: 'attachment_url') String? get attachmentUrl;
/// Create a copy of NoticeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeDtoCopyWith<NoticeDto> get copyWith => _$NoticeDtoCopyWithImpl<NoticeDto>(this as NoticeDto, _$identity);

  /// Serializes this NoticeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.titleEn, _this.titleEn) || other.titleEn == _this.titleEn)&&(identical(other.titleBn, _this.titleBn) || other.titleBn == _this.titleBn)&&(identical(other.bodyEn, _this.bodyEn) || other.bodyEn == _this.bodyEn)&&(identical(other.bodyBn, _this.bodyBn) || other.bodyBn == _this.bodyBn)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead)&&(identical(other.attachmentUrl, _this.attachmentUrl) || other.attachmentUrl == _this.attachmentUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticeDto;
  return Object.hash(runtimeType,_this.id,_this.category,_this.titleEn,_this.titleBn,_this.bodyEn,_this.bodyBn,_this.publishedAt,_this.isRead,_this.attachmentUrl);
}

@override
String toString() {
  final _this = this as NoticeDto;
  return 'NoticeDto(id: ${_this.id}, category: ${_this.category}, titleEn: ${_this.titleEn}, titleBn: ${_this.titleBn}, bodyEn: ${_this.bodyEn}, bodyBn: ${_this.bodyBn}, publishedAt: ${_this.publishedAt}, isRead: ${_this.isRead}, attachmentUrl: ${_this.attachmentUrl})';
}


}

/// @nodoc
abstract mixin class $NoticeDtoCopyWith<$Res>  {
  factory $NoticeDtoCopyWith(NoticeDto value, $Res Function(NoticeDto) _then) = _$NoticeDtoCopyWithImpl;
@useResult
$Res call({
 String id, String category,@JsonKey(name: 'title_en') String titleEn,@JsonKey(name: 'title_bn') String titleBn,@JsonKey(name: 'body_en') String bodyEn,@JsonKey(name: 'body_bn') String bodyBn,@JsonKey(name: 'published_at') String publishedAt,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'attachment_url') String? attachmentUrl
});




}
/// @nodoc
class _$NoticeDtoCopyWithImpl<$Res>
    implements $NoticeDtoCopyWith<$Res> {
  _$NoticeDtoCopyWithImpl(this._self, this._then);

  final NoticeDto _self;
  final $Res Function(NoticeDto) _then;

/// Create a copy of NoticeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? titleEn = null,Object? titleBn = null,Object? bodyEn = null,Object? bodyBn = null,Object? publishedAt = null,Object? isRead = null,Object? attachmentUrl = freezed,}) {
  return _then(NoticeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeDto].
extension NoticeDtoPatterns on NoticeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeDto value)  $default,){
final _that = this;
switch (_that) {
case _NoticeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeDto value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category, @JsonKey(name: 'title_en')  String titleEn, @JsonKey(name: 'title_bn')  String titleBn, @JsonKey(name: 'body_en')  String bodyEn, @JsonKey(name: 'body_bn')  String bodyBn, @JsonKey(name: 'published_at')  String publishedAt, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'attachment_url')  String? attachmentUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeDto() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead,_that.attachmentUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category, @JsonKey(name: 'title_en')  String titleEn, @JsonKey(name: 'title_bn')  String titleBn, @JsonKey(name: 'body_en')  String bodyEn, @JsonKey(name: 'body_bn')  String bodyBn, @JsonKey(name: 'published_at')  String publishedAt, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'attachment_url')  String? attachmentUrl)  $default,) {final _that = this;
switch (_that) {
case _NoticeDto():
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead,_that.attachmentUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category, @JsonKey(name: 'title_en')  String titleEn, @JsonKey(name: 'title_bn')  String titleBn, @JsonKey(name: 'body_en')  String bodyEn, @JsonKey(name: 'body_bn')  String bodyBn, @JsonKey(name: 'published_at')  String publishedAt, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'attachment_url')  String? attachmentUrl)?  $default,) {final _that = this;
switch (_that) {
case _NoticeDto() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead,_that.attachmentUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeDto extends NoticeDto {
  const _NoticeDto({required this.id, required this.category, @JsonKey(name: 'title_en') required this.titleEn, @JsonKey(name: 'title_bn') required this.titleBn, @JsonKey(name: 'body_en') required this.bodyEn, @JsonKey(name: 'body_bn') required this.bodyBn, @JsonKey(name: 'published_at') required this.publishedAt, @JsonKey(name: 'is_read') required this.isRead, @JsonKey(name: 'attachment_url') this.attachmentUrl}): super._();
  factory _NoticeDto.fromJson(Map<String, dynamic> json) => _$NoticeDtoFromJson(json);

@override final  String id;
@override final  String category;
@override@JsonKey(name: 'title_en') final  String titleEn;
@override@JsonKey(name: 'title_bn') final  String titleBn;
@override@JsonKey(name: 'body_en') final  String bodyEn;
@override@JsonKey(name: 'body_bn') final  String bodyBn;
@override@JsonKey(name: 'published_at') final  String publishedAt;
@override@JsonKey(name: 'is_read') final  bool isRead;
@override@JsonKey(name: 'attachment_url') final  String? attachmentUrl;

/// Create a copy of NoticeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeDtoCopyWith<_NoticeDto> get copyWith => __$NoticeDtoCopyWithImpl<_NoticeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.titleBn, titleBn) || other.titleBn == titleBn)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,titleEn,titleBn,bodyEn,bodyBn,publishedAt,isRead,attachmentUrl);
}

@override
String toString() {
    return 'NoticeDto(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, publishedAt: $publishedAt, isRead: $isRead, attachmentUrl: $attachmentUrl)';
}


}

/// @nodoc
abstract mixin class _$NoticeDtoCopyWith<$Res> implements $NoticeDtoCopyWith<$Res> {
  factory _$NoticeDtoCopyWith(_NoticeDto value, $Res Function(_NoticeDto) _then) = __$NoticeDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String category,@JsonKey(name: 'title_en') String titleEn,@JsonKey(name: 'title_bn') String titleBn,@JsonKey(name: 'body_en') String bodyEn,@JsonKey(name: 'body_bn') String bodyBn,@JsonKey(name: 'published_at') String publishedAt,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'attachment_url') String? attachmentUrl
});




}
/// @nodoc
class __$NoticeDtoCopyWithImpl<$Res>
    implements _$NoticeDtoCopyWith<$Res> {
  __$NoticeDtoCopyWithImpl(this._self, this._then);

  final _NoticeDto _self;
  final $Res Function(_NoticeDto) _then;

/// Create a copy of NoticeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? titleEn = null,Object? titleBn = null,Object? bodyEn = null,Object? bodyBn = null,Object? publishedAt = null,Object? isRead = null,Object? attachmentUrl = freezed,}) {
  return _then(_NoticeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
