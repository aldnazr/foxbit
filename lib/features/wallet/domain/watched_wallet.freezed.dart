// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watched_wallet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WatchedWallet {

 String get id; String get label; Chain get chain; String get address; DateTime get addedAt;
/// Create a copy of WatchedWallet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchedWalletCopyWith<WatchedWallet> get copyWith => _$WatchedWalletCopyWithImpl<WatchedWallet>(this as WatchedWallet, _$identity);

  /// Serializes this WatchedWallet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WatchedWallet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchedWallet&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.chain, _this.chain) || other.chain == _this.chain)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.addedAt, _this.addedAt) || other.addedAt == _this.addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WatchedWallet;
  return Object.hash(runtimeType,_this.id,_this.label,_this.chain,_this.address,_this.addedAt);
}

@override
String toString() {
  final _this = this as WatchedWallet;
  return 'WatchedWallet(id: ${_this.id}, label: ${_this.label}, chain: ${_this.chain}, address: ${_this.address}, addedAt: ${_this.addedAt})';
}


}

/// @nodoc
abstract mixin class $WatchedWalletCopyWith<$Res>  {
  factory $WatchedWalletCopyWith(WatchedWallet value, $Res Function(WatchedWallet) _then) = _$WatchedWalletCopyWithImpl;
@useResult
$Res call({
 String id, String label, Chain chain, String address, DateTime addedAt
});




}
/// @nodoc
class _$WatchedWalletCopyWithImpl<$Res>
    implements $WatchedWalletCopyWith<$Res> {
  _$WatchedWalletCopyWithImpl(this._self, this._then);

  final WatchedWallet _self;
  final $Res Function(WatchedWallet) _then;

/// Create a copy of WatchedWallet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? chain = null,Object? address = null,Object? addedAt = null,}) {
  return _then(WatchedWallet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as Chain,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,addedAt: null == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchedWallet].
extension WatchedWalletPatterns on WatchedWallet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchedWallet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchedWallet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchedWallet value)  $default,){
final _that = this;
switch (_that) {
case _WatchedWallet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchedWallet value)?  $default,){
final _that = this;
switch (_that) {
case _WatchedWallet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  Chain chain,  String address,  DateTime addedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchedWallet() when $default != null:
return $default(_that.id,_that.label,_that.chain,_that.address,_that.addedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  Chain chain,  String address,  DateTime addedAt)  $default,) {final _that = this;
switch (_that) {
case _WatchedWallet():
return $default(_that.id,_that.label,_that.chain,_that.address,_that.addedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  Chain chain,  String address,  DateTime addedAt)?  $default,) {final _that = this;
switch (_that) {
case _WatchedWallet() when $default != null:
return $default(_that.id,_that.label,_that.chain,_that.address,_that.addedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WatchedWallet implements WatchedWallet {
  const _WatchedWallet({required this.id, required this.label, required this.chain, required this.address, required this.addedAt});
  factory _WatchedWallet.fromJson(Map<String, dynamic> json) => _$WatchedWalletFromJson(json);

@override final  String id;
@override final  String label;
@override final  Chain chain;
@override final  String address;
@override final  DateTime addedAt;

/// Create a copy of WatchedWallet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchedWalletCopyWith<_WatchedWallet> get copyWith => __$WatchedWalletCopyWithImpl<_WatchedWallet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WatchedWalletToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchedWallet&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.chain, chain) || other.chain == chain)&&(identical(other.address, address) || other.address == address)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,chain,address,addedAt);
}

@override
String toString() {
    return 'WatchedWallet(id: $id, label: $label, chain: $chain, address: $address, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class _$WatchedWalletCopyWith<$Res> implements $WatchedWalletCopyWith<$Res> {
  factory _$WatchedWalletCopyWith(_WatchedWallet value, $Res Function(_WatchedWallet) _then) = __$WatchedWalletCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, Chain chain, String address, DateTime addedAt
});




}
/// @nodoc
class __$WatchedWalletCopyWithImpl<$Res>
    implements _$WatchedWalletCopyWith<$Res> {
  __$WatchedWalletCopyWithImpl(this._self, this._then);

  final _WatchedWallet _self;
  final $Res Function(_WatchedWallet) _then;

/// Create a copy of WatchedWallet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? chain = null,Object? address = null,Object? addedAt = null,}) {
  return _then(_WatchedWallet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as Chain,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,addedAt: null == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
