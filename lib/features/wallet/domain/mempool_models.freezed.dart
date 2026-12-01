// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mempool_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MempoolAddressStats {

@JsonKey(name: 'chain_stats') MempoolStats get chainStats;@JsonKey(name: 'mempool_stats') MempoolStats get mempoolStats;
/// Create a copy of MempoolAddressStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MempoolAddressStatsCopyWith<MempoolAddressStats> get copyWith => _$MempoolAddressStatsCopyWithImpl<MempoolAddressStats>(this as MempoolAddressStats, _$identity);

  /// Serializes this MempoolAddressStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MempoolAddressStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MempoolAddressStats&&(identical(other.chainStats, _this.chainStats) || other.chainStats == _this.chainStats)&&(identical(other.mempoolStats, _this.mempoolStats) || other.mempoolStats == _this.mempoolStats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MempoolAddressStats;
  return Object.hash(runtimeType,_this.chainStats,_this.mempoolStats);
}

@override
String toString() {
  final _this = this as MempoolAddressStats;
  return 'MempoolAddressStats(chainStats: ${_this.chainStats}, mempoolStats: ${_this.mempoolStats})';
}


}

/// @nodoc
abstract mixin class $MempoolAddressStatsCopyWith<$Res>  {
  factory $MempoolAddressStatsCopyWith(MempoolAddressStats value, $Res Function(MempoolAddressStats) _then) = _$MempoolAddressStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'chain_stats') MempoolStats chainStats,@JsonKey(name: 'mempool_stats') MempoolStats mempoolStats
});


$MempoolStatsCopyWith<$Res> get chainStats;$MempoolStatsCopyWith<$Res> get mempoolStats;

}
/// @nodoc
class _$MempoolAddressStatsCopyWithImpl<$Res>
    implements $MempoolAddressStatsCopyWith<$Res> {
  _$MempoolAddressStatsCopyWithImpl(this._self, this._then);

  final MempoolAddressStats _self;
  final $Res Function(MempoolAddressStats) _then;

/// Create a copy of MempoolAddressStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chainStats = null,Object? mempoolStats = null,}) {
  return _then(MempoolAddressStats(
chainStats: null == chainStats ? _self.chainStats : chainStats // ignore: cast_nullable_to_non_nullable
as MempoolStats,mempoolStats: null == mempoolStats ? _self.mempoolStats : mempoolStats // ignore: cast_nullable_to_non_nullable
as MempoolStats,
  ));
}
/// Create a copy of MempoolAddressStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MempoolStatsCopyWith<$Res> get chainStats {
  
  return $MempoolStatsCopyWith<$Res>(_self.chainStats, (value) {
    return _then(_self.copyWith(chainStats: value));
  });
}/// Create a copy of MempoolAddressStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MempoolStatsCopyWith<$Res> get mempoolStats {
  
  return $MempoolStatsCopyWith<$Res>(_self.mempoolStats, (value) {
    return _then(_self.copyWith(mempoolStats: value));
  });
}
}


/// Adds pattern-matching-related methods to [MempoolAddressStats].
extension MempoolAddressStatsPatterns on MempoolAddressStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MempoolAddressStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MempoolAddressStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MempoolAddressStats value)  $default,){
final _that = this;
switch (_that) {
case _MempoolAddressStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MempoolAddressStats value)?  $default,){
final _that = this;
switch (_that) {
case _MempoolAddressStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'chain_stats')  MempoolStats chainStats, @JsonKey(name: 'mempool_stats')  MempoolStats mempoolStats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MempoolAddressStats() when $default != null:
return $default(_that.chainStats,_that.mempoolStats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'chain_stats')  MempoolStats chainStats, @JsonKey(name: 'mempool_stats')  MempoolStats mempoolStats)  $default,) {final _that = this;
switch (_that) {
case _MempoolAddressStats():
return $default(_that.chainStats,_that.mempoolStats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'chain_stats')  MempoolStats chainStats, @JsonKey(name: 'mempool_stats')  MempoolStats mempoolStats)?  $default,) {final _that = this;
switch (_that) {
case _MempoolAddressStats() when $default != null:
return $default(_that.chainStats,_that.mempoolStats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MempoolAddressStats implements MempoolAddressStats {
  const _MempoolAddressStats({@JsonKey(name: 'chain_stats') this.chainStats = const MempoolStats(), @JsonKey(name: 'mempool_stats') this.mempoolStats = const MempoolStats()});
  factory _MempoolAddressStats.fromJson(Map<String, dynamic> json) => _$MempoolAddressStatsFromJson(json);

@override@JsonKey(name: 'chain_stats') final  MempoolStats chainStats;
@override@JsonKey(name: 'mempool_stats') final  MempoolStats mempoolStats;

/// Create a copy of MempoolAddressStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MempoolAddressStatsCopyWith<_MempoolAddressStats> get copyWith => __$MempoolAddressStatsCopyWithImpl<_MempoolAddressStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MempoolAddressStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MempoolAddressStats&&(identical(other.chainStats, chainStats) || other.chainStats == chainStats)&&(identical(other.mempoolStats, mempoolStats) || other.mempoolStats == mempoolStats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chainStats,mempoolStats);
}

@override
String toString() {
    return 'MempoolAddressStats(chainStats: $chainStats, mempoolStats: $mempoolStats)';
}


}

/// @nodoc
abstract mixin class _$MempoolAddressStatsCopyWith<$Res> implements $MempoolAddressStatsCopyWith<$Res> {
  factory _$MempoolAddressStatsCopyWith(_MempoolAddressStats value, $Res Function(_MempoolAddressStats) _then) = __$MempoolAddressStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'chain_stats') MempoolStats chainStats,@JsonKey(name: 'mempool_stats') MempoolStats mempoolStats
});


@override $MempoolStatsCopyWith<$Res> get chainStats;@override $MempoolStatsCopyWith<$Res> get mempoolStats;

}
/// @nodoc
class __$MempoolAddressStatsCopyWithImpl<$Res>
    implements _$MempoolAddressStatsCopyWith<$Res> {
  __$MempoolAddressStatsCopyWithImpl(this._self, this._then);

  final _MempoolAddressStats _self;
  final $Res Function(_MempoolAddressStats) _then;

/// Create a copy of MempoolAddressStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainStats = null,Object? mempoolStats = null,}) {
  return _then(_MempoolAddressStats(
chainStats: null == chainStats ? _self.chainStats : chainStats // ignore: cast_nullable_to_non_nullable
as MempoolStats,mempoolStats: null == mempoolStats ? _self.mempoolStats : mempoolStats // ignore: cast_nullable_to_non_nullable
as MempoolStats,
  ));
}

/// Create a copy of MempoolAddressStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MempoolStatsCopyWith<$Res> get chainStats {
  
  return $MempoolStatsCopyWith<$Res>(_self.chainStats, (value) {
    return _then(_self.copyWith(chainStats: value));
  });
}/// Create a copy of MempoolAddressStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MempoolStatsCopyWith<$Res> get mempoolStats {
  
  return $MempoolStatsCopyWith<$Res>(_self.mempoolStats, (value) {
    return _then(_self.copyWith(mempoolStats: value));
  });
}
}


/// @nodoc
mixin _$MempoolStats {

@JsonKey(name: 'funded_txo_sum', fromJson: _asInt) int get fundedTxoSum;@JsonKey(name: 'spent_txo_sum', fromJson: _asInt) int get spentTxoSum;
/// Create a copy of MempoolStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MempoolStatsCopyWith<MempoolStats> get copyWith => _$MempoolStatsCopyWithImpl<MempoolStats>(this as MempoolStats, _$identity);

  /// Serializes this MempoolStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MempoolStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MempoolStats&&(identical(other.fundedTxoSum, _this.fundedTxoSum) || other.fundedTxoSum == _this.fundedTxoSum)&&(identical(other.spentTxoSum, _this.spentTxoSum) || other.spentTxoSum == _this.spentTxoSum));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MempoolStats;
  return Object.hash(runtimeType,_this.fundedTxoSum,_this.spentTxoSum);
}

@override
String toString() {
  final _this = this as MempoolStats;
  return 'MempoolStats(fundedTxoSum: ${_this.fundedTxoSum}, spentTxoSum: ${_this.spentTxoSum})';
}


}

/// @nodoc
abstract mixin class $MempoolStatsCopyWith<$Res>  {
  factory $MempoolStatsCopyWith(MempoolStats value, $Res Function(MempoolStats) _then) = _$MempoolStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'funded_txo_sum', fromJson: _asInt) int fundedTxoSum,@JsonKey(name: 'spent_txo_sum', fromJson: _asInt) int spentTxoSum
});




}
/// @nodoc
class _$MempoolStatsCopyWithImpl<$Res>
    implements $MempoolStatsCopyWith<$Res> {
  _$MempoolStatsCopyWithImpl(this._self, this._then);

  final MempoolStats _self;
  final $Res Function(MempoolStats) _then;

/// Create a copy of MempoolStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fundedTxoSum = null,Object? spentTxoSum = null,}) {
  return _then(MempoolStats(
fundedTxoSum: null == fundedTxoSum ? _self.fundedTxoSum : fundedTxoSum // ignore: cast_nullable_to_non_nullable
as int,spentTxoSum: null == spentTxoSum ? _self.spentTxoSum : spentTxoSum // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MempoolStats].
extension MempoolStatsPatterns on MempoolStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MempoolStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MempoolStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MempoolStats value)  $default,){
final _that = this;
switch (_that) {
case _MempoolStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MempoolStats value)?  $default,){
final _that = this;
switch (_that) {
case _MempoolStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'funded_txo_sum', fromJson: _asInt)  int fundedTxoSum, @JsonKey(name: 'spent_txo_sum', fromJson: _asInt)  int spentTxoSum)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MempoolStats() when $default != null:
return $default(_that.fundedTxoSum,_that.spentTxoSum);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'funded_txo_sum', fromJson: _asInt)  int fundedTxoSum, @JsonKey(name: 'spent_txo_sum', fromJson: _asInt)  int spentTxoSum)  $default,) {final _that = this;
switch (_that) {
case _MempoolStats():
return $default(_that.fundedTxoSum,_that.spentTxoSum);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'funded_txo_sum', fromJson: _asInt)  int fundedTxoSum, @JsonKey(name: 'spent_txo_sum', fromJson: _asInt)  int spentTxoSum)?  $default,) {final _that = this;
switch (_that) {
case _MempoolStats() when $default != null:
return $default(_that.fundedTxoSum,_that.spentTxoSum);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MempoolStats implements MempoolStats {
  const _MempoolStats({@JsonKey(name: 'funded_txo_sum', fromJson: _asInt) this.fundedTxoSum = 0, @JsonKey(name: 'spent_txo_sum', fromJson: _asInt) this.spentTxoSum = 0});
  factory _MempoolStats.fromJson(Map<String, dynamic> json) => _$MempoolStatsFromJson(json);

@override@JsonKey(name: 'funded_txo_sum', fromJson: _asInt) final  int fundedTxoSum;
@override@JsonKey(name: 'spent_txo_sum', fromJson: _asInt) final  int spentTxoSum;

/// Create a copy of MempoolStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MempoolStatsCopyWith<_MempoolStats> get copyWith => __$MempoolStatsCopyWithImpl<_MempoolStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MempoolStatsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MempoolStats&&(identical(other.fundedTxoSum, fundedTxoSum) || other.fundedTxoSum == fundedTxoSum)&&(identical(other.spentTxoSum, spentTxoSum) || other.spentTxoSum == spentTxoSum));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fundedTxoSum,spentTxoSum);
}

@override
String toString() {
    return 'MempoolStats(fundedTxoSum: $fundedTxoSum, spentTxoSum: $spentTxoSum)';
}


}

/// @nodoc
abstract mixin class _$MempoolStatsCopyWith<$Res> implements $MempoolStatsCopyWith<$Res> {
  factory _$MempoolStatsCopyWith(_MempoolStats value, $Res Function(_MempoolStats) _then) = __$MempoolStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'funded_txo_sum', fromJson: _asInt) int fundedTxoSum,@JsonKey(name: 'spent_txo_sum', fromJson: _asInt) int spentTxoSum
});




}
/// @nodoc
class __$MempoolStatsCopyWithImpl<$Res>
    implements _$MempoolStatsCopyWith<$Res> {
  __$MempoolStatsCopyWithImpl(this._self, this._then);

  final _MempoolStats _self;
  final $Res Function(_MempoolStats) _then;

/// Create a copy of MempoolStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fundedTxoSum = null,Object? spentTxoSum = null,}) {
  return _then(_MempoolStats(
fundedTxoSum: null == fundedTxoSum ? _self.fundedTxoSum : fundedTxoSum // ignore: cast_nullable_to_non_nullable
as int,spentTxoSum: null == spentTxoSum ? _self.spentTxoSum : spentTxoSum // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MempoolTx {

@JsonKey(fromJson: _asString) String get txid; List<MempoolVout> get vout; List<MempoolVin> get vin; MempoolTxStatus get status;
/// Create a copy of MempoolTx
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MempoolTxCopyWith<MempoolTx> get copyWith => _$MempoolTxCopyWithImpl<MempoolTx>(this as MempoolTx, _$identity);

  /// Serializes this MempoolTx to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MempoolTx;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MempoolTx&&(identical(other.txid, _this.txid) || other.txid == _this.txid)&&const DeepCollectionEquality().equals(other.vout, _this.vout)&&const DeepCollectionEquality().equals(other.vin, _this.vin)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MempoolTx;
  return Object.hash(runtimeType,_this.txid,const DeepCollectionEquality().hash(_this.vout),const DeepCollectionEquality().hash(_this.vin),_this.status);
}

@override
String toString() {
  final _this = this as MempoolTx;
  return 'MempoolTx(txid: ${_this.txid}, vout: ${_this.vout}, vin: ${_this.vin}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $MempoolTxCopyWith<$Res>  {
  factory $MempoolTxCopyWith(MempoolTx value, $Res Function(MempoolTx) _then) = _$MempoolTxCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _asString) String txid, List<MempoolVout> vout, List<MempoolVin> vin, MempoolTxStatus status
});


$MempoolTxStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$MempoolTxCopyWithImpl<$Res>
    implements $MempoolTxCopyWith<$Res> {
  _$MempoolTxCopyWithImpl(this._self, this._then);

  final MempoolTx _self;
  final $Res Function(MempoolTx) _then;

/// Create a copy of MempoolTx
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? txid = null,Object? vout = null,Object? vin = null,Object? status = null,}) {
  return _then(MempoolTx(
txid: null == txid ? _self.txid : txid // ignore: cast_nullable_to_non_nullable
as String,vout: null == vout ? _self.vout : vout // ignore: cast_nullable_to_non_nullable
as List<MempoolVout>,vin: null == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as List<MempoolVin>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MempoolTxStatus,
  ));
}
/// Create a copy of MempoolTx
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MempoolTxStatusCopyWith<$Res> get status {
  
  return $MempoolTxStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [MempoolTx].
extension MempoolTxPatterns on MempoolTx {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MempoolTx value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MempoolTx() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MempoolTx value)  $default,){
final _that = this;
switch (_that) {
case _MempoolTx():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MempoolTx value)?  $default,){
final _that = this;
switch (_that) {
case _MempoolTx() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _asString)  String txid,  List<MempoolVout> vout,  List<MempoolVin> vin,  MempoolTxStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MempoolTx() when $default != null:
return $default(_that.txid,_that.vout,_that.vin,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _asString)  String txid,  List<MempoolVout> vout,  List<MempoolVin> vin,  MempoolTxStatus status)  $default,) {final _that = this;
switch (_that) {
case _MempoolTx():
return $default(_that.txid,_that.vout,_that.vin,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _asString)  String txid,  List<MempoolVout> vout,  List<MempoolVin> vin,  MempoolTxStatus status)?  $default,) {final _that = this;
switch (_that) {
case _MempoolTx() when $default != null:
return $default(_that.txid,_that.vout,_that.vin,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MempoolTx implements MempoolTx {
  const _MempoolTx({@JsonKey(fromJson: _asString) this.txid = '',  List<MempoolVout> vout = const <MempoolVout>[],  List<MempoolVin> vin = const <MempoolVin>[], this.status = const MempoolTxStatus()}): _vout = vout,_vin = vin;
  factory _MempoolTx.fromJson(Map<String, dynamic> json) => _$MempoolTxFromJson(json);

@override@JsonKey(fromJson: _asString) final  String txid;
 final  List<MempoolVout> _vout;
@override@JsonKey() List<MempoolVout> get vout {
  if (_vout is EqualUnmodifiableListView) return _vout;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vout);
}

 final  List<MempoolVin> _vin;
@override@JsonKey() List<MempoolVin> get vin {
  if (_vin is EqualUnmodifiableListView) return _vin;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vin);
}

@override@JsonKey() final  MempoolTxStatus status;

/// Create a copy of MempoolTx
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MempoolTxCopyWith<_MempoolTx> get copyWith => __$MempoolTxCopyWithImpl<_MempoolTx>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MempoolTxToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MempoolTx&&(identical(other.txid, txid) || other.txid == txid)&&const DeepCollectionEquality().equals(other.vout, _vout)&&const DeepCollectionEquality().equals(other.vin, _vin)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,txid,const DeepCollectionEquality().hash(_vout),const DeepCollectionEquality().hash(_vin),status);
}

@override
String toString() {
    return 'MempoolTx(txid: $txid, vout: $vout, vin: $vin, status: $status)';
}


}

/// @nodoc
abstract mixin class _$MempoolTxCopyWith<$Res> implements $MempoolTxCopyWith<$Res> {
  factory _$MempoolTxCopyWith(_MempoolTx value, $Res Function(_MempoolTx) _then) = __$MempoolTxCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _asString) String txid, List<MempoolVout> vout, List<MempoolVin> vin, MempoolTxStatus status
});


@override $MempoolTxStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$MempoolTxCopyWithImpl<$Res>
    implements _$MempoolTxCopyWith<$Res> {
  __$MempoolTxCopyWithImpl(this._self, this._then);

  final _MempoolTx _self;
  final $Res Function(_MempoolTx) _then;

/// Create a copy of MempoolTx
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? txid = null,Object? vout = null,Object? vin = null,Object? status = null,}) {
  return _then(_MempoolTx(
txid: null == txid ? _self.txid : txid // ignore: cast_nullable_to_non_nullable
as String,vout: null == vout ? _self._vout : vout // ignore: cast_nullable_to_non_nullable
as List<MempoolVout>,vin: null == vin ? _self._vin : vin // ignore: cast_nullable_to_non_nullable
as List<MempoolVin>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MempoolTxStatus,
  ));
}

/// Create a copy of MempoolTx
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MempoolTxStatusCopyWith<$Res> get status {
  
  return $MempoolTxStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// @nodoc
mixin _$MempoolTxStatus {

 bool get confirmed;@JsonKey(name: 'block_time', fromJson: _asNullableInt) int? get blockTime;
/// Create a copy of MempoolTxStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MempoolTxStatusCopyWith<MempoolTxStatus> get copyWith => _$MempoolTxStatusCopyWithImpl<MempoolTxStatus>(this as MempoolTxStatus, _$identity);

  /// Serializes this MempoolTxStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MempoolTxStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MempoolTxStatus&&(identical(other.confirmed, _this.confirmed) || other.confirmed == _this.confirmed)&&(identical(other.blockTime, _this.blockTime) || other.blockTime == _this.blockTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MempoolTxStatus;
  return Object.hash(runtimeType,_this.confirmed,_this.blockTime);
}

@override
String toString() {
  final _this = this as MempoolTxStatus;
  return 'MempoolTxStatus(confirmed: ${_this.confirmed}, blockTime: ${_this.blockTime})';
}


}

/// @nodoc
abstract mixin class $MempoolTxStatusCopyWith<$Res>  {
  factory $MempoolTxStatusCopyWith(MempoolTxStatus value, $Res Function(MempoolTxStatus) _then) = _$MempoolTxStatusCopyWithImpl;
@useResult
$Res call({
 bool confirmed,@JsonKey(name: 'block_time', fromJson: _asNullableInt) int? blockTime
});




}
/// @nodoc
class _$MempoolTxStatusCopyWithImpl<$Res>
    implements $MempoolTxStatusCopyWith<$Res> {
  _$MempoolTxStatusCopyWithImpl(this._self, this._then);

  final MempoolTxStatus _self;
  final $Res Function(MempoolTxStatus) _then;

/// Create a copy of MempoolTxStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? confirmed = null,Object? blockTime = freezed,}) {
  return _then(MempoolTxStatus(
confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as bool,blockTime: freezed == blockTime ? _self.blockTime : blockTime // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MempoolTxStatus].
extension MempoolTxStatusPatterns on MempoolTxStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MempoolTxStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MempoolTxStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MempoolTxStatus value)  $default,){
final _that = this;
switch (_that) {
case _MempoolTxStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MempoolTxStatus value)?  $default,){
final _that = this;
switch (_that) {
case _MempoolTxStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool confirmed, @JsonKey(name: 'block_time', fromJson: _asNullableInt)  int? blockTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MempoolTxStatus() when $default != null:
return $default(_that.confirmed,_that.blockTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool confirmed, @JsonKey(name: 'block_time', fromJson: _asNullableInt)  int? blockTime)  $default,) {final _that = this;
switch (_that) {
case _MempoolTxStatus():
return $default(_that.confirmed,_that.blockTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool confirmed, @JsonKey(name: 'block_time', fromJson: _asNullableInt)  int? blockTime)?  $default,) {final _that = this;
switch (_that) {
case _MempoolTxStatus() when $default != null:
return $default(_that.confirmed,_that.blockTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MempoolTxStatus implements MempoolTxStatus {
  const _MempoolTxStatus({this.confirmed = false, @JsonKey(name: 'block_time', fromJson: _asNullableInt) this.blockTime});
  factory _MempoolTxStatus.fromJson(Map<String, dynamic> json) => _$MempoolTxStatusFromJson(json);

@override@JsonKey() final  bool confirmed;
@override@JsonKey(name: 'block_time', fromJson: _asNullableInt) final  int? blockTime;

/// Create a copy of MempoolTxStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MempoolTxStatusCopyWith<_MempoolTxStatus> get copyWith => __$MempoolTxStatusCopyWithImpl<_MempoolTxStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MempoolTxStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MempoolTxStatus&&(identical(other.confirmed, confirmed) || other.confirmed == confirmed)&&(identical(other.blockTime, blockTime) || other.blockTime == blockTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,confirmed,blockTime);
}

@override
String toString() {
    return 'MempoolTxStatus(confirmed: $confirmed, blockTime: $blockTime)';
}


}

/// @nodoc
abstract mixin class _$MempoolTxStatusCopyWith<$Res> implements $MempoolTxStatusCopyWith<$Res> {
  factory _$MempoolTxStatusCopyWith(_MempoolTxStatus value, $Res Function(_MempoolTxStatus) _then) = __$MempoolTxStatusCopyWithImpl;
@override @useResult
$Res call({
 bool confirmed,@JsonKey(name: 'block_time', fromJson: _asNullableInt) int? blockTime
});




}
/// @nodoc
class __$MempoolTxStatusCopyWithImpl<$Res>
    implements _$MempoolTxStatusCopyWith<$Res> {
  __$MempoolTxStatusCopyWithImpl(this._self, this._then);

  final _MempoolTxStatus _self;
  final $Res Function(_MempoolTxStatus) _then;

/// Create a copy of MempoolTxStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? confirmed = null,Object? blockTime = freezed,}) {
  return _then(_MempoolTxStatus(
confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as bool,blockTime: freezed == blockTime ? _self.blockTime : blockTime // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MempoolVout {

@JsonKey(name: 'scriptpubkey_address') String? get scriptpubkeyAddress;@JsonKey(fromJson: _asInt) int get value;
/// Create a copy of MempoolVout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MempoolVoutCopyWith<MempoolVout> get copyWith => _$MempoolVoutCopyWithImpl<MempoolVout>(this as MempoolVout, _$identity);

  /// Serializes this MempoolVout to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MempoolVout;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MempoolVout&&(identical(other.scriptpubkeyAddress, _this.scriptpubkeyAddress) || other.scriptpubkeyAddress == _this.scriptpubkeyAddress)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MempoolVout;
  return Object.hash(runtimeType,_this.scriptpubkeyAddress,_this.value);
}

@override
String toString() {
  final _this = this as MempoolVout;
  return 'MempoolVout(scriptpubkeyAddress: ${_this.scriptpubkeyAddress}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $MempoolVoutCopyWith<$Res>  {
  factory $MempoolVoutCopyWith(MempoolVout value, $Res Function(MempoolVout) _then) = _$MempoolVoutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'scriptpubkey_address') String? scriptpubkeyAddress,@JsonKey(fromJson: _asInt) int value
});




}
/// @nodoc
class _$MempoolVoutCopyWithImpl<$Res>
    implements $MempoolVoutCopyWith<$Res> {
  _$MempoolVoutCopyWithImpl(this._self, this._then);

  final MempoolVout _self;
  final $Res Function(MempoolVout) _then;

/// Create a copy of MempoolVout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scriptpubkeyAddress = freezed,Object? value = null,}) {
  return _then(MempoolVout(
scriptpubkeyAddress: freezed == scriptpubkeyAddress ? _self.scriptpubkeyAddress : scriptpubkeyAddress // ignore: cast_nullable_to_non_nullable
as String?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MempoolVout].
extension MempoolVoutPatterns on MempoolVout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MempoolVout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MempoolVout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MempoolVout value)  $default,){
final _that = this;
switch (_that) {
case _MempoolVout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MempoolVout value)?  $default,){
final _that = this;
switch (_that) {
case _MempoolVout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'scriptpubkey_address')  String? scriptpubkeyAddress, @JsonKey(fromJson: _asInt)  int value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MempoolVout() when $default != null:
return $default(_that.scriptpubkeyAddress,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'scriptpubkey_address')  String? scriptpubkeyAddress, @JsonKey(fromJson: _asInt)  int value)  $default,) {final _that = this;
switch (_that) {
case _MempoolVout():
return $default(_that.scriptpubkeyAddress,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'scriptpubkey_address')  String? scriptpubkeyAddress, @JsonKey(fromJson: _asInt)  int value)?  $default,) {final _that = this;
switch (_that) {
case _MempoolVout() when $default != null:
return $default(_that.scriptpubkeyAddress,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MempoolVout implements MempoolVout {
  const _MempoolVout({@JsonKey(name: 'scriptpubkey_address') this.scriptpubkeyAddress, @JsonKey(fromJson: _asInt) this.value = 0});
  factory _MempoolVout.fromJson(Map<String, dynamic> json) => _$MempoolVoutFromJson(json);

@override@JsonKey(name: 'scriptpubkey_address') final  String? scriptpubkeyAddress;
@override@JsonKey(fromJson: _asInt) final  int value;

/// Create a copy of MempoolVout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MempoolVoutCopyWith<_MempoolVout> get copyWith => __$MempoolVoutCopyWithImpl<_MempoolVout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MempoolVoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MempoolVout&&(identical(other.scriptpubkeyAddress, scriptpubkeyAddress) || other.scriptpubkeyAddress == scriptpubkeyAddress)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,scriptpubkeyAddress,value);
}

@override
String toString() {
    return 'MempoolVout(scriptpubkeyAddress: $scriptpubkeyAddress, value: $value)';
}


}

/// @nodoc
abstract mixin class _$MempoolVoutCopyWith<$Res> implements $MempoolVoutCopyWith<$Res> {
  factory _$MempoolVoutCopyWith(_MempoolVout value, $Res Function(_MempoolVout) _then) = __$MempoolVoutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'scriptpubkey_address') String? scriptpubkeyAddress,@JsonKey(fromJson: _asInt) int value
});




}
/// @nodoc
class __$MempoolVoutCopyWithImpl<$Res>
    implements _$MempoolVoutCopyWith<$Res> {
  __$MempoolVoutCopyWithImpl(this._self, this._then);

  final _MempoolVout _self;
  final $Res Function(_MempoolVout) _then;

/// Create a copy of MempoolVout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scriptpubkeyAddress = freezed,Object? value = null,}) {
  return _then(_MempoolVout(
scriptpubkeyAddress: freezed == scriptpubkeyAddress ? _self.scriptpubkeyAddress : scriptpubkeyAddress // ignore: cast_nullable_to_non_nullable
as String?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MempoolVin {

 MempoolPrevout? get prevout;
/// Create a copy of MempoolVin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MempoolVinCopyWith<MempoolVin> get copyWith => _$MempoolVinCopyWithImpl<MempoolVin>(this as MempoolVin, _$identity);

  /// Serializes this MempoolVin to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MempoolVin;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MempoolVin&&(identical(other.prevout, _this.prevout) || other.prevout == _this.prevout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MempoolVin;
  return Object.hash(runtimeType,_this.prevout);
}

@override
String toString() {
  final _this = this as MempoolVin;
  return 'MempoolVin(prevout: ${_this.prevout})';
}


}

/// @nodoc
abstract mixin class $MempoolVinCopyWith<$Res>  {
  factory $MempoolVinCopyWith(MempoolVin value, $Res Function(MempoolVin) _then) = _$MempoolVinCopyWithImpl;
@useResult
$Res call({
 MempoolPrevout? prevout
});


$MempoolPrevoutCopyWith<$Res>? get prevout;

}
/// @nodoc
class _$MempoolVinCopyWithImpl<$Res>
    implements $MempoolVinCopyWith<$Res> {
  _$MempoolVinCopyWithImpl(this._self, this._then);

  final MempoolVin _self;
  final $Res Function(MempoolVin) _then;

/// Create a copy of MempoolVin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? prevout = freezed,}) {
  return _then(MempoolVin(
prevout: freezed == prevout ? _self.prevout : prevout // ignore: cast_nullable_to_non_nullable
as MempoolPrevout?,
  ));
}
/// Create a copy of MempoolVin
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MempoolPrevoutCopyWith<$Res>? get prevout {
    if (_self.prevout == null) {
    return null;
  }

  return $MempoolPrevoutCopyWith<$Res>(_self.prevout!, (value) {
    return _then(_self.copyWith(prevout: value));
  });
}
}


/// Adds pattern-matching-related methods to [MempoolVin].
extension MempoolVinPatterns on MempoolVin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MempoolVin value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MempoolVin() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MempoolVin value)  $default,){
final _that = this;
switch (_that) {
case _MempoolVin():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MempoolVin value)?  $default,){
final _that = this;
switch (_that) {
case _MempoolVin() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MempoolPrevout? prevout)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MempoolVin() when $default != null:
return $default(_that.prevout);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MempoolPrevout? prevout)  $default,) {final _that = this;
switch (_that) {
case _MempoolVin():
return $default(_that.prevout);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MempoolPrevout? prevout)?  $default,) {final _that = this;
switch (_that) {
case _MempoolVin() when $default != null:
return $default(_that.prevout);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MempoolVin implements MempoolVin {
  const _MempoolVin({this.prevout});
  factory _MempoolVin.fromJson(Map<String, dynamic> json) => _$MempoolVinFromJson(json);

@override final  MempoolPrevout? prevout;

/// Create a copy of MempoolVin
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MempoolVinCopyWith<_MempoolVin> get copyWith => __$MempoolVinCopyWithImpl<_MempoolVin>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MempoolVinToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MempoolVin&&(identical(other.prevout, prevout) || other.prevout == prevout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,prevout);
}

@override
String toString() {
    return 'MempoolVin(prevout: $prevout)';
}


}

/// @nodoc
abstract mixin class _$MempoolVinCopyWith<$Res> implements $MempoolVinCopyWith<$Res> {
  factory _$MempoolVinCopyWith(_MempoolVin value, $Res Function(_MempoolVin) _then) = __$MempoolVinCopyWithImpl;
@override @useResult
$Res call({
 MempoolPrevout? prevout
});


@override $MempoolPrevoutCopyWith<$Res>? get prevout;

}
/// @nodoc
class __$MempoolVinCopyWithImpl<$Res>
    implements _$MempoolVinCopyWith<$Res> {
  __$MempoolVinCopyWithImpl(this._self, this._then);

  final _MempoolVin _self;
  final $Res Function(_MempoolVin) _then;

/// Create a copy of MempoolVin
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prevout = freezed,}) {
  return _then(_MempoolVin(
prevout: freezed == prevout ? _self.prevout : prevout // ignore: cast_nullable_to_non_nullable
as MempoolPrevout?,
  ));
}

/// Create a copy of MempoolVin
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MempoolPrevoutCopyWith<$Res>? get prevout {
    if (_self.prevout == null) {
    return null;
  }

  return $MempoolPrevoutCopyWith<$Res>(_self.prevout!, (value) {
    return _then(_self.copyWith(prevout: value));
  });
}
}


/// @nodoc
mixin _$MempoolPrevout {

@JsonKey(name: 'scriptpubkey_address') String? get scriptpubkeyAddress;@JsonKey(fromJson: _asInt) int get value;
/// Create a copy of MempoolPrevout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MempoolPrevoutCopyWith<MempoolPrevout> get copyWith => _$MempoolPrevoutCopyWithImpl<MempoolPrevout>(this as MempoolPrevout, _$identity);

  /// Serializes this MempoolPrevout to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MempoolPrevout;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MempoolPrevout&&(identical(other.scriptpubkeyAddress, _this.scriptpubkeyAddress) || other.scriptpubkeyAddress == _this.scriptpubkeyAddress)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MempoolPrevout;
  return Object.hash(runtimeType,_this.scriptpubkeyAddress,_this.value);
}

@override
String toString() {
  final _this = this as MempoolPrevout;
  return 'MempoolPrevout(scriptpubkeyAddress: ${_this.scriptpubkeyAddress}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $MempoolPrevoutCopyWith<$Res>  {
  factory $MempoolPrevoutCopyWith(MempoolPrevout value, $Res Function(MempoolPrevout) _then) = _$MempoolPrevoutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'scriptpubkey_address') String? scriptpubkeyAddress,@JsonKey(fromJson: _asInt) int value
});




}
/// @nodoc
class _$MempoolPrevoutCopyWithImpl<$Res>
    implements $MempoolPrevoutCopyWith<$Res> {
  _$MempoolPrevoutCopyWithImpl(this._self, this._then);

  final MempoolPrevout _self;
  final $Res Function(MempoolPrevout) _then;

/// Create a copy of MempoolPrevout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scriptpubkeyAddress = freezed,Object? value = null,}) {
  return _then(MempoolPrevout(
scriptpubkeyAddress: freezed == scriptpubkeyAddress ? _self.scriptpubkeyAddress : scriptpubkeyAddress // ignore: cast_nullable_to_non_nullable
as String?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MempoolPrevout].
extension MempoolPrevoutPatterns on MempoolPrevout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MempoolPrevout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MempoolPrevout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MempoolPrevout value)  $default,){
final _that = this;
switch (_that) {
case _MempoolPrevout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MempoolPrevout value)?  $default,){
final _that = this;
switch (_that) {
case _MempoolPrevout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'scriptpubkey_address')  String? scriptpubkeyAddress, @JsonKey(fromJson: _asInt)  int value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MempoolPrevout() when $default != null:
return $default(_that.scriptpubkeyAddress,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'scriptpubkey_address')  String? scriptpubkeyAddress, @JsonKey(fromJson: _asInt)  int value)  $default,) {final _that = this;
switch (_that) {
case _MempoolPrevout():
return $default(_that.scriptpubkeyAddress,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'scriptpubkey_address')  String? scriptpubkeyAddress, @JsonKey(fromJson: _asInt)  int value)?  $default,) {final _that = this;
switch (_that) {
case _MempoolPrevout() when $default != null:
return $default(_that.scriptpubkeyAddress,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MempoolPrevout implements MempoolPrevout {
  const _MempoolPrevout({@JsonKey(name: 'scriptpubkey_address') this.scriptpubkeyAddress, @JsonKey(fromJson: _asInt) this.value = 0});
  factory _MempoolPrevout.fromJson(Map<String, dynamic> json) => _$MempoolPrevoutFromJson(json);

@override@JsonKey(name: 'scriptpubkey_address') final  String? scriptpubkeyAddress;
@override@JsonKey(fromJson: _asInt) final  int value;

/// Create a copy of MempoolPrevout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MempoolPrevoutCopyWith<_MempoolPrevout> get copyWith => __$MempoolPrevoutCopyWithImpl<_MempoolPrevout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MempoolPrevoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MempoolPrevout&&(identical(other.scriptpubkeyAddress, scriptpubkeyAddress) || other.scriptpubkeyAddress == scriptpubkeyAddress)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,scriptpubkeyAddress,value);
}

@override
String toString() {
    return 'MempoolPrevout(scriptpubkeyAddress: $scriptpubkeyAddress, value: $value)';
}


}

/// @nodoc
abstract mixin class _$MempoolPrevoutCopyWith<$Res> implements $MempoolPrevoutCopyWith<$Res> {
  factory _$MempoolPrevoutCopyWith(_MempoolPrevout value, $Res Function(_MempoolPrevout) _then) = __$MempoolPrevoutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'scriptpubkey_address') String? scriptpubkeyAddress,@JsonKey(fromJson: _asInt) int value
});




}
/// @nodoc
class __$MempoolPrevoutCopyWithImpl<$Res>
    implements _$MempoolPrevoutCopyWith<$Res> {
  __$MempoolPrevoutCopyWithImpl(this._self, this._then);

  final _MempoolPrevout _self;
  final $Res Function(_MempoolPrevout) _then;

/// Create a copy of MempoolPrevout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scriptpubkeyAddress = freezed,Object? value = null,}) {
  return _then(_MempoolPrevout(
scriptpubkeyAddress: freezed == scriptpubkeyAddress ? _self.scriptpubkeyAddress : scriptpubkeyAddress // ignore: cast_nullable_to_non_nullable
as String?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
