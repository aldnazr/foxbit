// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rwa_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RwaMarketsState {

 List<RwaMarket> get items; int get page; bool get hasMore; bool get isLoadingMore; bool get loadMoreFailed;
/// Create a copy of RwaMarketsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaMarketsStateCopyWith<RwaMarketsState> get copyWith => _$RwaMarketsStateCopyWithImpl<RwaMarketsState>(this as RwaMarketsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RwaMarketsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaMarketsState&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.loadMoreFailed, _this.loadMoreFailed) || other.loadMoreFailed == _this.loadMoreFailed));
}


@override
int get hashCode {
  final _this = this as RwaMarketsState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.page,_this.hasMore,_this.isLoadingMore,_this.loadMoreFailed);
}

@override
String toString() {
  final _this = this as RwaMarketsState;
  return 'RwaMarketsState(items: ${_this.items}, page: ${_this.page}, hasMore: ${_this.hasMore}, isLoadingMore: ${_this.isLoadingMore}, loadMoreFailed: ${_this.loadMoreFailed})';
}


}

/// @nodoc
abstract mixin class $RwaMarketsStateCopyWith<$Res>  {
  factory $RwaMarketsStateCopyWith(RwaMarketsState value, $Res Function(RwaMarketsState) _then) = _$RwaMarketsStateCopyWithImpl;
@useResult
$Res call({
 List<RwaMarket> items, int page, bool hasMore, bool isLoadingMore, bool loadMoreFailed
});




}
/// @nodoc
class _$RwaMarketsStateCopyWithImpl<$Res>
    implements $RwaMarketsStateCopyWith<$Res> {
  _$RwaMarketsStateCopyWithImpl(this._self, this._then);

  final RwaMarketsState _self;
  final $Res Function(RwaMarketsState) _then;

/// Create a copy of RwaMarketsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? hasMore = null,Object? isLoadingMore = null,Object? loadMoreFailed = null,}) {
  return _then(RwaMarketsState(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<RwaMarket>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadMoreFailed: null == loadMoreFailed ? _self.loadMoreFailed : loadMoreFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RwaMarketsState].
extension RwaMarketsStatePatterns on RwaMarketsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaMarketsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaMarketsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaMarketsState value)  $default,){
final _that = this;
switch (_that) {
case _RwaMarketsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaMarketsState value)?  $default,){
final _that = this;
switch (_that) {
case _RwaMarketsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<RwaMarket> items,  int page,  bool hasMore,  bool isLoadingMore,  bool loadMoreFailed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaMarketsState() when $default != null:
return $default(_that.items,_that.page,_that.hasMore,_that.isLoadingMore,_that.loadMoreFailed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<RwaMarket> items,  int page,  bool hasMore,  bool isLoadingMore,  bool loadMoreFailed)  $default,) {final _that = this;
switch (_that) {
case _RwaMarketsState():
return $default(_that.items,_that.page,_that.hasMore,_that.isLoadingMore,_that.loadMoreFailed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<RwaMarket> items,  int page,  bool hasMore,  bool isLoadingMore,  bool loadMoreFailed)?  $default,) {final _that = this;
switch (_that) {
case _RwaMarketsState() when $default != null:
return $default(_that.items,_that.page,_that.hasMore,_that.isLoadingMore,_that.loadMoreFailed);case _:
  return null;

}
}

}

/// @nodoc


class _RwaMarketsState implements RwaMarketsState {
  const _RwaMarketsState({required  List<RwaMarket> items, required this.page, required this.hasMore, this.isLoadingMore = false, this.loadMoreFailed = false}): _items = items;
  

 final  List<RwaMarket> _items;
@override List<RwaMarket> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int page;
@override final  bool hasMore;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool loadMoreFailed;

/// Create a copy of RwaMarketsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaMarketsStateCopyWith<_RwaMarketsState> get copyWith => __$RwaMarketsStateCopyWithImpl<_RwaMarketsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaMarketsState&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadMoreFailed, loadMoreFailed) || other.loadMoreFailed == loadMoreFailed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,hasMore,isLoadingMore,loadMoreFailed);
}

@override
String toString() {
    return 'RwaMarketsState(items: $items, page: $page, hasMore: $hasMore, isLoadingMore: $isLoadingMore, loadMoreFailed: $loadMoreFailed)';
}


}

/// @nodoc
abstract mixin class _$RwaMarketsStateCopyWith<$Res> implements $RwaMarketsStateCopyWith<$Res> {
  factory _$RwaMarketsStateCopyWith(_RwaMarketsState value, $Res Function(_RwaMarketsState) _then) = __$RwaMarketsStateCopyWithImpl;
@override @useResult
$Res call({
 List<RwaMarket> items, int page, bool hasMore, bool isLoadingMore, bool loadMoreFailed
});




}
/// @nodoc
class __$RwaMarketsStateCopyWithImpl<$Res>
    implements _$RwaMarketsStateCopyWith<$Res> {
  __$RwaMarketsStateCopyWithImpl(this._self, this._then);

  final _RwaMarketsState _self;
  final $Res Function(_RwaMarketsState) _then;

/// Create a copy of RwaMarketsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? hasMore = null,Object? isLoadingMore = null,Object? loadMoreFailed = null,}) {
  return _then(_RwaMarketsState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<RwaMarket>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadMoreFailed: null == loadMoreFailed ? _self.loadMoreFailed : loadMoreFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
