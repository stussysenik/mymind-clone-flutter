// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Card {

 String get id; CardType get type; String get title; String get body; String? get url; String? get imagePath; List<String> get tags; String get summary; SourceKind get sourceKind; String? get sourceUrl; DateTime get createdAt; DateTime get updatedAt; DateTime? get enrichedAt; EnrichmentStage get enrichmentStage; String? get enrichmentError; DateTime? get titleEditedAt; DateTime? get noteUpdatedAt; DateTime? get archivedAt; DateTime? get deletedAt;
/// Create a copy of Card
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardCopyWith<Card> get copyWith => _$CardCopyWithImpl<Card>(this as Card, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Card&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.url, url) || other.url == url)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.sourceKind, sourceKind) || other.sourceKind == sourceKind)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.enrichedAt, enrichedAt) || other.enrichedAt == enrichedAt)&&(identical(other.enrichmentStage, enrichmentStage) || other.enrichmentStage == enrichmentStage)&&(identical(other.enrichmentError, enrichmentError) || other.enrichmentError == enrichmentError)&&(identical(other.titleEditedAt, titleEditedAt) || other.titleEditedAt == titleEditedAt)&&(identical(other.noteUpdatedAt, noteUpdatedAt) || other.noteUpdatedAt == noteUpdatedAt)&&(identical(other.archivedAt, archivedAt) || other.archivedAt == archivedAt)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,type,title,body,url,imagePath,const DeepCollectionEquality().hash(tags),summary,sourceKind,sourceUrl,createdAt,updatedAt,enrichedAt,enrichmentStage,enrichmentError,titleEditedAt,noteUpdatedAt,archivedAt,deletedAt]);

@override
String toString() {
  return 'Card(id: $id, type: $type, title: $title, body: $body, url: $url, imagePath: $imagePath, tags: $tags, summary: $summary, sourceKind: $sourceKind, sourceUrl: $sourceUrl, createdAt: $createdAt, updatedAt: $updatedAt, enrichedAt: $enrichedAt, enrichmentStage: $enrichmentStage, enrichmentError: $enrichmentError, titleEditedAt: $titleEditedAt, noteUpdatedAt: $noteUpdatedAt, archivedAt: $archivedAt, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class $CardCopyWith<$Res>  {
  factory $CardCopyWith(Card value, $Res Function(Card) _then) = _$CardCopyWithImpl;
@useResult
$Res call({
 String id, CardType type, String title, String body, String? url, String? imagePath, List<String> tags, String summary, SourceKind sourceKind, String? sourceUrl, DateTime createdAt, DateTime updatedAt, DateTime? enrichedAt, EnrichmentStage enrichmentStage, String? enrichmentError, DateTime? titleEditedAt, DateTime? noteUpdatedAt, DateTime? archivedAt, DateTime? deletedAt
});




}
/// @nodoc
class _$CardCopyWithImpl<$Res>
    implements $CardCopyWith<$Res> {
  _$CardCopyWithImpl(this._self, this._then);

  final Card _self;
  final $Res Function(Card) _then;

/// Create a copy of Card
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? body = null,Object? url = freezed,Object? imagePath = freezed,Object? tags = null,Object? summary = null,Object? sourceKind = null,Object? sourceUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? enrichedAt = freezed,Object? enrichmentStage = null,Object? enrichmentError = freezed,Object? titleEditedAt = freezed,Object? noteUpdatedAt = freezed,Object? archivedAt = freezed,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CardType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,sourceKind: null == sourceKind ? _self.sourceKind : sourceKind // ignore: cast_nullable_to_non_nullable
as SourceKind,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,enrichedAt: freezed == enrichedAt ? _self.enrichedAt : enrichedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,enrichmentStage: null == enrichmentStage ? _self.enrichmentStage : enrichmentStage // ignore: cast_nullable_to_non_nullable
as EnrichmentStage,enrichmentError: freezed == enrichmentError ? _self.enrichmentError : enrichmentError // ignore: cast_nullable_to_non_nullable
as String?,titleEditedAt: freezed == titleEditedAt ? _self.titleEditedAt : titleEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,noteUpdatedAt: freezed == noteUpdatedAt ? _self.noteUpdatedAt : noteUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,archivedAt: freezed == archivedAt ? _self.archivedAt : archivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Card].
extension CardPatterns on Card {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Card value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Card() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Card value)  $default,){
final _that = this;
switch (_that) {
case _Card():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Card value)?  $default,){
final _that = this;
switch (_that) {
case _Card() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  CardType type,  String title,  String body,  String? url,  String? imagePath,  List<String> tags,  String summary,  SourceKind sourceKind,  String? sourceUrl,  DateTime createdAt,  DateTime updatedAt,  DateTime? enrichedAt,  EnrichmentStage enrichmentStage,  String? enrichmentError,  DateTime? titleEditedAt,  DateTime? noteUpdatedAt,  DateTime? archivedAt,  DateTime? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Card() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.body,_that.url,_that.imagePath,_that.tags,_that.summary,_that.sourceKind,_that.sourceUrl,_that.createdAt,_that.updatedAt,_that.enrichedAt,_that.enrichmentStage,_that.enrichmentError,_that.titleEditedAt,_that.noteUpdatedAt,_that.archivedAt,_that.deletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  CardType type,  String title,  String body,  String? url,  String? imagePath,  List<String> tags,  String summary,  SourceKind sourceKind,  String? sourceUrl,  DateTime createdAt,  DateTime updatedAt,  DateTime? enrichedAt,  EnrichmentStage enrichmentStage,  String? enrichmentError,  DateTime? titleEditedAt,  DateTime? noteUpdatedAt,  DateTime? archivedAt,  DateTime? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _Card():
return $default(_that.id,_that.type,_that.title,_that.body,_that.url,_that.imagePath,_that.tags,_that.summary,_that.sourceKind,_that.sourceUrl,_that.createdAt,_that.updatedAt,_that.enrichedAt,_that.enrichmentStage,_that.enrichmentError,_that.titleEditedAt,_that.noteUpdatedAt,_that.archivedAt,_that.deletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  CardType type,  String title,  String body,  String? url,  String? imagePath,  List<String> tags,  String summary,  SourceKind sourceKind,  String? sourceUrl,  DateTime createdAt,  DateTime updatedAt,  DateTime? enrichedAt,  EnrichmentStage enrichmentStage,  String? enrichmentError,  DateTime? titleEditedAt,  DateTime? noteUpdatedAt,  DateTime? archivedAt,  DateTime? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _Card() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.body,_that.url,_that.imagePath,_that.tags,_that.summary,_that.sourceKind,_that.sourceUrl,_that.createdAt,_that.updatedAt,_that.enrichedAt,_that.enrichmentStage,_that.enrichmentError,_that.titleEditedAt,_that.noteUpdatedAt,_that.archivedAt,_that.deletedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Card implements Card {
  const _Card({required this.id, required this.type, required this.title, required this.body, this.url, this.imagePath, required final  List<String> tags, required this.summary, required this.sourceKind, this.sourceUrl, required this.createdAt, required this.updatedAt, this.enrichedAt, this.enrichmentStage = EnrichmentStage.pending, this.enrichmentError, this.titleEditedAt, this.noteUpdatedAt, this.archivedAt, this.deletedAt}): _tags = tags;
  

@override final  String id;
@override final  CardType type;
@override final  String title;
@override final  String body;
@override final  String? url;
@override final  String? imagePath;
 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String summary;
@override final  SourceKind sourceKind;
@override final  String? sourceUrl;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  DateTime? enrichedAt;
@override@JsonKey() final  EnrichmentStage enrichmentStage;
@override final  String? enrichmentError;
@override final  DateTime? titleEditedAt;
@override final  DateTime? noteUpdatedAt;
@override final  DateTime? archivedAt;
@override final  DateTime? deletedAt;

/// Create a copy of Card
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardCopyWith<_Card> get copyWith => __$CardCopyWithImpl<_Card>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Card&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.url, url) || other.url == url)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.sourceKind, sourceKind) || other.sourceKind == sourceKind)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.enrichedAt, enrichedAt) || other.enrichedAt == enrichedAt)&&(identical(other.enrichmentStage, enrichmentStage) || other.enrichmentStage == enrichmentStage)&&(identical(other.enrichmentError, enrichmentError) || other.enrichmentError == enrichmentError)&&(identical(other.titleEditedAt, titleEditedAt) || other.titleEditedAt == titleEditedAt)&&(identical(other.noteUpdatedAt, noteUpdatedAt) || other.noteUpdatedAt == noteUpdatedAt)&&(identical(other.archivedAt, archivedAt) || other.archivedAt == archivedAt)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,type,title,body,url,imagePath,const DeepCollectionEquality().hash(_tags),summary,sourceKind,sourceUrl,createdAt,updatedAt,enrichedAt,enrichmentStage,enrichmentError,titleEditedAt,noteUpdatedAt,archivedAt,deletedAt]);

@override
String toString() {
  return 'Card(id: $id, type: $type, title: $title, body: $body, url: $url, imagePath: $imagePath, tags: $tags, summary: $summary, sourceKind: $sourceKind, sourceUrl: $sourceUrl, createdAt: $createdAt, updatedAt: $updatedAt, enrichedAt: $enrichedAt, enrichmentStage: $enrichmentStage, enrichmentError: $enrichmentError, titleEditedAt: $titleEditedAt, noteUpdatedAt: $noteUpdatedAt, archivedAt: $archivedAt, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class _$CardCopyWith<$Res> implements $CardCopyWith<$Res> {
  factory _$CardCopyWith(_Card value, $Res Function(_Card) _then) = __$CardCopyWithImpl;
@override @useResult
$Res call({
 String id, CardType type, String title, String body, String? url, String? imagePath, List<String> tags, String summary, SourceKind sourceKind, String? sourceUrl, DateTime createdAt, DateTime updatedAt, DateTime? enrichedAt, EnrichmentStage enrichmentStage, String? enrichmentError, DateTime? titleEditedAt, DateTime? noteUpdatedAt, DateTime? archivedAt, DateTime? deletedAt
});




}
/// @nodoc
class __$CardCopyWithImpl<$Res>
    implements _$CardCopyWith<$Res> {
  __$CardCopyWithImpl(this._self, this._then);

  final _Card _self;
  final $Res Function(_Card) _then;

/// Create a copy of Card
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? body = null,Object? url = freezed,Object? imagePath = freezed,Object? tags = null,Object? summary = null,Object? sourceKind = null,Object? sourceUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? enrichedAt = freezed,Object? enrichmentStage = null,Object? enrichmentError = freezed,Object? titleEditedAt = freezed,Object? noteUpdatedAt = freezed,Object? archivedAt = freezed,Object? deletedAt = freezed,}) {
  return _then(_Card(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CardType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,sourceKind: null == sourceKind ? _self.sourceKind : sourceKind // ignore: cast_nullable_to_non_nullable
as SourceKind,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,enrichedAt: freezed == enrichedAt ? _self.enrichedAt : enrichedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,enrichmentStage: null == enrichmentStage ? _self.enrichmentStage : enrichmentStage // ignore: cast_nullable_to_non_nullable
as EnrichmentStage,enrichmentError: freezed == enrichmentError ? _self.enrichmentError : enrichmentError // ignore: cast_nullable_to_non_nullable
as String?,titleEditedAt: freezed == titleEditedAt ? _self.titleEditedAt : titleEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,noteUpdatedAt: freezed == noteUpdatedAt ? _self.noteUpdatedAt : noteUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,archivedAt: freezed == archivedAt ? _self.archivedAt : archivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
