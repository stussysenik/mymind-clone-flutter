// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enrichment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EnrichmentResult {

 String get title; String get summary; List<String> get tags; CardType get type;
/// Create a copy of EnrichmentResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnrichmentResultCopyWith<EnrichmentResult> get copyWith => _$EnrichmentResultCopyWithImpl<EnrichmentResult>(this as EnrichmentResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrichmentResult&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,title,summary,const DeepCollectionEquality().hash(tags),type);

@override
String toString() {
  return 'EnrichmentResult(title: $title, summary: $summary, tags: $tags, type: $type)';
}


}

/// @nodoc
abstract mixin class $EnrichmentResultCopyWith<$Res>  {
  factory $EnrichmentResultCopyWith(EnrichmentResult value, $Res Function(EnrichmentResult) _then) = _$EnrichmentResultCopyWithImpl;
@useResult
$Res call({
 String title, String summary, List<String> tags, CardType type
});




}
/// @nodoc
class _$EnrichmentResultCopyWithImpl<$Res>
    implements $EnrichmentResultCopyWith<$Res> {
  _$EnrichmentResultCopyWithImpl(this._self, this._then);

  final EnrichmentResult _self;
  final $Res Function(EnrichmentResult) _then;

/// Create a copy of EnrichmentResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? summary = null,Object? tags = null,Object? type = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CardType,
  ));
}

}


/// Adds pattern-matching-related methods to [EnrichmentResult].
extension EnrichmentResultPatterns on EnrichmentResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnrichmentResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnrichmentResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnrichmentResult value)  $default,){
final _that = this;
switch (_that) {
case _EnrichmentResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnrichmentResult value)?  $default,){
final _that = this;
switch (_that) {
case _EnrichmentResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String summary,  List<String> tags,  CardType type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnrichmentResult() when $default != null:
return $default(_that.title,_that.summary,_that.tags,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String summary,  List<String> tags,  CardType type)  $default,) {final _that = this;
switch (_that) {
case _EnrichmentResult():
return $default(_that.title,_that.summary,_that.tags,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String summary,  List<String> tags,  CardType type)?  $default,) {final _that = this;
switch (_that) {
case _EnrichmentResult() when $default != null:
return $default(_that.title,_that.summary,_that.tags,_that.type);case _:
  return null;

}
}

}

/// @nodoc


class _EnrichmentResult implements EnrichmentResult {
  const _EnrichmentResult({required this.title, required this.summary, required final  List<String> tags, required this.type}): _tags = tags;
  

@override final  String title;
@override final  String summary;
 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  CardType type;

/// Create a copy of EnrichmentResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnrichmentResultCopyWith<_EnrichmentResult> get copyWith => __$EnrichmentResultCopyWithImpl<_EnrichmentResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnrichmentResult&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,title,summary,const DeepCollectionEquality().hash(_tags),type);

@override
String toString() {
  return 'EnrichmentResult(title: $title, summary: $summary, tags: $tags, type: $type)';
}


}

/// @nodoc
abstract mixin class _$EnrichmentResultCopyWith<$Res> implements $EnrichmentResultCopyWith<$Res> {
  factory _$EnrichmentResultCopyWith(_EnrichmentResult value, $Res Function(_EnrichmentResult) _then) = __$EnrichmentResultCopyWithImpl;
@override @useResult
$Res call({
 String title, String summary, List<String> tags, CardType type
});




}
/// @nodoc
class __$EnrichmentResultCopyWithImpl<$Res>
    implements _$EnrichmentResultCopyWith<$Res> {
  __$EnrichmentResultCopyWithImpl(this._self, this._then);

  final _EnrichmentResult _self;
  final $Res Function(_EnrichmentResult) _then;

/// Create a copy of EnrichmentResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? summary = null,Object? tags = null,Object? type = null,}) {
  return _then(_EnrichmentResult(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CardType,
  ));
}


}

// dart format on
