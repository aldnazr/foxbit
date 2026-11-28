// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rwa_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RwaSummary {

 String get id; String get symbol; String get name;@JsonKey(name: 'asset_type') String get assetType;
/// Create a copy of RwaSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaSummaryCopyWith<RwaSummary> get copyWith => _$RwaSummaryCopyWithImpl<RwaSummary>(this as RwaSummary, _$identity);

  /// Serializes this RwaSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.assetType, _this.assetType) || other.assetType == _this.assetType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaSummary;
  return Object.hash(runtimeType,_this.id,_this.symbol,_this.name,_this.assetType);
}

@override
String toString() {
  final _this = this as RwaSummary;
  return 'RwaSummary(id: ${_this.id}, symbol: ${_this.symbol}, name: ${_this.name}, assetType: ${_this.assetType})';
}


}

/// @nodoc
abstract mixin class $RwaSummaryCopyWith<$Res>  {
  factory $RwaSummaryCopyWith(RwaSummary value, $Res Function(RwaSummary) _then) = _$RwaSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String symbol, String name,@JsonKey(name: 'asset_type') String assetType
});




}
/// @nodoc
class _$RwaSummaryCopyWithImpl<$Res>
    implements $RwaSummaryCopyWith<$Res> {
  _$RwaSummaryCopyWithImpl(this._self, this._then);

  final RwaSummary _self;
  final $Res Function(RwaSummary) _then;

/// Create a copy of RwaSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? assetType = null,}) {
  return _then(RwaSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RwaSummary].
extension RwaSummaryPatterns on RwaSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaSummary value)  $default,){
final _that = this;
switch (_that) {
case _RwaSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaSummary value)?  $default,){
final _that = this;
switch (_that) {
case _RwaSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String symbol,  String name, @JsonKey(name: 'asset_type')  String assetType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaSummary() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.assetType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String symbol,  String name, @JsonKey(name: 'asset_type')  String assetType)  $default,) {final _that = this;
switch (_that) {
case _RwaSummary():
return $default(_that.id,_that.symbol,_that.name,_that.assetType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String symbol,  String name, @JsonKey(name: 'asset_type')  String assetType)?  $default,) {final _that = this;
switch (_that) {
case _RwaSummary() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.assetType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaSummary implements RwaSummary {
  const _RwaSummary({required this.id, required this.symbol, required this.name, @JsonKey(name: 'asset_type') required this.assetType});
  factory _RwaSummary.fromJson(Map<String, dynamic> json) => _$RwaSummaryFromJson(json);

@override final  String id;
@override final  String symbol;
@override final  String name;
@override@JsonKey(name: 'asset_type') final  String assetType;

/// Create a copy of RwaSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaSummaryCopyWith<_RwaSummary> get copyWith => __$RwaSummaryCopyWithImpl<_RwaSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.assetType, assetType) || other.assetType == assetType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,symbol,name,assetType);
}

@override
String toString() {
    return 'RwaSummary(id: $id, symbol: $symbol, name: $name, assetType: $assetType)';
}


}

/// @nodoc
abstract mixin class _$RwaSummaryCopyWith<$Res> implements $RwaSummaryCopyWith<$Res> {
  factory _$RwaSummaryCopyWith(_RwaSummary value, $Res Function(_RwaSummary) _then) = __$RwaSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String symbol, String name,@JsonKey(name: 'asset_type') String assetType
});




}
/// @nodoc
class __$RwaSummaryCopyWithImpl<$Res>
    implements _$RwaSummaryCopyWith<$Res> {
  __$RwaSummaryCopyWithImpl(this._self, this._then);

  final _RwaSummary _self;
  final $Res Function(_RwaSummary) _then;

/// Create a copy of RwaSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? assetType = null,}) {
  return _then(_RwaSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RwaMarket {

 String get id; String get symbol; String get name;@JsonKey(name: 'asset_type') String get assetType; String get image;@JsonKey(name: 'tokenized_market_data') RwaTokenizedMarketData get tokenizedMarketData;
/// Create a copy of RwaMarket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaMarketCopyWith<RwaMarket> get copyWith => _$RwaMarketCopyWithImpl<RwaMarket>(this as RwaMarket, _$identity);

  /// Serializes this RwaMarket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaMarket;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaMarket&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.assetType, _this.assetType) || other.assetType == _this.assetType)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.tokenizedMarketData, _this.tokenizedMarketData) || other.tokenizedMarketData == _this.tokenizedMarketData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaMarket;
  return Object.hash(runtimeType,_this.id,_this.symbol,_this.name,_this.assetType,_this.image,_this.tokenizedMarketData);
}

@override
String toString() {
  final _this = this as RwaMarket;
  return 'RwaMarket(id: ${_this.id}, symbol: ${_this.symbol}, name: ${_this.name}, assetType: ${_this.assetType}, image: ${_this.image}, tokenizedMarketData: ${_this.tokenizedMarketData})';
}


}

/// @nodoc
abstract mixin class $RwaMarketCopyWith<$Res>  {
  factory $RwaMarketCopyWith(RwaMarket value, $Res Function(RwaMarket) _then) = _$RwaMarketCopyWithImpl;
@useResult
$Res call({
 String id, String symbol, String name,@JsonKey(name: 'asset_type') String assetType, String image,@JsonKey(name: 'tokenized_market_data') RwaTokenizedMarketData tokenizedMarketData
});


$RwaTokenizedMarketDataCopyWith<$Res> get tokenizedMarketData;

}
/// @nodoc
class _$RwaMarketCopyWithImpl<$Res>
    implements $RwaMarketCopyWith<$Res> {
  _$RwaMarketCopyWithImpl(this._self, this._then);

  final RwaMarket _self;
  final $Res Function(RwaMarket) _then;

/// Create a copy of RwaMarket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? assetType = null,Object? image = null,Object? tokenizedMarketData = null,}) {
  return _then(RwaMarket(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,tokenizedMarketData: null == tokenizedMarketData ? _self.tokenizedMarketData : tokenizedMarketData // ignore: cast_nullable_to_non_nullable
as RwaTokenizedMarketData,
  ));
}
/// Create a copy of RwaMarket
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaTokenizedMarketDataCopyWith<$Res> get tokenizedMarketData {
  
  return $RwaTokenizedMarketDataCopyWith<$Res>(_self.tokenizedMarketData, (value) {
    return _then(_self.copyWith(tokenizedMarketData: value));
  });
}
}


/// Adds pattern-matching-related methods to [RwaMarket].
extension RwaMarketPatterns on RwaMarket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaMarket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaMarket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaMarket value)  $default,){
final _that = this;
switch (_that) {
case _RwaMarket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaMarket value)?  $default,){
final _that = this;
switch (_that) {
case _RwaMarket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String symbol,  String name, @JsonKey(name: 'asset_type')  String assetType,  String image, @JsonKey(name: 'tokenized_market_data')  RwaTokenizedMarketData tokenizedMarketData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaMarket() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.assetType,_that.image,_that.tokenizedMarketData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String symbol,  String name, @JsonKey(name: 'asset_type')  String assetType,  String image, @JsonKey(name: 'tokenized_market_data')  RwaTokenizedMarketData tokenizedMarketData)  $default,) {final _that = this;
switch (_that) {
case _RwaMarket():
return $default(_that.id,_that.symbol,_that.name,_that.assetType,_that.image,_that.tokenizedMarketData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String symbol,  String name, @JsonKey(name: 'asset_type')  String assetType,  String image, @JsonKey(name: 'tokenized_market_data')  RwaTokenizedMarketData tokenizedMarketData)?  $default,) {final _that = this;
switch (_that) {
case _RwaMarket() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.assetType,_that.image,_that.tokenizedMarketData);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaMarket implements RwaMarket {
  const _RwaMarket({required this.id, required this.symbol, required this.name, @JsonKey(name: 'asset_type') required this.assetType, required this.image, @JsonKey(name: 'tokenized_market_data') required this.tokenizedMarketData});
  factory _RwaMarket.fromJson(Map<String, dynamic> json) => _$RwaMarketFromJson(json);

@override final  String id;
@override final  String symbol;
@override final  String name;
@override@JsonKey(name: 'asset_type') final  String assetType;
@override final  String image;
@override@JsonKey(name: 'tokenized_market_data') final  RwaTokenizedMarketData tokenizedMarketData;

/// Create a copy of RwaMarket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaMarketCopyWith<_RwaMarket> get copyWith => __$RwaMarketCopyWithImpl<_RwaMarket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaMarketToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaMarket&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.assetType, assetType) || other.assetType == assetType)&&(identical(other.image, image) || other.image == image)&&(identical(other.tokenizedMarketData, tokenizedMarketData) || other.tokenizedMarketData == tokenizedMarketData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,symbol,name,assetType,image,tokenizedMarketData);
}

@override
String toString() {
    return 'RwaMarket(id: $id, symbol: $symbol, name: $name, assetType: $assetType, image: $image, tokenizedMarketData: $tokenizedMarketData)';
}


}

/// @nodoc
abstract mixin class _$RwaMarketCopyWith<$Res> implements $RwaMarketCopyWith<$Res> {
  factory _$RwaMarketCopyWith(_RwaMarket value, $Res Function(_RwaMarket) _then) = __$RwaMarketCopyWithImpl;
@override @useResult
$Res call({
 String id, String symbol, String name,@JsonKey(name: 'asset_type') String assetType, String image,@JsonKey(name: 'tokenized_market_data') RwaTokenizedMarketData tokenizedMarketData
});


@override $RwaTokenizedMarketDataCopyWith<$Res> get tokenizedMarketData;

}
/// @nodoc
class __$RwaMarketCopyWithImpl<$Res>
    implements _$RwaMarketCopyWith<$Res> {
  __$RwaMarketCopyWithImpl(this._self, this._then);

  final _RwaMarket _self;
  final $Res Function(_RwaMarket) _then;

/// Create a copy of RwaMarket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? assetType = null,Object? image = null,Object? tokenizedMarketData = null,}) {
  return _then(_RwaMarket(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,tokenizedMarketData: null == tokenizedMarketData ? _self.tokenizedMarketData : tokenizedMarketData // ignore: cast_nullable_to_non_nullable
as RwaTokenizedMarketData,
  ));
}

/// Create a copy of RwaMarket
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaTokenizedMarketDataCopyWith<$Res> get tokenizedMarketData {
  
  return $RwaTokenizedMarketDataCopyWith<$Res>(_self.tokenizedMarketData, (value) {
    return _then(_self.copyWith(tokenizedMarketData: value));
  });
}
}


/// @nodoc
mixin _$RwaDetail {

 String get id; String get symbol; String get name;@JsonKey(name: 'asset_type') String get assetType; RwaImage get image;@JsonKey(name: 'web_slug') String get webSlug; List<RwaToken>? get tokens;@JsonKey(name: 'tokenized_market_data') RwaTokenizedMarketData? get tokenizedMarketData;@JsonKey(name: 'perps_market_data') RwaPerpsMarketData? get perpsMarketData;@JsonKey(name: 'last_updated') DateTime get lastUpdated;
/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaDetailCopyWith<RwaDetail> get copyWith => _$RwaDetailCopyWithImpl<RwaDetail>(this as RwaDetail, _$identity);

  /// Serializes this RwaDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.assetType, _this.assetType) || other.assetType == _this.assetType)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.webSlug, _this.webSlug) || other.webSlug == _this.webSlug)&&const DeepCollectionEquality().equals(other.tokens, _this.tokens)&&(identical(other.tokenizedMarketData, _this.tokenizedMarketData) || other.tokenizedMarketData == _this.tokenizedMarketData)&&(identical(other.perpsMarketData, _this.perpsMarketData) || other.perpsMarketData == _this.perpsMarketData)&&(identical(other.lastUpdated, _this.lastUpdated) || other.lastUpdated == _this.lastUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaDetail;
  return Object.hash(runtimeType,_this.id,_this.symbol,_this.name,_this.assetType,_this.image,_this.webSlug,const DeepCollectionEquality().hash(_this.tokens),_this.tokenizedMarketData,_this.perpsMarketData,_this.lastUpdated);
}

@override
String toString() {
  final _this = this as RwaDetail;
  return 'RwaDetail(id: ${_this.id}, symbol: ${_this.symbol}, name: ${_this.name}, assetType: ${_this.assetType}, image: ${_this.image}, webSlug: ${_this.webSlug}, tokens: ${_this.tokens}, tokenizedMarketData: ${_this.tokenizedMarketData}, perpsMarketData: ${_this.perpsMarketData}, lastUpdated: ${_this.lastUpdated})';
}


}

/// @nodoc
abstract mixin class $RwaDetailCopyWith<$Res>  {
  factory $RwaDetailCopyWith(RwaDetail value, $Res Function(RwaDetail) _then) = _$RwaDetailCopyWithImpl;
@useResult
$Res call({
 String id, String symbol, String name,@JsonKey(name: 'asset_type') String assetType, RwaImage image,@JsonKey(name: 'web_slug') String webSlug, List<RwaToken>? tokens,@JsonKey(name: 'tokenized_market_data') RwaTokenizedMarketData? tokenizedMarketData,@JsonKey(name: 'perps_market_data') RwaPerpsMarketData? perpsMarketData,@JsonKey(name: 'last_updated') DateTime lastUpdated
});


$RwaImageCopyWith<$Res> get image;$RwaTokenizedMarketDataCopyWith<$Res>? get tokenizedMarketData;$RwaPerpsMarketDataCopyWith<$Res>? get perpsMarketData;

}
/// @nodoc
class _$RwaDetailCopyWithImpl<$Res>
    implements $RwaDetailCopyWith<$Res> {
  _$RwaDetailCopyWithImpl(this._self, this._then);

  final RwaDetail _self;
  final $Res Function(RwaDetail) _then;

/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? assetType = null,Object? image = null,Object? webSlug = null,Object? tokens = freezed,Object? tokenizedMarketData = freezed,Object? perpsMarketData = freezed,Object? lastUpdated = null,}) {
  return _then(RwaDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as RwaImage,webSlug: null == webSlug ? _self.webSlug : webSlug // ignore: cast_nullable_to_non_nullable
as String,tokens: freezed == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as List<RwaToken>?,tokenizedMarketData: freezed == tokenizedMarketData ? _self.tokenizedMarketData : tokenizedMarketData // ignore: cast_nullable_to_non_nullable
as RwaTokenizedMarketData?,perpsMarketData: freezed == perpsMarketData ? _self.perpsMarketData : perpsMarketData // ignore: cast_nullable_to_non_nullable
as RwaPerpsMarketData?,lastUpdated: null == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaImageCopyWith<$Res> get image {
  
  return $RwaImageCopyWith<$Res>(_self.image, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaTokenizedMarketDataCopyWith<$Res>? get tokenizedMarketData {
    if (_self.tokenizedMarketData == null) {
    return null;
  }

  return $RwaTokenizedMarketDataCopyWith<$Res>(_self.tokenizedMarketData!, (value) {
    return _then(_self.copyWith(tokenizedMarketData: value));
  });
}/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaPerpsMarketDataCopyWith<$Res>? get perpsMarketData {
    if (_self.perpsMarketData == null) {
    return null;
  }

  return $RwaPerpsMarketDataCopyWith<$Res>(_self.perpsMarketData!, (value) {
    return _then(_self.copyWith(perpsMarketData: value));
  });
}
}


/// Adds pattern-matching-related methods to [RwaDetail].
extension RwaDetailPatterns on RwaDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaDetail value)  $default,){
final _that = this;
switch (_that) {
case _RwaDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaDetail value)?  $default,){
final _that = this;
switch (_that) {
case _RwaDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String symbol,  String name, @JsonKey(name: 'asset_type')  String assetType,  RwaImage image, @JsonKey(name: 'web_slug')  String webSlug,  List<RwaToken>? tokens, @JsonKey(name: 'tokenized_market_data')  RwaTokenizedMarketData? tokenizedMarketData, @JsonKey(name: 'perps_market_data')  RwaPerpsMarketData? perpsMarketData, @JsonKey(name: 'last_updated')  DateTime lastUpdated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaDetail() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.assetType,_that.image,_that.webSlug,_that.tokens,_that.tokenizedMarketData,_that.perpsMarketData,_that.lastUpdated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String symbol,  String name, @JsonKey(name: 'asset_type')  String assetType,  RwaImage image, @JsonKey(name: 'web_slug')  String webSlug,  List<RwaToken>? tokens, @JsonKey(name: 'tokenized_market_data')  RwaTokenizedMarketData? tokenizedMarketData, @JsonKey(name: 'perps_market_data')  RwaPerpsMarketData? perpsMarketData, @JsonKey(name: 'last_updated')  DateTime lastUpdated)  $default,) {final _that = this;
switch (_that) {
case _RwaDetail():
return $default(_that.id,_that.symbol,_that.name,_that.assetType,_that.image,_that.webSlug,_that.tokens,_that.tokenizedMarketData,_that.perpsMarketData,_that.lastUpdated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String symbol,  String name, @JsonKey(name: 'asset_type')  String assetType,  RwaImage image, @JsonKey(name: 'web_slug')  String webSlug,  List<RwaToken>? tokens, @JsonKey(name: 'tokenized_market_data')  RwaTokenizedMarketData? tokenizedMarketData, @JsonKey(name: 'perps_market_data')  RwaPerpsMarketData? perpsMarketData, @JsonKey(name: 'last_updated')  DateTime lastUpdated)?  $default,) {final _that = this;
switch (_that) {
case _RwaDetail() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.assetType,_that.image,_that.webSlug,_that.tokens,_that.tokenizedMarketData,_that.perpsMarketData,_that.lastUpdated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaDetail implements RwaDetail {
  const _RwaDetail({required this.id, required this.symbol, required this.name, @JsonKey(name: 'asset_type') required this.assetType, required this.image, @JsonKey(name: 'web_slug') required this.webSlug,  List<RwaToken>? tokens, @JsonKey(name: 'tokenized_market_data') this.tokenizedMarketData, @JsonKey(name: 'perps_market_data') this.perpsMarketData, @JsonKey(name: 'last_updated') required this.lastUpdated}): _tokens = tokens;
  factory _RwaDetail.fromJson(Map<String, dynamic> json) => _$RwaDetailFromJson(json);

@override final  String id;
@override final  String symbol;
@override final  String name;
@override@JsonKey(name: 'asset_type') final  String assetType;
@override final  RwaImage image;
@override@JsonKey(name: 'web_slug') final  String webSlug;
 final  List<RwaToken>? _tokens;
@override List<RwaToken>? get tokens {
  final value = _tokens;
  if (value == null) return null;
  if (_tokens is EqualUnmodifiableListView) return _tokens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'tokenized_market_data') final  RwaTokenizedMarketData? tokenizedMarketData;
@override@JsonKey(name: 'perps_market_data') final  RwaPerpsMarketData? perpsMarketData;
@override@JsonKey(name: 'last_updated') final  DateTime lastUpdated;

/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaDetailCopyWith<_RwaDetail> get copyWith => __$RwaDetailCopyWithImpl<_RwaDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.assetType, assetType) || other.assetType == assetType)&&(identical(other.image, image) || other.image == image)&&(identical(other.webSlug, webSlug) || other.webSlug == webSlug)&&const DeepCollectionEquality().equals(other.tokens, _tokens)&&(identical(other.tokenizedMarketData, tokenizedMarketData) || other.tokenizedMarketData == tokenizedMarketData)&&(identical(other.perpsMarketData, perpsMarketData) || other.perpsMarketData == perpsMarketData)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,symbol,name,assetType,image,webSlug,const DeepCollectionEquality().hash(_tokens),tokenizedMarketData,perpsMarketData,lastUpdated);
}

@override
String toString() {
    return 'RwaDetail(id: $id, symbol: $symbol, name: $name, assetType: $assetType, image: $image, webSlug: $webSlug, tokens: $tokens, tokenizedMarketData: $tokenizedMarketData, perpsMarketData: $perpsMarketData, lastUpdated: $lastUpdated)';
}


}

/// @nodoc
abstract mixin class _$RwaDetailCopyWith<$Res> implements $RwaDetailCopyWith<$Res> {
  factory _$RwaDetailCopyWith(_RwaDetail value, $Res Function(_RwaDetail) _then) = __$RwaDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String symbol, String name,@JsonKey(name: 'asset_type') String assetType, RwaImage image,@JsonKey(name: 'web_slug') String webSlug, List<RwaToken>? tokens,@JsonKey(name: 'tokenized_market_data') RwaTokenizedMarketData? tokenizedMarketData,@JsonKey(name: 'perps_market_data') RwaPerpsMarketData? perpsMarketData,@JsonKey(name: 'last_updated') DateTime lastUpdated
});


@override $RwaImageCopyWith<$Res> get image;@override $RwaTokenizedMarketDataCopyWith<$Res>? get tokenizedMarketData;@override $RwaPerpsMarketDataCopyWith<$Res>? get perpsMarketData;

}
/// @nodoc
class __$RwaDetailCopyWithImpl<$Res>
    implements _$RwaDetailCopyWith<$Res> {
  __$RwaDetailCopyWithImpl(this._self, this._then);

  final _RwaDetail _self;
  final $Res Function(_RwaDetail) _then;

/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? assetType = null,Object? image = null,Object? webSlug = null,Object? tokens = freezed,Object? tokenizedMarketData = freezed,Object? perpsMarketData = freezed,Object? lastUpdated = null,}) {
  return _then(_RwaDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,assetType: null == assetType ? _self.assetType : assetType // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as RwaImage,webSlug: null == webSlug ? _self.webSlug : webSlug // ignore: cast_nullable_to_non_nullable
as String,tokens: freezed == tokens ? _self._tokens : tokens // ignore: cast_nullable_to_non_nullable
as List<RwaToken>?,tokenizedMarketData: freezed == tokenizedMarketData ? _self.tokenizedMarketData : tokenizedMarketData // ignore: cast_nullable_to_non_nullable
as RwaTokenizedMarketData?,perpsMarketData: freezed == perpsMarketData ? _self.perpsMarketData : perpsMarketData // ignore: cast_nullable_to_non_nullable
as RwaPerpsMarketData?,lastUpdated: null == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaImageCopyWith<$Res> get image {
  
  return $RwaImageCopyWith<$Res>(_self.image, (value) {
    return _then(_self.copyWith(image: value));
  });
}/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaTokenizedMarketDataCopyWith<$Res>? get tokenizedMarketData {
    if (_self.tokenizedMarketData == null) {
    return null;
  }

  return $RwaTokenizedMarketDataCopyWith<$Res>(_self.tokenizedMarketData!, (value) {
    return _then(_self.copyWith(tokenizedMarketData: value));
  });
}/// Create a copy of RwaDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaPerpsMarketDataCopyWith<$Res>? get perpsMarketData {
    if (_self.perpsMarketData == null) {
    return null;
  }

  return $RwaPerpsMarketDataCopyWith<$Res>(_self.perpsMarketData!, (value) {
    return _then(_self.copyWith(perpsMarketData: value));
  });
}
}


/// @nodoc
mixin _$RwaIssuerSummary {

 String get id; String get name;
/// Create a copy of RwaIssuerSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaIssuerSummaryCopyWith<RwaIssuerSummary> get copyWith => _$RwaIssuerSummaryCopyWithImpl<RwaIssuerSummary>(this as RwaIssuerSummary, _$identity);

  /// Serializes this RwaIssuerSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaIssuerSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaIssuerSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaIssuerSummary;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as RwaIssuerSummary;
  return 'RwaIssuerSummary(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $RwaIssuerSummaryCopyWith<$Res>  {
  factory $RwaIssuerSummaryCopyWith(RwaIssuerSummary value, $Res Function(RwaIssuerSummary) _then) = _$RwaIssuerSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$RwaIssuerSummaryCopyWithImpl<$Res>
    implements $RwaIssuerSummaryCopyWith<$Res> {
  _$RwaIssuerSummaryCopyWithImpl(this._self, this._then);

  final RwaIssuerSummary _self;
  final $Res Function(RwaIssuerSummary) _then;

/// Create a copy of RwaIssuerSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(RwaIssuerSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RwaIssuerSummary].
extension RwaIssuerSummaryPatterns on RwaIssuerSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaIssuerSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaIssuerSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaIssuerSummary value)  $default,){
final _that = this;
switch (_that) {
case _RwaIssuerSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaIssuerSummary value)?  $default,){
final _that = this;
switch (_that) {
case _RwaIssuerSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaIssuerSummary() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _RwaIssuerSummary():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _RwaIssuerSummary() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaIssuerSummary implements RwaIssuerSummary {
  const _RwaIssuerSummary({required this.id, required this.name});
  factory _RwaIssuerSummary.fromJson(Map<String, dynamic> json) => _$RwaIssuerSummaryFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of RwaIssuerSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaIssuerSummaryCopyWith<_RwaIssuerSummary> get copyWith => __$RwaIssuerSummaryCopyWithImpl<_RwaIssuerSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaIssuerSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaIssuerSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'RwaIssuerSummary(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$RwaIssuerSummaryCopyWith<$Res> implements $RwaIssuerSummaryCopyWith<$Res> {
  factory _$RwaIssuerSummaryCopyWith(_RwaIssuerSummary value, $Res Function(_RwaIssuerSummary) _then) = __$RwaIssuerSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$RwaIssuerSummaryCopyWithImpl<$Res>
    implements _$RwaIssuerSummaryCopyWith<$Res> {
  __$RwaIssuerSummaryCopyWithImpl(this._self, this._then);

  final _RwaIssuerSummary _self;
  final $Res Function(_RwaIssuerSummary) _then;

/// Create a copy of RwaIssuerSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_RwaIssuerSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RwaIssuerDetail {

 String get id; String get name;@JsonKey(name: 'market_cap') double? get marketCap;@JsonKey(name: 'market_cap_change_24h') double? get marketCapChange24h;@JsonKey(name: 'volume_24h') double? get volume24h; RwaImage? get image; List<RwaToken>? get tokens;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of RwaIssuerDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaIssuerDetailCopyWith<RwaIssuerDetail> get copyWith => _$RwaIssuerDetailCopyWithImpl<RwaIssuerDetail>(this as RwaIssuerDetail, _$identity);

  /// Serializes this RwaIssuerDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaIssuerDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaIssuerDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.marketCap, _this.marketCap) || other.marketCap == _this.marketCap)&&(identical(other.marketCapChange24h, _this.marketCapChange24h) || other.marketCapChange24h == _this.marketCapChange24h)&&(identical(other.volume24h, _this.volume24h) || other.volume24h == _this.volume24h)&&(identical(other.image, _this.image) || other.image == _this.image)&&const DeepCollectionEquality().equals(other.tokens, _this.tokens)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaIssuerDetail;
  return Object.hash(runtimeType,_this.id,_this.name,_this.marketCap,_this.marketCapChange24h,_this.volume24h,_this.image,const DeepCollectionEquality().hash(_this.tokens),_this.updatedAt);
}

@override
String toString() {
  final _this = this as RwaIssuerDetail;
  return 'RwaIssuerDetail(id: ${_this.id}, name: ${_this.name}, marketCap: ${_this.marketCap}, marketCapChange24h: ${_this.marketCapChange24h}, volume24h: ${_this.volume24h}, image: ${_this.image}, tokens: ${_this.tokens}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $RwaIssuerDetailCopyWith<$Res>  {
  factory $RwaIssuerDetailCopyWith(RwaIssuerDetail value, $Res Function(RwaIssuerDetail) _then) = _$RwaIssuerDetailCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'market_cap') double? marketCap,@JsonKey(name: 'market_cap_change_24h') double? marketCapChange24h,@JsonKey(name: 'volume_24h') double? volume24h, RwaImage? image, List<RwaToken>? tokens,@JsonKey(name: 'updated_at') DateTime updatedAt
});


$RwaImageCopyWith<$Res>? get image;

}
/// @nodoc
class _$RwaIssuerDetailCopyWithImpl<$Res>
    implements $RwaIssuerDetailCopyWith<$Res> {
  _$RwaIssuerDetailCopyWithImpl(this._self, this._then);

  final RwaIssuerDetail _self;
  final $Res Function(RwaIssuerDetail) _then;

/// Create a copy of RwaIssuerDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? marketCap = freezed,Object? marketCapChange24h = freezed,Object? volume24h = freezed,Object? image = freezed,Object? tokens = freezed,Object? updatedAt = null,}) {
  return _then(RwaIssuerDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,marketCap: freezed == marketCap ? _self.marketCap : marketCap // ignore: cast_nullable_to_non_nullable
as double?,marketCapChange24h: freezed == marketCapChange24h ? _self.marketCapChange24h : marketCapChange24h // ignore: cast_nullable_to_non_nullable
as double?,volume24h: freezed == volume24h ? _self.volume24h : volume24h // ignore: cast_nullable_to_non_nullable
as double?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as RwaImage?,tokens: freezed == tokens ? _self.tokens : tokens // ignore: cast_nullable_to_non_nullable
as List<RwaToken>?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of RwaIssuerDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaImageCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $RwaImageCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}
}


/// Adds pattern-matching-related methods to [RwaIssuerDetail].
extension RwaIssuerDetailPatterns on RwaIssuerDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaIssuerDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaIssuerDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaIssuerDetail value)  $default,){
final _that = this;
switch (_that) {
case _RwaIssuerDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaIssuerDetail value)?  $default,){
final _that = this;
switch (_that) {
case _RwaIssuerDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'market_cap')  double? marketCap, @JsonKey(name: 'market_cap_change_24h')  double? marketCapChange24h, @JsonKey(name: 'volume_24h')  double? volume24h,  RwaImage? image,  List<RwaToken>? tokens, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaIssuerDetail() when $default != null:
return $default(_that.id,_that.name,_that.marketCap,_that.marketCapChange24h,_that.volume24h,_that.image,_that.tokens,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'market_cap')  double? marketCap, @JsonKey(name: 'market_cap_change_24h')  double? marketCapChange24h, @JsonKey(name: 'volume_24h')  double? volume24h,  RwaImage? image,  List<RwaToken>? tokens, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _RwaIssuerDetail():
return $default(_that.id,_that.name,_that.marketCap,_that.marketCapChange24h,_that.volume24h,_that.image,_that.tokens,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'market_cap')  double? marketCap, @JsonKey(name: 'market_cap_change_24h')  double? marketCapChange24h, @JsonKey(name: 'volume_24h')  double? volume24h,  RwaImage? image,  List<RwaToken>? tokens, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _RwaIssuerDetail() when $default != null:
return $default(_that.id,_that.name,_that.marketCap,_that.marketCapChange24h,_that.volume24h,_that.image,_that.tokens,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaIssuerDetail implements RwaIssuerDetail {
  const _RwaIssuerDetail({required this.id, required this.name, @JsonKey(name: 'market_cap') this.marketCap, @JsonKey(name: 'market_cap_change_24h') this.marketCapChange24h, @JsonKey(name: 'volume_24h') this.volume24h, this.image,  List<RwaToken>? tokens, @JsonKey(name: 'updated_at') required this.updatedAt}): _tokens = tokens;
  factory _RwaIssuerDetail.fromJson(Map<String, dynamic> json) => _$RwaIssuerDetailFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'market_cap') final  double? marketCap;
@override@JsonKey(name: 'market_cap_change_24h') final  double? marketCapChange24h;
@override@JsonKey(name: 'volume_24h') final  double? volume24h;
@override final  RwaImage? image;
 final  List<RwaToken>? _tokens;
@override List<RwaToken>? get tokens {
  final value = _tokens;
  if (value == null) return null;
  if (_tokens is EqualUnmodifiableListView) return _tokens;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of RwaIssuerDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaIssuerDetailCopyWith<_RwaIssuerDetail> get copyWith => __$RwaIssuerDetailCopyWithImpl<_RwaIssuerDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaIssuerDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaIssuerDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.marketCap, marketCap) || other.marketCap == marketCap)&&(identical(other.marketCapChange24h, marketCapChange24h) || other.marketCapChange24h == marketCapChange24h)&&(identical(other.volume24h, volume24h) || other.volume24h == volume24h)&&(identical(other.image, image) || other.image == image)&&const DeepCollectionEquality().equals(other.tokens, _tokens)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,marketCap,marketCapChange24h,volume24h,image,const DeepCollectionEquality().hash(_tokens),updatedAt);
}

@override
String toString() {
    return 'RwaIssuerDetail(id: $id, name: $name, marketCap: $marketCap, marketCapChange24h: $marketCapChange24h, volume24h: $volume24h, image: $image, tokens: $tokens, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$RwaIssuerDetailCopyWith<$Res> implements $RwaIssuerDetailCopyWith<$Res> {
  factory _$RwaIssuerDetailCopyWith(_RwaIssuerDetail value, $Res Function(_RwaIssuerDetail) _then) = __$RwaIssuerDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'market_cap') double? marketCap,@JsonKey(name: 'market_cap_change_24h') double? marketCapChange24h,@JsonKey(name: 'volume_24h') double? volume24h, RwaImage? image, List<RwaToken>? tokens,@JsonKey(name: 'updated_at') DateTime updatedAt
});


@override $RwaImageCopyWith<$Res>? get image;

}
/// @nodoc
class __$RwaIssuerDetailCopyWithImpl<$Res>
    implements _$RwaIssuerDetailCopyWith<$Res> {
  __$RwaIssuerDetailCopyWithImpl(this._self, this._then);

  final _RwaIssuerDetail _self;
  final $Res Function(_RwaIssuerDetail) _then;

/// Create a copy of RwaIssuerDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? marketCap = freezed,Object? marketCapChange24h = freezed,Object? volume24h = freezed,Object? image = freezed,Object? tokens = freezed,Object? updatedAt = null,}) {
  return _then(_RwaIssuerDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,marketCap: freezed == marketCap ? _self.marketCap : marketCap // ignore: cast_nullable_to_non_nullable
as double?,marketCapChange24h: freezed == marketCapChange24h ? _self.marketCapChange24h : marketCapChange24h // ignore: cast_nullable_to_non_nullable
as double?,volume24h: freezed == volume24h ? _self.volume24h : volume24h // ignore: cast_nullable_to_non_nullable
as double?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as RwaImage?,tokens: freezed == tokens ? _self._tokens : tokens // ignore: cast_nullable_to_non_nullable
as List<RwaToken>?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of RwaIssuerDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaImageCopyWith<$Res>? get image {
    if (_self.image == null) {
    return null;
  }

  return $RwaImageCopyWith<$Res>(_self.image!, (value) {
    return _then(_self.copyWith(image: value));
  });
}
}


/// @nodoc
mixin _$RwaImage {

 String get thumb; String get small; String get large;
/// Create a copy of RwaImage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaImageCopyWith<RwaImage> get copyWith => _$RwaImageCopyWithImpl<RwaImage>(this as RwaImage, _$identity);

  /// Serializes this RwaImage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaImage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaImage&&(identical(other.thumb, _this.thumb) || other.thumb == _this.thumb)&&(identical(other.small, _this.small) || other.small == _this.small)&&(identical(other.large, _this.large) || other.large == _this.large));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaImage;
  return Object.hash(runtimeType,_this.thumb,_this.small,_this.large);
}

@override
String toString() {
  final _this = this as RwaImage;
  return 'RwaImage(thumb: ${_this.thumb}, small: ${_this.small}, large: ${_this.large})';
}


}

/// @nodoc
abstract mixin class $RwaImageCopyWith<$Res>  {
  factory $RwaImageCopyWith(RwaImage value, $Res Function(RwaImage) _then) = _$RwaImageCopyWithImpl;
@useResult
$Res call({
 String thumb, String small, String large
});




}
/// @nodoc
class _$RwaImageCopyWithImpl<$Res>
    implements $RwaImageCopyWith<$Res> {
  _$RwaImageCopyWithImpl(this._self, this._then);

  final RwaImage _self;
  final $Res Function(RwaImage) _then;

/// Create a copy of RwaImage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? thumb = null,Object? small = null,Object? large = null,}) {
  return _then(RwaImage(
thumb: null == thumb ? _self.thumb : thumb // ignore: cast_nullable_to_non_nullable
as String,small: null == small ? _self.small : small // ignore: cast_nullable_to_non_nullable
as String,large: null == large ? _self.large : large // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RwaImage].
extension RwaImagePatterns on RwaImage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaImage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaImage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaImage value)  $default,){
final _that = this;
switch (_that) {
case _RwaImage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaImage value)?  $default,){
final _that = this;
switch (_that) {
case _RwaImage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String thumb,  String small,  String large)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaImage() when $default != null:
return $default(_that.thumb,_that.small,_that.large);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String thumb,  String small,  String large)  $default,) {final _that = this;
switch (_that) {
case _RwaImage():
return $default(_that.thumb,_that.small,_that.large);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String thumb,  String small,  String large)?  $default,) {final _that = this;
switch (_that) {
case _RwaImage() when $default != null:
return $default(_that.thumb,_that.small,_that.large);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaImage implements RwaImage {
  const _RwaImage({required this.thumb, required this.small, required this.large});
  factory _RwaImage.fromJson(Map<String, dynamic> json) => _$RwaImageFromJson(json);

@override final  String thumb;
@override final  String small;
@override final  String large;

/// Create a copy of RwaImage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaImageCopyWith<_RwaImage> get copyWith => __$RwaImageCopyWithImpl<_RwaImage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaImageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaImage&&(identical(other.thumb, thumb) || other.thumb == thumb)&&(identical(other.small, small) || other.small == small)&&(identical(other.large, large) || other.large == large));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,thumb,small,large);
}

@override
String toString() {
    return 'RwaImage(thumb: $thumb, small: $small, large: $large)';
}


}

/// @nodoc
abstract mixin class _$RwaImageCopyWith<$Res> implements $RwaImageCopyWith<$Res> {
  factory _$RwaImageCopyWith(_RwaImage value, $Res Function(_RwaImage) _then) = __$RwaImageCopyWithImpl;
@override @useResult
$Res call({
 String thumb, String small, String large
});




}
/// @nodoc
class __$RwaImageCopyWithImpl<$Res>
    implements _$RwaImageCopyWith<$Res> {
  __$RwaImageCopyWithImpl(this._self, this._then);

  final _RwaImage _self;
  final $Res Function(_RwaImage) _then;

/// Create a copy of RwaImage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? thumb = null,Object? small = null,Object? large = null,}) {
  return _then(_RwaImage(
thumb: null == thumb ? _self.thumb : thumb // ignore: cast_nullable_to_non_nullable
as String,small: null == small ? _self.small : small // ignore: cast_nullable_to_non_nullable
as String,large: null == large ? _self.large : large // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RwaToken {

 String get id; String get symbol; String get name; Map<String, String>? get platforms;@JsonKey(name: 'issuer_details') RwaTokenIssuer? get issuerDetails;@JsonKey(name: 'perps_market_data') RwaPerpsMarketData? get perpsMarketData;
/// Create a copy of RwaToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaTokenCopyWith<RwaToken> get copyWith => _$RwaTokenCopyWithImpl<RwaToken>(this as RwaToken, _$identity);

  /// Serializes this RwaToken to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaToken;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaToken&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.symbol, _this.symbol) || other.symbol == _this.symbol)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.platforms, _this.platforms)&&(identical(other.issuerDetails, _this.issuerDetails) || other.issuerDetails == _this.issuerDetails)&&(identical(other.perpsMarketData, _this.perpsMarketData) || other.perpsMarketData == _this.perpsMarketData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaToken;
  return Object.hash(runtimeType,_this.id,_this.symbol,_this.name,const DeepCollectionEquality().hash(_this.platforms),_this.issuerDetails,_this.perpsMarketData);
}

@override
String toString() {
  final _this = this as RwaToken;
  return 'RwaToken(id: ${_this.id}, symbol: ${_this.symbol}, name: ${_this.name}, platforms: ${_this.platforms}, issuerDetails: ${_this.issuerDetails}, perpsMarketData: ${_this.perpsMarketData})';
}


}

/// @nodoc
abstract mixin class $RwaTokenCopyWith<$Res>  {
  factory $RwaTokenCopyWith(RwaToken value, $Res Function(RwaToken) _then) = _$RwaTokenCopyWithImpl;
@useResult
$Res call({
 String id, String symbol, String name, Map<String, String>? platforms,@JsonKey(name: 'issuer_details') RwaTokenIssuer? issuerDetails,@JsonKey(name: 'perps_market_data') RwaPerpsMarketData? perpsMarketData
});


$RwaTokenIssuerCopyWith<$Res>? get issuerDetails;$RwaPerpsMarketDataCopyWith<$Res>? get perpsMarketData;

}
/// @nodoc
class _$RwaTokenCopyWithImpl<$Res>
    implements $RwaTokenCopyWith<$Res> {
  _$RwaTokenCopyWithImpl(this._self, this._then);

  final RwaToken _self;
  final $Res Function(RwaToken) _then;

/// Create a copy of RwaToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? platforms = freezed,Object? issuerDetails = freezed,Object? perpsMarketData = freezed,}) {
  return _then(RwaToken(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,platforms: freezed == platforms ? _self.platforms : platforms // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,issuerDetails: freezed == issuerDetails ? _self.issuerDetails : issuerDetails // ignore: cast_nullable_to_non_nullable
as RwaTokenIssuer?,perpsMarketData: freezed == perpsMarketData ? _self.perpsMarketData : perpsMarketData // ignore: cast_nullable_to_non_nullable
as RwaPerpsMarketData?,
  ));
}
/// Create a copy of RwaToken
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaTokenIssuerCopyWith<$Res>? get issuerDetails {
    if (_self.issuerDetails == null) {
    return null;
  }

  return $RwaTokenIssuerCopyWith<$Res>(_self.issuerDetails!, (value) {
    return _then(_self.copyWith(issuerDetails: value));
  });
}/// Create a copy of RwaToken
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaPerpsMarketDataCopyWith<$Res>? get perpsMarketData {
    if (_self.perpsMarketData == null) {
    return null;
  }

  return $RwaPerpsMarketDataCopyWith<$Res>(_self.perpsMarketData!, (value) {
    return _then(_self.copyWith(perpsMarketData: value));
  });
}
}


/// Adds pattern-matching-related methods to [RwaToken].
extension RwaTokenPatterns on RwaToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaToken value)  $default,){
final _that = this;
switch (_that) {
case _RwaToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaToken value)?  $default,){
final _that = this;
switch (_that) {
case _RwaToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String symbol,  String name,  Map<String, String>? platforms, @JsonKey(name: 'issuer_details')  RwaTokenIssuer? issuerDetails, @JsonKey(name: 'perps_market_data')  RwaPerpsMarketData? perpsMarketData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaToken() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.platforms,_that.issuerDetails,_that.perpsMarketData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String symbol,  String name,  Map<String, String>? platforms, @JsonKey(name: 'issuer_details')  RwaTokenIssuer? issuerDetails, @JsonKey(name: 'perps_market_data')  RwaPerpsMarketData? perpsMarketData)  $default,) {final _that = this;
switch (_that) {
case _RwaToken():
return $default(_that.id,_that.symbol,_that.name,_that.platforms,_that.issuerDetails,_that.perpsMarketData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String symbol,  String name,  Map<String, String>? platforms, @JsonKey(name: 'issuer_details')  RwaTokenIssuer? issuerDetails, @JsonKey(name: 'perps_market_data')  RwaPerpsMarketData? perpsMarketData)?  $default,) {final _that = this;
switch (_that) {
case _RwaToken() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.platforms,_that.issuerDetails,_that.perpsMarketData);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaToken implements RwaToken {
  const _RwaToken({required this.id, required this.symbol, required this.name,  Map<String, String>? platforms, @JsonKey(name: 'issuer_details') this.issuerDetails, @JsonKey(name: 'perps_market_data') this.perpsMarketData}): _platforms = platforms;
  factory _RwaToken.fromJson(Map<String, dynamic> json) => _$RwaTokenFromJson(json);

@override final  String id;
@override final  String symbol;
@override final  String name;
 final  Map<String, String>? _platforms;
@override Map<String, String>? get platforms {
  final value = _platforms;
  if (value == null) return null;
  if (_platforms is EqualUnmodifiableMapView) return _platforms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey(name: 'issuer_details') final  RwaTokenIssuer? issuerDetails;
@override@JsonKey(name: 'perps_market_data') final  RwaPerpsMarketData? perpsMarketData;

/// Create a copy of RwaToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaTokenCopyWith<_RwaToken> get copyWith => __$RwaTokenCopyWithImpl<_RwaToken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaTokenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaToken&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.platforms, _platforms)&&(identical(other.issuerDetails, issuerDetails) || other.issuerDetails == issuerDetails)&&(identical(other.perpsMarketData, perpsMarketData) || other.perpsMarketData == perpsMarketData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,symbol,name,const DeepCollectionEquality().hash(_platforms),issuerDetails,perpsMarketData);
}

@override
String toString() {
    return 'RwaToken(id: $id, symbol: $symbol, name: $name, platforms: $platforms, issuerDetails: $issuerDetails, perpsMarketData: $perpsMarketData)';
}


}

/// @nodoc
abstract mixin class _$RwaTokenCopyWith<$Res> implements $RwaTokenCopyWith<$Res> {
  factory _$RwaTokenCopyWith(_RwaToken value, $Res Function(_RwaToken) _then) = __$RwaTokenCopyWithImpl;
@override @useResult
$Res call({
 String id, String symbol, String name, Map<String, String>? platforms,@JsonKey(name: 'issuer_details') RwaTokenIssuer? issuerDetails,@JsonKey(name: 'perps_market_data') RwaPerpsMarketData? perpsMarketData
});


@override $RwaTokenIssuerCopyWith<$Res>? get issuerDetails;@override $RwaPerpsMarketDataCopyWith<$Res>? get perpsMarketData;

}
/// @nodoc
class __$RwaTokenCopyWithImpl<$Res>
    implements _$RwaTokenCopyWith<$Res> {
  __$RwaTokenCopyWithImpl(this._self, this._then);

  final _RwaToken _self;
  final $Res Function(_RwaToken) _then;

/// Create a copy of RwaToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? platforms = freezed,Object? issuerDetails = freezed,Object? perpsMarketData = freezed,}) {
  return _then(_RwaToken(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,platforms: freezed == platforms ? _self._platforms : platforms // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,issuerDetails: freezed == issuerDetails ? _self.issuerDetails : issuerDetails // ignore: cast_nullable_to_non_nullable
as RwaTokenIssuer?,perpsMarketData: freezed == perpsMarketData ? _self.perpsMarketData : perpsMarketData // ignore: cast_nullable_to_non_nullable
as RwaPerpsMarketData?,
  ));
}

/// Create a copy of RwaToken
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaTokenIssuerCopyWith<$Res>? get issuerDetails {
    if (_self.issuerDetails == null) {
    return null;
  }

  return $RwaTokenIssuerCopyWith<$Res>(_self.issuerDetails!, (value) {
    return _then(_self.copyWith(issuerDetails: value));
  });
}/// Create a copy of RwaToken
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaPerpsMarketDataCopyWith<$Res>? get perpsMarketData {
    if (_self.perpsMarketData == null) {
    return null;
  }

  return $RwaPerpsMarketDataCopyWith<$Res>(_self.perpsMarketData!, (value) {
    return _then(_self.copyWith(perpsMarketData: value));
  });
}
}


/// @nodoc
mixin _$RwaTokenIssuer {

 String get id; String get name;
/// Create a copy of RwaTokenIssuer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaTokenIssuerCopyWith<RwaTokenIssuer> get copyWith => _$RwaTokenIssuerCopyWithImpl<RwaTokenIssuer>(this as RwaTokenIssuer, _$identity);

  /// Serializes this RwaTokenIssuer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaTokenIssuer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaTokenIssuer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaTokenIssuer;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as RwaTokenIssuer;
  return 'RwaTokenIssuer(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $RwaTokenIssuerCopyWith<$Res>  {
  factory $RwaTokenIssuerCopyWith(RwaTokenIssuer value, $Res Function(RwaTokenIssuer) _then) = _$RwaTokenIssuerCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$RwaTokenIssuerCopyWithImpl<$Res>
    implements $RwaTokenIssuerCopyWith<$Res> {
  _$RwaTokenIssuerCopyWithImpl(this._self, this._then);

  final RwaTokenIssuer _self;
  final $Res Function(RwaTokenIssuer) _then;

/// Create a copy of RwaTokenIssuer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(RwaTokenIssuer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RwaTokenIssuer].
extension RwaTokenIssuerPatterns on RwaTokenIssuer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaTokenIssuer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaTokenIssuer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaTokenIssuer value)  $default,){
final _that = this;
switch (_that) {
case _RwaTokenIssuer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaTokenIssuer value)?  $default,){
final _that = this;
switch (_that) {
case _RwaTokenIssuer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaTokenIssuer() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _RwaTokenIssuer():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _RwaTokenIssuer() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaTokenIssuer implements RwaTokenIssuer {
  const _RwaTokenIssuer({required this.id, required this.name});
  factory _RwaTokenIssuer.fromJson(Map<String, dynamic> json) => _$RwaTokenIssuerFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of RwaTokenIssuer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaTokenIssuerCopyWith<_RwaTokenIssuer> get copyWith => __$RwaTokenIssuerCopyWithImpl<_RwaTokenIssuer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaTokenIssuerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaTokenIssuer&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'RwaTokenIssuer(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$RwaTokenIssuerCopyWith<$Res> implements $RwaTokenIssuerCopyWith<$Res> {
  factory _$RwaTokenIssuerCopyWith(_RwaTokenIssuer value, $Res Function(_RwaTokenIssuer) _then) = __$RwaTokenIssuerCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$RwaTokenIssuerCopyWithImpl<$Res>
    implements _$RwaTokenIssuerCopyWith<$Res> {
  __$RwaTokenIssuerCopyWithImpl(this._self, this._then);

  final _RwaTokenIssuer _self;
  final $Res Function(_RwaTokenIssuer) _then;

/// Create a copy of RwaTokenIssuer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_RwaTokenIssuer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RwaPerpsMarketData {

@JsonKey(name: 'volume_24h') double? get volume24h;@JsonKey(name: 'open_interest_24h') double? get openInterest24h;
/// Create a copy of RwaPerpsMarketData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaPerpsMarketDataCopyWith<RwaPerpsMarketData> get copyWith => _$RwaPerpsMarketDataCopyWithImpl<RwaPerpsMarketData>(this as RwaPerpsMarketData, _$identity);

  /// Serializes this RwaPerpsMarketData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaPerpsMarketData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaPerpsMarketData&&(identical(other.volume24h, _this.volume24h) || other.volume24h == _this.volume24h)&&(identical(other.openInterest24h, _this.openInterest24h) || other.openInterest24h == _this.openInterest24h));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaPerpsMarketData;
  return Object.hash(runtimeType,_this.volume24h,_this.openInterest24h);
}

@override
String toString() {
  final _this = this as RwaPerpsMarketData;
  return 'RwaPerpsMarketData(volume24h: ${_this.volume24h}, openInterest24h: ${_this.openInterest24h})';
}


}

/// @nodoc
abstract mixin class $RwaPerpsMarketDataCopyWith<$Res>  {
  factory $RwaPerpsMarketDataCopyWith(RwaPerpsMarketData value, $Res Function(RwaPerpsMarketData) _then) = _$RwaPerpsMarketDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'volume_24h') double? volume24h,@JsonKey(name: 'open_interest_24h') double? openInterest24h
});




}
/// @nodoc
class _$RwaPerpsMarketDataCopyWithImpl<$Res>
    implements $RwaPerpsMarketDataCopyWith<$Res> {
  _$RwaPerpsMarketDataCopyWithImpl(this._self, this._then);

  final RwaPerpsMarketData _self;
  final $Res Function(RwaPerpsMarketData) _then;

/// Create a copy of RwaPerpsMarketData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? volume24h = freezed,Object? openInterest24h = freezed,}) {
  return _then(RwaPerpsMarketData(
volume24h: freezed == volume24h ? _self.volume24h : volume24h // ignore: cast_nullable_to_non_nullable
as double?,openInterest24h: freezed == openInterest24h ? _self.openInterest24h : openInterest24h // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [RwaPerpsMarketData].
extension RwaPerpsMarketDataPatterns on RwaPerpsMarketData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaPerpsMarketData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaPerpsMarketData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaPerpsMarketData value)  $default,){
final _that = this;
switch (_that) {
case _RwaPerpsMarketData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaPerpsMarketData value)?  $default,){
final _that = this;
switch (_that) {
case _RwaPerpsMarketData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'volume_24h')  double? volume24h, @JsonKey(name: 'open_interest_24h')  double? openInterest24h)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaPerpsMarketData() when $default != null:
return $default(_that.volume24h,_that.openInterest24h);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'volume_24h')  double? volume24h, @JsonKey(name: 'open_interest_24h')  double? openInterest24h)  $default,) {final _that = this;
switch (_that) {
case _RwaPerpsMarketData():
return $default(_that.volume24h,_that.openInterest24h);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'volume_24h')  double? volume24h, @JsonKey(name: 'open_interest_24h')  double? openInterest24h)?  $default,) {final _that = this;
switch (_that) {
case _RwaPerpsMarketData() when $default != null:
return $default(_that.volume24h,_that.openInterest24h);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaPerpsMarketData implements RwaPerpsMarketData {
  const _RwaPerpsMarketData({@JsonKey(name: 'volume_24h') this.volume24h, @JsonKey(name: 'open_interest_24h') this.openInterest24h});
  factory _RwaPerpsMarketData.fromJson(Map<String, dynamic> json) => _$RwaPerpsMarketDataFromJson(json);

@override@JsonKey(name: 'volume_24h') final  double? volume24h;
@override@JsonKey(name: 'open_interest_24h') final  double? openInterest24h;

/// Create a copy of RwaPerpsMarketData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaPerpsMarketDataCopyWith<_RwaPerpsMarketData> get copyWith => __$RwaPerpsMarketDataCopyWithImpl<_RwaPerpsMarketData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaPerpsMarketDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaPerpsMarketData&&(identical(other.volume24h, volume24h) || other.volume24h == volume24h)&&(identical(other.openInterest24h, openInterest24h) || other.openInterest24h == openInterest24h));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,volume24h,openInterest24h);
}

@override
String toString() {
    return 'RwaPerpsMarketData(volume24h: $volume24h, openInterest24h: $openInterest24h)';
}


}

/// @nodoc
abstract mixin class _$RwaPerpsMarketDataCopyWith<$Res> implements $RwaPerpsMarketDataCopyWith<$Res> {
  factory _$RwaPerpsMarketDataCopyWith(_RwaPerpsMarketData value, $Res Function(_RwaPerpsMarketData) _then) = __$RwaPerpsMarketDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'volume_24h') double? volume24h,@JsonKey(name: 'open_interest_24h') double? openInterest24h
});




}
/// @nodoc
class __$RwaPerpsMarketDataCopyWithImpl<$Res>
    implements _$RwaPerpsMarketDataCopyWith<$Res> {
  __$RwaPerpsMarketDataCopyWithImpl(this._self, this._then);

  final _RwaPerpsMarketData _self;
  final $Res Function(_RwaPerpsMarketData) _then;

/// Create a copy of RwaPerpsMarketData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? volume24h = freezed,Object? openInterest24h = freezed,}) {
  return _then(_RwaPerpsMarketData(
volume24h: freezed == volume24h ? _self.volume24h : volume24h // ignore: cast_nullable_to_non_nullable
as double?,openInterest24h: freezed == openInterest24h ? _self.openInterest24h : openInterest24h // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$RwaTokenizedMarketData {

@JsonKey(name: 'current_price') double? get currentPrice;@JsonKey(name: 'market_cap') double? get marketCap;@JsonKey(name: 'total_volume') double? get totalVolume;@JsonKey(name: 'high_24h') double? get high24h;@JsonKey(name: 'low_24h') double? get low24h;@JsonKey(name: 'price_change_24h') double? get priceChange24h;@JsonKey(name: 'price_change_percentage_24h') double? get priceChangePercentage24h;@JsonKey(name: 'market_cap_change_24h') double? get marketCapChange24h;@JsonKey(name: 'market_cap_change_percentage_24h') double? get marketCapChangePercentage24h;@JsonKey(name: 'last_updated') DateTime? get lastUpdated;@JsonKey(name: 'sparkline_in_7d') RwaSparklineIn7d? get sparklineIn7d;@JsonKey(name: 'price_change_percentage_1h_in_currency') double? get priceChangePercentage1hInCurrency;@JsonKey(name: 'price_change_percentage_24h_in_currency') double? get priceChangePercentage24hInCurrency;@JsonKey(name: 'price_change_percentage_7d_in_currency') double? get priceChangePercentage7dInCurrency;@JsonKey(name: 'price_change_percentage_14d_in_currency') double? get priceChangePercentage14dInCurrency;@JsonKey(name: 'price_change_percentage_30d_in_currency') double? get priceChangePercentage30dInCurrency;@JsonKey(name: 'price_change_percentage_200d_in_currency') double? get priceChangePercentage200dInCurrency;@JsonKey(name: 'price_change_percentage_1y_in_currency') double? get priceChangePercentage1yInCurrency;
/// Create a copy of RwaTokenizedMarketData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaTokenizedMarketDataCopyWith<RwaTokenizedMarketData> get copyWith => _$RwaTokenizedMarketDataCopyWithImpl<RwaTokenizedMarketData>(this as RwaTokenizedMarketData, _$identity);

  /// Serializes this RwaTokenizedMarketData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaTokenizedMarketData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaTokenizedMarketData&&(identical(other.currentPrice, _this.currentPrice) || other.currentPrice == _this.currentPrice)&&(identical(other.marketCap, _this.marketCap) || other.marketCap == _this.marketCap)&&(identical(other.totalVolume, _this.totalVolume) || other.totalVolume == _this.totalVolume)&&(identical(other.high24h, _this.high24h) || other.high24h == _this.high24h)&&(identical(other.low24h, _this.low24h) || other.low24h == _this.low24h)&&(identical(other.priceChange24h, _this.priceChange24h) || other.priceChange24h == _this.priceChange24h)&&(identical(other.priceChangePercentage24h, _this.priceChangePercentage24h) || other.priceChangePercentage24h == _this.priceChangePercentage24h)&&(identical(other.marketCapChange24h, _this.marketCapChange24h) || other.marketCapChange24h == _this.marketCapChange24h)&&(identical(other.marketCapChangePercentage24h, _this.marketCapChangePercentage24h) || other.marketCapChangePercentage24h == _this.marketCapChangePercentage24h)&&(identical(other.lastUpdated, _this.lastUpdated) || other.lastUpdated == _this.lastUpdated)&&(identical(other.sparklineIn7d, _this.sparklineIn7d) || other.sparklineIn7d == _this.sparklineIn7d)&&(identical(other.priceChangePercentage1hInCurrency, _this.priceChangePercentage1hInCurrency) || other.priceChangePercentage1hInCurrency == _this.priceChangePercentage1hInCurrency)&&(identical(other.priceChangePercentage24hInCurrency, _this.priceChangePercentage24hInCurrency) || other.priceChangePercentage24hInCurrency == _this.priceChangePercentage24hInCurrency)&&(identical(other.priceChangePercentage7dInCurrency, _this.priceChangePercentage7dInCurrency) || other.priceChangePercentage7dInCurrency == _this.priceChangePercentage7dInCurrency)&&(identical(other.priceChangePercentage14dInCurrency, _this.priceChangePercentage14dInCurrency) || other.priceChangePercentage14dInCurrency == _this.priceChangePercentage14dInCurrency)&&(identical(other.priceChangePercentage30dInCurrency, _this.priceChangePercentage30dInCurrency) || other.priceChangePercentage30dInCurrency == _this.priceChangePercentage30dInCurrency)&&(identical(other.priceChangePercentage200dInCurrency, _this.priceChangePercentage200dInCurrency) || other.priceChangePercentage200dInCurrency == _this.priceChangePercentage200dInCurrency)&&(identical(other.priceChangePercentage1yInCurrency, _this.priceChangePercentage1yInCurrency) || other.priceChangePercentage1yInCurrency == _this.priceChangePercentage1yInCurrency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaTokenizedMarketData;
  return Object.hash(runtimeType,_this.currentPrice,_this.marketCap,_this.totalVolume,_this.high24h,_this.low24h,_this.priceChange24h,_this.priceChangePercentage24h,_this.marketCapChange24h,_this.marketCapChangePercentage24h,_this.lastUpdated,_this.sparklineIn7d,_this.priceChangePercentage1hInCurrency,_this.priceChangePercentage24hInCurrency,_this.priceChangePercentage7dInCurrency,_this.priceChangePercentage14dInCurrency,_this.priceChangePercentage30dInCurrency,_this.priceChangePercentage200dInCurrency,_this.priceChangePercentage1yInCurrency);
}

@override
String toString() {
  final _this = this as RwaTokenizedMarketData;
  return 'RwaTokenizedMarketData(currentPrice: ${_this.currentPrice}, marketCap: ${_this.marketCap}, totalVolume: ${_this.totalVolume}, high24h: ${_this.high24h}, low24h: ${_this.low24h}, priceChange24h: ${_this.priceChange24h}, priceChangePercentage24h: ${_this.priceChangePercentage24h}, marketCapChange24h: ${_this.marketCapChange24h}, marketCapChangePercentage24h: ${_this.marketCapChangePercentage24h}, lastUpdated: ${_this.lastUpdated}, sparklineIn7d: ${_this.sparklineIn7d}, priceChangePercentage1hInCurrency: ${_this.priceChangePercentage1hInCurrency}, priceChangePercentage24hInCurrency: ${_this.priceChangePercentage24hInCurrency}, priceChangePercentage7dInCurrency: ${_this.priceChangePercentage7dInCurrency}, priceChangePercentage14dInCurrency: ${_this.priceChangePercentage14dInCurrency}, priceChangePercentage30dInCurrency: ${_this.priceChangePercentage30dInCurrency}, priceChangePercentage200dInCurrency: ${_this.priceChangePercentage200dInCurrency}, priceChangePercentage1yInCurrency: ${_this.priceChangePercentage1yInCurrency})';
}


}

/// @nodoc
abstract mixin class $RwaTokenizedMarketDataCopyWith<$Res>  {
  factory $RwaTokenizedMarketDataCopyWith(RwaTokenizedMarketData value, $Res Function(RwaTokenizedMarketData) _then) = _$RwaTokenizedMarketDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'current_price') double? currentPrice,@JsonKey(name: 'market_cap') double? marketCap,@JsonKey(name: 'total_volume') double? totalVolume,@JsonKey(name: 'high_24h') double? high24h,@JsonKey(name: 'low_24h') double? low24h,@JsonKey(name: 'price_change_24h') double? priceChange24h,@JsonKey(name: 'price_change_percentage_24h') double? priceChangePercentage24h,@JsonKey(name: 'market_cap_change_24h') double? marketCapChange24h,@JsonKey(name: 'market_cap_change_percentage_24h') double? marketCapChangePercentage24h,@JsonKey(name: 'last_updated') DateTime? lastUpdated,@JsonKey(name: 'sparkline_in_7d') RwaSparklineIn7d? sparklineIn7d,@JsonKey(name: 'price_change_percentage_1h_in_currency') double? priceChangePercentage1hInCurrency,@JsonKey(name: 'price_change_percentage_24h_in_currency') double? priceChangePercentage24hInCurrency,@JsonKey(name: 'price_change_percentage_7d_in_currency') double? priceChangePercentage7dInCurrency,@JsonKey(name: 'price_change_percentage_14d_in_currency') double? priceChangePercentage14dInCurrency,@JsonKey(name: 'price_change_percentage_30d_in_currency') double? priceChangePercentage30dInCurrency,@JsonKey(name: 'price_change_percentage_200d_in_currency') double? priceChangePercentage200dInCurrency,@JsonKey(name: 'price_change_percentage_1y_in_currency') double? priceChangePercentage1yInCurrency
});


$RwaSparklineIn7dCopyWith<$Res>? get sparklineIn7d;

}
/// @nodoc
class _$RwaTokenizedMarketDataCopyWithImpl<$Res>
    implements $RwaTokenizedMarketDataCopyWith<$Res> {
  _$RwaTokenizedMarketDataCopyWithImpl(this._self, this._then);

  final RwaTokenizedMarketData _self;
  final $Res Function(RwaTokenizedMarketData) _then;

/// Create a copy of RwaTokenizedMarketData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPrice = freezed,Object? marketCap = freezed,Object? totalVolume = freezed,Object? high24h = freezed,Object? low24h = freezed,Object? priceChange24h = freezed,Object? priceChangePercentage24h = freezed,Object? marketCapChange24h = freezed,Object? marketCapChangePercentage24h = freezed,Object? lastUpdated = freezed,Object? sparklineIn7d = freezed,Object? priceChangePercentage1hInCurrency = freezed,Object? priceChangePercentage24hInCurrency = freezed,Object? priceChangePercentage7dInCurrency = freezed,Object? priceChangePercentage14dInCurrency = freezed,Object? priceChangePercentage30dInCurrency = freezed,Object? priceChangePercentage200dInCurrency = freezed,Object? priceChangePercentage1yInCurrency = freezed,}) {
  return _then(RwaTokenizedMarketData(
currentPrice: freezed == currentPrice ? _self.currentPrice : currentPrice // ignore: cast_nullable_to_non_nullable
as double?,marketCap: freezed == marketCap ? _self.marketCap : marketCap // ignore: cast_nullable_to_non_nullable
as double?,totalVolume: freezed == totalVolume ? _self.totalVolume : totalVolume // ignore: cast_nullable_to_non_nullable
as double?,high24h: freezed == high24h ? _self.high24h : high24h // ignore: cast_nullable_to_non_nullable
as double?,low24h: freezed == low24h ? _self.low24h : low24h // ignore: cast_nullable_to_non_nullable
as double?,priceChange24h: freezed == priceChange24h ? _self.priceChange24h : priceChange24h // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage24h: freezed == priceChangePercentage24h ? _self.priceChangePercentage24h : priceChangePercentage24h // ignore: cast_nullable_to_non_nullable
as double?,marketCapChange24h: freezed == marketCapChange24h ? _self.marketCapChange24h : marketCapChange24h // ignore: cast_nullable_to_non_nullable
as double?,marketCapChangePercentage24h: freezed == marketCapChangePercentage24h ? _self.marketCapChangePercentage24h : marketCapChangePercentage24h // ignore: cast_nullable_to_non_nullable
as double?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,sparklineIn7d: freezed == sparklineIn7d ? _self.sparklineIn7d : sparklineIn7d // ignore: cast_nullable_to_non_nullable
as RwaSparklineIn7d?,priceChangePercentage1hInCurrency: freezed == priceChangePercentage1hInCurrency ? _self.priceChangePercentage1hInCurrency : priceChangePercentage1hInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage24hInCurrency: freezed == priceChangePercentage24hInCurrency ? _self.priceChangePercentage24hInCurrency : priceChangePercentage24hInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage7dInCurrency: freezed == priceChangePercentage7dInCurrency ? _self.priceChangePercentage7dInCurrency : priceChangePercentage7dInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage14dInCurrency: freezed == priceChangePercentage14dInCurrency ? _self.priceChangePercentage14dInCurrency : priceChangePercentage14dInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage30dInCurrency: freezed == priceChangePercentage30dInCurrency ? _self.priceChangePercentage30dInCurrency : priceChangePercentage30dInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage200dInCurrency: freezed == priceChangePercentage200dInCurrency ? _self.priceChangePercentage200dInCurrency : priceChangePercentage200dInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage1yInCurrency: freezed == priceChangePercentage1yInCurrency ? _self.priceChangePercentage1yInCurrency : priceChangePercentage1yInCurrency // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of RwaTokenizedMarketData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaSparklineIn7dCopyWith<$Res>? get sparklineIn7d {
    if (_self.sparklineIn7d == null) {
    return null;
  }

  return $RwaSparklineIn7dCopyWith<$Res>(_self.sparklineIn7d!, (value) {
    return _then(_self.copyWith(sparklineIn7d: value));
  });
}
}


/// Adds pattern-matching-related methods to [RwaTokenizedMarketData].
extension RwaTokenizedMarketDataPatterns on RwaTokenizedMarketData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaTokenizedMarketData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaTokenizedMarketData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaTokenizedMarketData value)  $default,){
final _that = this;
switch (_that) {
case _RwaTokenizedMarketData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaTokenizedMarketData value)?  $default,){
final _that = this;
switch (_that) {
case _RwaTokenizedMarketData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_price')  double? currentPrice, @JsonKey(name: 'market_cap')  double? marketCap, @JsonKey(name: 'total_volume')  double? totalVolume, @JsonKey(name: 'high_24h')  double? high24h, @JsonKey(name: 'low_24h')  double? low24h, @JsonKey(name: 'price_change_24h')  double? priceChange24h, @JsonKey(name: 'price_change_percentage_24h')  double? priceChangePercentage24h, @JsonKey(name: 'market_cap_change_24h')  double? marketCapChange24h, @JsonKey(name: 'market_cap_change_percentage_24h')  double? marketCapChangePercentage24h, @JsonKey(name: 'last_updated')  DateTime? lastUpdated, @JsonKey(name: 'sparkline_in_7d')  RwaSparklineIn7d? sparklineIn7d, @JsonKey(name: 'price_change_percentage_1h_in_currency')  double? priceChangePercentage1hInCurrency, @JsonKey(name: 'price_change_percentage_24h_in_currency')  double? priceChangePercentage24hInCurrency, @JsonKey(name: 'price_change_percentage_7d_in_currency')  double? priceChangePercentage7dInCurrency, @JsonKey(name: 'price_change_percentage_14d_in_currency')  double? priceChangePercentage14dInCurrency, @JsonKey(name: 'price_change_percentage_30d_in_currency')  double? priceChangePercentage30dInCurrency, @JsonKey(name: 'price_change_percentage_200d_in_currency')  double? priceChangePercentage200dInCurrency, @JsonKey(name: 'price_change_percentage_1y_in_currency')  double? priceChangePercentage1yInCurrency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaTokenizedMarketData() when $default != null:
return $default(_that.currentPrice,_that.marketCap,_that.totalVolume,_that.high24h,_that.low24h,_that.priceChange24h,_that.priceChangePercentage24h,_that.marketCapChange24h,_that.marketCapChangePercentage24h,_that.lastUpdated,_that.sparklineIn7d,_that.priceChangePercentage1hInCurrency,_that.priceChangePercentage24hInCurrency,_that.priceChangePercentage7dInCurrency,_that.priceChangePercentage14dInCurrency,_that.priceChangePercentage30dInCurrency,_that.priceChangePercentage200dInCurrency,_that.priceChangePercentage1yInCurrency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_price')  double? currentPrice, @JsonKey(name: 'market_cap')  double? marketCap, @JsonKey(name: 'total_volume')  double? totalVolume, @JsonKey(name: 'high_24h')  double? high24h, @JsonKey(name: 'low_24h')  double? low24h, @JsonKey(name: 'price_change_24h')  double? priceChange24h, @JsonKey(name: 'price_change_percentage_24h')  double? priceChangePercentage24h, @JsonKey(name: 'market_cap_change_24h')  double? marketCapChange24h, @JsonKey(name: 'market_cap_change_percentage_24h')  double? marketCapChangePercentage24h, @JsonKey(name: 'last_updated')  DateTime? lastUpdated, @JsonKey(name: 'sparkline_in_7d')  RwaSparklineIn7d? sparklineIn7d, @JsonKey(name: 'price_change_percentage_1h_in_currency')  double? priceChangePercentage1hInCurrency, @JsonKey(name: 'price_change_percentage_24h_in_currency')  double? priceChangePercentage24hInCurrency, @JsonKey(name: 'price_change_percentage_7d_in_currency')  double? priceChangePercentage7dInCurrency, @JsonKey(name: 'price_change_percentage_14d_in_currency')  double? priceChangePercentage14dInCurrency, @JsonKey(name: 'price_change_percentage_30d_in_currency')  double? priceChangePercentage30dInCurrency, @JsonKey(name: 'price_change_percentage_200d_in_currency')  double? priceChangePercentage200dInCurrency, @JsonKey(name: 'price_change_percentage_1y_in_currency')  double? priceChangePercentage1yInCurrency)  $default,) {final _that = this;
switch (_that) {
case _RwaTokenizedMarketData():
return $default(_that.currentPrice,_that.marketCap,_that.totalVolume,_that.high24h,_that.low24h,_that.priceChange24h,_that.priceChangePercentage24h,_that.marketCapChange24h,_that.marketCapChangePercentage24h,_that.lastUpdated,_that.sparklineIn7d,_that.priceChangePercentage1hInCurrency,_that.priceChangePercentage24hInCurrency,_that.priceChangePercentage7dInCurrency,_that.priceChangePercentage14dInCurrency,_that.priceChangePercentage30dInCurrency,_that.priceChangePercentage200dInCurrency,_that.priceChangePercentage1yInCurrency);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'current_price')  double? currentPrice, @JsonKey(name: 'market_cap')  double? marketCap, @JsonKey(name: 'total_volume')  double? totalVolume, @JsonKey(name: 'high_24h')  double? high24h, @JsonKey(name: 'low_24h')  double? low24h, @JsonKey(name: 'price_change_24h')  double? priceChange24h, @JsonKey(name: 'price_change_percentage_24h')  double? priceChangePercentage24h, @JsonKey(name: 'market_cap_change_24h')  double? marketCapChange24h, @JsonKey(name: 'market_cap_change_percentage_24h')  double? marketCapChangePercentage24h, @JsonKey(name: 'last_updated')  DateTime? lastUpdated, @JsonKey(name: 'sparkline_in_7d')  RwaSparklineIn7d? sparklineIn7d, @JsonKey(name: 'price_change_percentage_1h_in_currency')  double? priceChangePercentage1hInCurrency, @JsonKey(name: 'price_change_percentage_24h_in_currency')  double? priceChangePercentage24hInCurrency, @JsonKey(name: 'price_change_percentage_7d_in_currency')  double? priceChangePercentage7dInCurrency, @JsonKey(name: 'price_change_percentage_14d_in_currency')  double? priceChangePercentage14dInCurrency, @JsonKey(name: 'price_change_percentage_30d_in_currency')  double? priceChangePercentage30dInCurrency, @JsonKey(name: 'price_change_percentage_200d_in_currency')  double? priceChangePercentage200dInCurrency, @JsonKey(name: 'price_change_percentage_1y_in_currency')  double? priceChangePercentage1yInCurrency)?  $default,) {final _that = this;
switch (_that) {
case _RwaTokenizedMarketData() when $default != null:
return $default(_that.currentPrice,_that.marketCap,_that.totalVolume,_that.high24h,_that.low24h,_that.priceChange24h,_that.priceChangePercentage24h,_that.marketCapChange24h,_that.marketCapChangePercentage24h,_that.lastUpdated,_that.sparklineIn7d,_that.priceChangePercentage1hInCurrency,_that.priceChangePercentage24hInCurrency,_that.priceChangePercentage7dInCurrency,_that.priceChangePercentage14dInCurrency,_that.priceChangePercentage30dInCurrency,_that.priceChangePercentage200dInCurrency,_that.priceChangePercentage1yInCurrency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaTokenizedMarketData implements RwaTokenizedMarketData {
  const _RwaTokenizedMarketData({@JsonKey(name: 'current_price') this.currentPrice, @JsonKey(name: 'market_cap') this.marketCap, @JsonKey(name: 'total_volume') this.totalVolume, @JsonKey(name: 'high_24h') this.high24h, @JsonKey(name: 'low_24h') this.low24h, @JsonKey(name: 'price_change_24h') this.priceChange24h, @JsonKey(name: 'price_change_percentage_24h') this.priceChangePercentage24h, @JsonKey(name: 'market_cap_change_24h') this.marketCapChange24h, @JsonKey(name: 'market_cap_change_percentage_24h') this.marketCapChangePercentage24h, @JsonKey(name: 'last_updated') this.lastUpdated, @JsonKey(name: 'sparkline_in_7d') this.sparklineIn7d, @JsonKey(name: 'price_change_percentage_1h_in_currency') this.priceChangePercentage1hInCurrency, @JsonKey(name: 'price_change_percentage_24h_in_currency') this.priceChangePercentage24hInCurrency, @JsonKey(name: 'price_change_percentage_7d_in_currency') this.priceChangePercentage7dInCurrency, @JsonKey(name: 'price_change_percentage_14d_in_currency') this.priceChangePercentage14dInCurrency, @JsonKey(name: 'price_change_percentage_30d_in_currency') this.priceChangePercentage30dInCurrency, @JsonKey(name: 'price_change_percentage_200d_in_currency') this.priceChangePercentage200dInCurrency, @JsonKey(name: 'price_change_percentage_1y_in_currency') this.priceChangePercentage1yInCurrency});
  factory _RwaTokenizedMarketData.fromJson(Map<String, dynamic> json) => _$RwaTokenizedMarketDataFromJson(json);

@override@JsonKey(name: 'current_price') final  double? currentPrice;
@override@JsonKey(name: 'market_cap') final  double? marketCap;
@override@JsonKey(name: 'total_volume') final  double? totalVolume;
@override@JsonKey(name: 'high_24h') final  double? high24h;
@override@JsonKey(name: 'low_24h') final  double? low24h;
@override@JsonKey(name: 'price_change_24h') final  double? priceChange24h;
@override@JsonKey(name: 'price_change_percentage_24h') final  double? priceChangePercentage24h;
@override@JsonKey(name: 'market_cap_change_24h') final  double? marketCapChange24h;
@override@JsonKey(name: 'market_cap_change_percentage_24h') final  double? marketCapChangePercentage24h;
@override@JsonKey(name: 'last_updated') final  DateTime? lastUpdated;
@override@JsonKey(name: 'sparkline_in_7d') final  RwaSparklineIn7d? sparklineIn7d;
@override@JsonKey(name: 'price_change_percentage_1h_in_currency') final  double? priceChangePercentage1hInCurrency;
@override@JsonKey(name: 'price_change_percentage_24h_in_currency') final  double? priceChangePercentage24hInCurrency;
@override@JsonKey(name: 'price_change_percentage_7d_in_currency') final  double? priceChangePercentage7dInCurrency;
@override@JsonKey(name: 'price_change_percentage_14d_in_currency') final  double? priceChangePercentage14dInCurrency;
@override@JsonKey(name: 'price_change_percentage_30d_in_currency') final  double? priceChangePercentage30dInCurrency;
@override@JsonKey(name: 'price_change_percentage_200d_in_currency') final  double? priceChangePercentage200dInCurrency;
@override@JsonKey(name: 'price_change_percentage_1y_in_currency') final  double? priceChangePercentage1yInCurrency;

/// Create a copy of RwaTokenizedMarketData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaTokenizedMarketDataCopyWith<_RwaTokenizedMarketData> get copyWith => __$RwaTokenizedMarketDataCopyWithImpl<_RwaTokenizedMarketData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaTokenizedMarketDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaTokenizedMarketData&&(identical(other.currentPrice, currentPrice) || other.currentPrice == currentPrice)&&(identical(other.marketCap, marketCap) || other.marketCap == marketCap)&&(identical(other.totalVolume, totalVolume) || other.totalVolume == totalVolume)&&(identical(other.high24h, high24h) || other.high24h == high24h)&&(identical(other.low24h, low24h) || other.low24h == low24h)&&(identical(other.priceChange24h, priceChange24h) || other.priceChange24h == priceChange24h)&&(identical(other.priceChangePercentage24h, priceChangePercentage24h) || other.priceChangePercentage24h == priceChangePercentage24h)&&(identical(other.marketCapChange24h, marketCapChange24h) || other.marketCapChange24h == marketCapChange24h)&&(identical(other.marketCapChangePercentage24h, marketCapChangePercentage24h) || other.marketCapChangePercentage24h == marketCapChangePercentage24h)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&(identical(other.sparklineIn7d, sparklineIn7d) || other.sparklineIn7d == sparklineIn7d)&&(identical(other.priceChangePercentage1hInCurrency, priceChangePercentage1hInCurrency) || other.priceChangePercentage1hInCurrency == priceChangePercentage1hInCurrency)&&(identical(other.priceChangePercentage24hInCurrency, priceChangePercentage24hInCurrency) || other.priceChangePercentage24hInCurrency == priceChangePercentage24hInCurrency)&&(identical(other.priceChangePercentage7dInCurrency, priceChangePercentage7dInCurrency) || other.priceChangePercentage7dInCurrency == priceChangePercentage7dInCurrency)&&(identical(other.priceChangePercentage14dInCurrency, priceChangePercentage14dInCurrency) || other.priceChangePercentage14dInCurrency == priceChangePercentage14dInCurrency)&&(identical(other.priceChangePercentage30dInCurrency, priceChangePercentage30dInCurrency) || other.priceChangePercentage30dInCurrency == priceChangePercentage30dInCurrency)&&(identical(other.priceChangePercentage200dInCurrency, priceChangePercentage200dInCurrency) || other.priceChangePercentage200dInCurrency == priceChangePercentage200dInCurrency)&&(identical(other.priceChangePercentage1yInCurrency, priceChangePercentage1yInCurrency) || other.priceChangePercentage1yInCurrency == priceChangePercentage1yInCurrency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currentPrice,marketCap,totalVolume,high24h,low24h,priceChange24h,priceChangePercentage24h,marketCapChange24h,marketCapChangePercentage24h,lastUpdated,sparklineIn7d,priceChangePercentage1hInCurrency,priceChangePercentage24hInCurrency,priceChangePercentage7dInCurrency,priceChangePercentage14dInCurrency,priceChangePercentage30dInCurrency,priceChangePercentage200dInCurrency,priceChangePercentage1yInCurrency);
}

@override
String toString() {
    return 'RwaTokenizedMarketData(currentPrice: $currentPrice, marketCap: $marketCap, totalVolume: $totalVolume, high24h: $high24h, low24h: $low24h, priceChange24h: $priceChange24h, priceChangePercentage24h: $priceChangePercentage24h, marketCapChange24h: $marketCapChange24h, marketCapChangePercentage24h: $marketCapChangePercentage24h, lastUpdated: $lastUpdated, sparklineIn7d: $sparklineIn7d, priceChangePercentage1hInCurrency: $priceChangePercentage1hInCurrency, priceChangePercentage24hInCurrency: $priceChangePercentage24hInCurrency, priceChangePercentage7dInCurrency: $priceChangePercentage7dInCurrency, priceChangePercentage14dInCurrency: $priceChangePercentage14dInCurrency, priceChangePercentage30dInCurrency: $priceChangePercentage30dInCurrency, priceChangePercentage200dInCurrency: $priceChangePercentage200dInCurrency, priceChangePercentage1yInCurrency: $priceChangePercentage1yInCurrency)';
}


}

/// @nodoc
abstract mixin class _$RwaTokenizedMarketDataCopyWith<$Res> implements $RwaTokenizedMarketDataCopyWith<$Res> {
  factory _$RwaTokenizedMarketDataCopyWith(_RwaTokenizedMarketData value, $Res Function(_RwaTokenizedMarketData) _then) = __$RwaTokenizedMarketDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'current_price') double? currentPrice,@JsonKey(name: 'market_cap') double? marketCap,@JsonKey(name: 'total_volume') double? totalVolume,@JsonKey(name: 'high_24h') double? high24h,@JsonKey(name: 'low_24h') double? low24h,@JsonKey(name: 'price_change_24h') double? priceChange24h,@JsonKey(name: 'price_change_percentage_24h') double? priceChangePercentage24h,@JsonKey(name: 'market_cap_change_24h') double? marketCapChange24h,@JsonKey(name: 'market_cap_change_percentage_24h') double? marketCapChangePercentage24h,@JsonKey(name: 'last_updated') DateTime? lastUpdated,@JsonKey(name: 'sparkline_in_7d') RwaSparklineIn7d? sparklineIn7d,@JsonKey(name: 'price_change_percentage_1h_in_currency') double? priceChangePercentage1hInCurrency,@JsonKey(name: 'price_change_percentage_24h_in_currency') double? priceChangePercentage24hInCurrency,@JsonKey(name: 'price_change_percentage_7d_in_currency') double? priceChangePercentage7dInCurrency,@JsonKey(name: 'price_change_percentage_14d_in_currency') double? priceChangePercentage14dInCurrency,@JsonKey(name: 'price_change_percentage_30d_in_currency') double? priceChangePercentage30dInCurrency,@JsonKey(name: 'price_change_percentage_200d_in_currency') double? priceChangePercentage200dInCurrency,@JsonKey(name: 'price_change_percentage_1y_in_currency') double? priceChangePercentage1yInCurrency
});


@override $RwaSparklineIn7dCopyWith<$Res>? get sparklineIn7d;

}
/// @nodoc
class __$RwaTokenizedMarketDataCopyWithImpl<$Res>
    implements _$RwaTokenizedMarketDataCopyWith<$Res> {
  __$RwaTokenizedMarketDataCopyWithImpl(this._self, this._then);

  final _RwaTokenizedMarketData _self;
  final $Res Function(_RwaTokenizedMarketData) _then;

/// Create a copy of RwaTokenizedMarketData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPrice = freezed,Object? marketCap = freezed,Object? totalVolume = freezed,Object? high24h = freezed,Object? low24h = freezed,Object? priceChange24h = freezed,Object? priceChangePercentage24h = freezed,Object? marketCapChange24h = freezed,Object? marketCapChangePercentage24h = freezed,Object? lastUpdated = freezed,Object? sparklineIn7d = freezed,Object? priceChangePercentage1hInCurrency = freezed,Object? priceChangePercentage24hInCurrency = freezed,Object? priceChangePercentage7dInCurrency = freezed,Object? priceChangePercentage14dInCurrency = freezed,Object? priceChangePercentage30dInCurrency = freezed,Object? priceChangePercentage200dInCurrency = freezed,Object? priceChangePercentage1yInCurrency = freezed,}) {
  return _then(_RwaTokenizedMarketData(
currentPrice: freezed == currentPrice ? _self.currentPrice : currentPrice // ignore: cast_nullable_to_non_nullable
as double?,marketCap: freezed == marketCap ? _self.marketCap : marketCap // ignore: cast_nullable_to_non_nullable
as double?,totalVolume: freezed == totalVolume ? _self.totalVolume : totalVolume // ignore: cast_nullable_to_non_nullable
as double?,high24h: freezed == high24h ? _self.high24h : high24h // ignore: cast_nullable_to_non_nullable
as double?,low24h: freezed == low24h ? _self.low24h : low24h // ignore: cast_nullable_to_non_nullable
as double?,priceChange24h: freezed == priceChange24h ? _self.priceChange24h : priceChange24h // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage24h: freezed == priceChangePercentage24h ? _self.priceChangePercentage24h : priceChangePercentage24h // ignore: cast_nullable_to_non_nullable
as double?,marketCapChange24h: freezed == marketCapChange24h ? _self.marketCapChange24h : marketCapChange24h // ignore: cast_nullable_to_non_nullable
as double?,marketCapChangePercentage24h: freezed == marketCapChangePercentage24h ? _self.marketCapChangePercentage24h : marketCapChangePercentage24h // ignore: cast_nullable_to_non_nullable
as double?,lastUpdated: freezed == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime?,sparklineIn7d: freezed == sparklineIn7d ? _self.sparklineIn7d : sparklineIn7d // ignore: cast_nullable_to_non_nullable
as RwaSparklineIn7d?,priceChangePercentage1hInCurrency: freezed == priceChangePercentage1hInCurrency ? _self.priceChangePercentage1hInCurrency : priceChangePercentage1hInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage24hInCurrency: freezed == priceChangePercentage24hInCurrency ? _self.priceChangePercentage24hInCurrency : priceChangePercentage24hInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage7dInCurrency: freezed == priceChangePercentage7dInCurrency ? _self.priceChangePercentage7dInCurrency : priceChangePercentage7dInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage14dInCurrency: freezed == priceChangePercentage14dInCurrency ? _self.priceChangePercentage14dInCurrency : priceChangePercentage14dInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage30dInCurrency: freezed == priceChangePercentage30dInCurrency ? _self.priceChangePercentage30dInCurrency : priceChangePercentage30dInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage200dInCurrency: freezed == priceChangePercentage200dInCurrency ? _self.priceChangePercentage200dInCurrency : priceChangePercentage200dInCurrency // ignore: cast_nullable_to_non_nullable
as double?,priceChangePercentage1yInCurrency: freezed == priceChangePercentage1yInCurrency ? _self.priceChangePercentage1yInCurrency : priceChangePercentage1yInCurrency // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of RwaTokenizedMarketData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RwaSparklineIn7dCopyWith<$Res>? get sparklineIn7d {
    if (_self.sparklineIn7d == null) {
    return null;
  }

  return $RwaSparklineIn7dCopyWith<$Res>(_self.sparklineIn7d!, (value) {
    return _then(_self.copyWith(sparklineIn7d: value));
  });
}
}


/// @nodoc
mixin _$RwaSparklineIn7d {

 List<double> get price;
/// Create a copy of RwaSparklineIn7d
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RwaSparklineIn7dCopyWith<RwaSparklineIn7d> get copyWith => _$RwaSparklineIn7dCopyWithImpl<RwaSparklineIn7d>(this as RwaSparklineIn7d, _$identity);

  /// Serializes this RwaSparklineIn7d to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RwaSparklineIn7d;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RwaSparklineIn7d&&const DeepCollectionEquality().equals(other.price, _this.price));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RwaSparklineIn7d;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.price));
}

@override
String toString() {
  final _this = this as RwaSparklineIn7d;
  return 'RwaSparklineIn7d(price: ${_this.price})';
}


}

/// @nodoc
abstract mixin class $RwaSparklineIn7dCopyWith<$Res>  {
  factory $RwaSparklineIn7dCopyWith(RwaSparklineIn7d value, $Res Function(RwaSparklineIn7d) _then) = _$RwaSparklineIn7dCopyWithImpl;
@useResult
$Res call({
 List<double> price
});




}
/// @nodoc
class _$RwaSparklineIn7dCopyWithImpl<$Res>
    implements $RwaSparklineIn7dCopyWith<$Res> {
  _$RwaSparklineIn7dCopyWithImpl(this._self, this._then);

  final RwaSparklineIn7d _self;
  final $Res Function(RwaSparklineIn7d) _then;

/// Create a copy of RwaSparklineIn7d
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? price = null,}) {
  return _then(RwaSparklineIn7d(
price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}

}


/// Adds pattern-matching-related methods to [RwaSparklineIn7d].
extension RwaSparklineIn7dPatterns on RwaSparklineIn7d {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RwaSparklineIn7d value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RwaSparklineIn7d() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RwaSparklineIn7d value)  $default,){
final _that = this;
switch (_that) {
case _RwaSparklineIn7d():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RwaSparklineIn7d value)?  $default,){
final _that = this;
switch (_that) {
case _RwaSparklineIn7d() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<double> price)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RwaSparklineIn7d() when $default != null:
return $default(_that.price);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<double> price)  $default,) {final _that = this;
switch (_that) {
case _RwaSparklineIn7d():
return $default(_that.price);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<double> price)?  $default,) {final _that = this;
switch (_that) {
case _RwaSparklineIn7d() when $default != null:
return $default(_that.price);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RwaSparklineIn7d implements RwaSparklineIn7d {
  const _RwaSparklineIn7d({ List<double> price = const <double>[]}): _price = price;
  factory _RwaSparklineIn7d.fromJson(Map<String, dynamic> json) => _$RwaSparklineIn7dFromJson(json);

 final  List<double> _price;
@override@JsonKey() List<double> get price {
  if (_price is EqualUnmodifiableListView) return _price;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_price);
}


/// Create a copy of RwaSparklineIn7d
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RwaSparklineIn7dCopyWith<_RwaSparklineIn7d> get copyWith => __$RwaSparklineIn7dCopyWithImpl<_RwaSparklineIn7d>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RwaSparklineIn7dToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RwaSparklineIn7d&&const DeepCollectionEquality().equals(other.price, _price));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_price));
}

@override
String toString() {
    return 'RwaSparklineIn7d(price: $price)';
}


}

/// @nodoc
abstract mixin class _$RwaSparklineIn7dCopyWith<$Res> implements $RwaSparklineIn7dCopyWith<$Res> {
  factory _$RwaSparklineIn7dCopyWith(_RwaSparklineIn7d value, $Res Function(_RwaSparklineIn7d) _then) = __$RwaSparklineIn7dCopyWithImpl;
@override @useResult
$Res call({
 List<double> price
});




}
/// @nodoc
class __$RwaSparklineIn7dCopyWithImpl<$Res>
    implements _$RwaSparklineIn7dCopyWith<$Res> {
  __$RwaSparklineIn7dCopyWithImpl(this._self, this._then);

  final _RwaSparklineIn7d _self;
  final $Res Function(_RwaSparklineIn7d) _then;

/// Create a copy of RwaSparklineIn7d
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? price = null,}) {
  return _then(_RwaSparklineIn7d(
price: null == price ? _self._price : price // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}


}

// dart format on
