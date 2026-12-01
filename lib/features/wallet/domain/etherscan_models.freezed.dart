// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'etherscan_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EtherscanBalanceResponse {

@JsonKey(fromJson: _asString) String get status;@JsonKey(fromJson: _asString) String get message;@JsonKey(fromJson: _asString) String get result;
/// Create a copy of EtherscanBalanceResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EtherscanBalanceResponseCopyWith<EtherscanBalanceResponse> get copyWith => _$EtherscanBalanceResponseCopyWithImpl<EtherscanBalanceResponse>(this as EtherscanBalanceResponse, _$identity);

  /// Serializes this EtherscanBalanceResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EtherscanBalanceResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EtherscanBalanceResponse&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.result, _this.result) || other.result == _this.result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EtherscanBalanceResponse;
  return Object.hash(runtimeType,_this.status,_this.message,_this.result);
}

@override
String toString() {
  final _this = this as EtherscanBalanceResponse;
  return 'EtherscanBalanceResponse(status: ${_this.status}, message: ${_this.message}, result: ${_this.result})';
}


}

/// @nodoc
abstract mixin class $EtherscanBalanceResponseCopyWith<$Res>  {
  factory $EtherscanBalanceResponseCopyWith(EtherscanBalanceResponse value, $Res Function(EtherscanBalanceResponse) _then) = _$EtherscanBalanceResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _asString) String status,@JsonKey(fromJson: _asString) String message,@JsonKey(fromJson: _asString) String result
});




}
/// @nodoc
class _$EtherscanBalanceResponseCopyWithImpl<$Res>
    implements $EtherscanBalanceResponseCopyWith<$Res> {
  _$EtherscanBalanceResponseCopyWithImpl(this._self, this._then);

  final EtherscanBalanceResponse _self;
  final $Res Function(EtherscanBalanceResponse) _then;

/// Create a copy of EtherscanBalanceResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? message = null,Object? result = null,}) {
  return _then(EtherscanBalanceResponse(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EtherscanBalanceResponse].
extension EtherscanBalanceResponsePatterns on EtherscanBalanceResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EtherscanBalanceResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EtherscanBalanceResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EtherscanBalanceResponse value)  $default,){
final _that = this;
switch (_that) {
case _EtherscanBalanceResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EtherscanBalanceResponse value)?  $default,){
final _that = this;
switch (_that) {
case _EtherscanBalanceResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _asString)  String status, @JsonKey(fromJson: _asString)  String message, @JsonKey(fromJson: _asString)  String result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EtherscanBalanceResponse() when $default != null:
return $default(_that.status,_that.message,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _asString)  String status, @JsonKey(fromJson: _asString)  String message, @JsonKey(fromJson: _asString)  String result)  $default,) {final _that = this;
switch (_that) {
case _EtherscanBalanceResponse():
return $default(_that.status,_that.message,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _asString)  String status, @JsonKey(fromJson: _asString)  String message, @JsonKey(fromJson: _asString)  String result)?  $default,) {final _that = this;
switch (_that) {
case _EtherscanBalanceResponse() when $default != null:
return $default(_that.status,_that.message,_that.result);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EtherscanBalanceResponse implements EtherscanBalanceResponse {
  const _EtherscanBalanceResponse({@JsonKey(fromJson: _asString) this.status = '0', @JsonKey(fromJson: _asString) this.message = '', @JsonKey(fromJson: _asString) this.result = '0'});
  factory _EtherscanBalanceResponse.fromJson(Map<String, dynamic> json) => _$EtherscanBalanceResponseFromJson(json);

@override@JsonKey(fromJson: _asString) final  String status;
@override@JsonKey(fromJson: _asString) final  String message;
@override@JsonKey(fromJson: _asString) final  String result;

/// Create a copy of EtherscanBalanceResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EtherscanBalanceResponseCopyWith<_EtherscanBalanceResponse> get copyWith => __$EtherscanBalanceResponseCopyWithImpl<_EtherscanBalanceResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EtherscanBalanceResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EtherscanBalanceResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,message,result);
}

@override
String toString() {
    return 'EtherscanBalanceResponse(status: $status, message: $message, result: $result)';
}


}

/// @nodoc
abstract mixin class _$EtherscanBalanceResponseCopyWith<$Res> implements $EtherscanBalanceResponseCopyWith<$Res> {
  factory _$EtherscanBalanceResponseCopyWith(_EtherscanBalanceResponse value, $Res Function(_EtherscanBalanceResponse) _then) = __$EtherscanBalanceResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _asString) String status,@JsonKey(fromJson: _asString) String message,@JsonKey(fromJson: _asString) String result
});




}
/// @nodoc
class __$EtherscanBalanceResponseCopyWithImpl<$Res>
    implements _$EtherscanBalanceResponseCopyWith<$Res> {
  __$EtherscanBalanceResponseCopyWithImpl(this._self, this._then);

  final _EtherscanBalanceResponse _self;
  final $Res Function(_EtherscanBalanceResponse) _then;

/// Create a copy of EtherscanBalanceResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? message = null,Object? result = null,}) {
  return _then(_EtherscanBalanceResponse(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EtherscanTxListResponse {

@JsonKey(fromJson: _asString) String get status;@JsonKey(fromJson: _asString) String get message;@JsonKey(name: 'result', fromJson: _asTxResult) EtherscanTxResult get result;
/// Create a copy of EtherscanTxListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EtherscanTxListResponseCopyWith<EtherscanTxListResponse> get copyWith => _$EtherscanTxListResponseCopyWithImpl<EtherscanTxListResponse>(this as EtherscanTxListResponse, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EtherscanTxListResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EtherscanTxListResponse&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.result, _this.result) || other.result == _this.result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EtherscanTxListResponse;
  return Object.hash(runtimeType,_this.status,_this.message,_this.result);
}

@override
String toString() {
  final _this = this as EtherscanTxListResponse;
  return 'EtherscanTxListResponse(status: ${_this.status}, message: ${_this.message}, result: ${_this.result})';
}


}

/// @nodoc
abstract mixin class $EtherscanTxListResponseCopyWith<$Res>  {
  factory $EtherscanTxListResponseCopyWith(EtherscanTxListResponse value, $Res Function(EtherscanTxListResponse) _then) = _$EtherscanTxListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _asString) String status,@JsonKey(fromJson: _asString) String message,@JsonKey(name: 'result', fromJson: _asTxResult) EtherscanTxResult result
});


$EtherscanTxResultCopyWith<$Res> get result;

}
/// @nodoc
class _$EtherscanTxListResponseCopyWithImpl<$Res>
    implements $EtherscanTxListResponseCopyWith<$Res> {
  _$EtherscanTxListResponseCopyWithImpl(this._self, this._then);

  final EtherscanTxListResponse _self;
  final $Res Function(EtherscanTxListResponse) _then;

/// Create a copy of EtherscanTxListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? message = null,Object? result = null,}) {
  return _then(EtherscanTxListResponse(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as EtherscanTxResult,
  ));
}
/// Create a copy of EtherscanTxListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EtherscanTxResultCopyWith<$Res> get result {
  
  return $EtherscanTxResultCopyWith<$Res>(_self.result, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [EtherscanTxListResponse].
extension EtherscanTxListResponsePatterns on EtherscanTxListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EtherscanTxListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EtherscanTxListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EtherscanTxListResponse value)  $default,){
final _that = this;
switch (_that) {
case _EtherscanTxListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EtherscanTxListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _EtherscanTxListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _asString)  String status, @JsonKey(fromJson: _asString)  String message, @JsonKey(name: 'result', fromJson: _asTxResult)  EtherscanTxResult result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EtherscanTxListResponse() when $default != null:
return $default(_that.status,_that.message,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _asString)  String status, @JsonKey(fromJson: _asString)  String message, @JsonKey(name: 'result', fromJson: _asTxResult)  EtherscanTxResult result)  $default,) {final _that = this;
switch (_that) {
case _EtherscanTxListResponse():
return $default(_that.status,_that.message,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _asString)  String status, @JsonKey(fromJson: _asString)  String message, @JsonKey(name: 'result', fromJson: _asTxResult)  EtherscanTxResult result)?  $default,) {final _that = this;
switch (_that) {
case _EtherscanTxListResponse() when $default != null:
return $default(_that.status,_that.message,_that.result);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _EtherscanTxListResponse implements EtherscanTxListResponse {
  const _EtherscanTxListResponse({@JsonKey(fromJson: _asString) this.status = '0', @JsonKey(fromJson: _asString) this.message = '', @JsonKey(name: 'result', fromJson: _asTxResult) this.result = const EtherscanTxResult()});
  factory _EtherscanTxListResponse.fromJson(Map<String, dynamic> json) => _$EtherscanTxListResponseFromJson(json);

@override@JsonKey(fromJson: _asString) final  String status;
@override@JsonKey(fromJson: _asString) final  String message;
@override@JsonKey(name: 'result', fromJson: _asTxResult) final  EtherscanTxResult result;

/// Create a copy of EtherscanTxListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EtherscanTxListResponseCopyWith<_EtherscanTxListResponse> get copyWith => __$EtherscanTxListResponseCopyWithImpl<_EtherscanTxListResponse>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EtherscanTxListResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,message,result);
}

@override
String toString() {
    return 'EtherscanTxListResponse(status: $status, message: $message, result: $result)';
}


}

/// @nodoc
abstract mixin class _$EtherscanTxListResponseCopyWith<$Res> implements $EtherscanTxListResponseCopyWith<$Res> {
  factory _$EtherscanTxListResponseCopyWith(_EtherscanTxListResponse value, $Res Function(_EtherscanTxListResponse) _then) = __$EtherscanTxListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _asString) String status,@JsonKey(fromJson: _asString) String message,@JsonKey(name: 'result', fromJson: _asTxResult) EtherscanTxResult result
});


@override $EtherscanTxResultCopyWith<$Res> get result;

}
/// @nodoc
class __$EtherscanTxListResponseCopyWithImpl<$Res>
    implements _$EtherscanTxListResponseCopyWith<$Res> {
  __$EtherscanTxListResponseCopyWithImpl(this._self, this._then);

  final _EtherscanTxListResponse _self;
  final $Res Function(_EtherscanTxListResponse) _then;

/// Create a copy of EtherscanTxListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? message = null,Object? result = null,}) {
  return _then(_EtherscanTxListResponse(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as EtherscanTxResult,
  ));
}

/// Create a copy of EtherscanTxListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EtherscanTxResultCopyWith<$Res> get result {
  
  return $EtherscanTxResultCopyWith<$Res>(_self.result, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

/// @nodoc
mixin _$EtherscanTxResult {

 List<EtherscanTx> get txs; String get error;
/// Create a copy of EtherscanTxResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EtherscanTxResultCopyWith<EtherscanTxResult> get copyWith => _$EtherscanTxResultCopyWithImpl<EtherscanTxResult>(this as EtherscanTxResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EtherscanTxResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EtherscanTxResult&&const DeepCollectionEquality().equals(other.txs, _this.txs)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as EtherscanTxResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.txs),_this.error);
}

@override
String toString() {
  final _this = this as EtherscanTxResult;
  return 'EtherscanTxResult(txs: ${_this.txs}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $EtherscanTxResultCopyWith<$Res>  {
  factory $EtherscanTxResultCopyWith(EtherscanTxResult value, $Res Function(EtherscanTxResult) _then) = _$EtherscanTxResultCopyWithImpl;
@useResult
$Res call({
 List<EtherscanTx> txs, String error
});




}
/// @nodoc
class _$EtherscanTxResultCopyWithImpl<$Res>
    implements $EtherscanTxResultCopyWith<$Res> {
  _$EtherscanTxResultCopyWithImpl(this._self, this._then);

  final EtherscanTxResult _self;
  final $Res Function(EtherscanTxResult) _then;

/// Create a copy of EtherscanTxResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? txs = null,Object? error = null,}) {
  return _then(EtherscanTxResult(
txs: null == txs ? _self.txs : txs // ignore: cast_nullable_to_non_nullable
as List<EtherscanTx>,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EtherscanTxResult].
extension EtherscanTxResultPatterns on EtherscanTxResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EtherscanTxResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EtherscanTxResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EtherscanTxResult value)  $default,){
final _that = this;
switch (_that) {
case _EtherscanTxResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EtherscanTxResult value)?  $default,){
final _that = this;
switch (_that) {
case _EtherscanTxResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<EtherscanTx> txs,  String error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EtherscanTxResult() when $default != null:
return $default(_that.txs,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<EtherscanTx> txs,  String error)  $default,) {final _that = this;
switch (_that) {
case _EtherscanTxResult():
return $default(_that.txs,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<EtherscanTx> txs,  String error)?  $default,) {final _that = this;
switch (_that) {
case _EtherscanTxResult() when $default != null:
return $default(_that.txs,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EtherscanTxResult implements EtherscanTxResult {
  const _EtherscanTxResult({ List<EtherscanTx> txs = const <EtherscanTx>[], this.error = ''}): _txs = txs;
  

 final  List<EtherscanTx> _txs;
@override@JsonKey() List<EtherscanTx> get txs {
  if (_txs is EqualUnmodifiableListView) return _txs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_txs);
}

@override@JsonKey() final  String error;

/// Create a copy of EtherscanTxResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EtherscanTxResultCopyWith<_EtherscanTxResult> get copyWith => __$EtherscanTxResultCopyWithImpl<_EtherscanTxResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EtherscanTxResult&&const DeepCollectionEquality().equals(other.txs, _txs)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_txs),error);
}

@override
String toString() {
    return 'EtherscanTxResult(txs: $txs, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EtherscanTxResultCopyWith<$Res> implements $EtherscanTxResultCopyWith<$Res> {
  factory _$EtherscanTxResultCopyWith(_EtherscanTxResult value, $Res Function(_EtherscanTxResult) _then) = __$EtherscanTxResultCopyWithImpl;
@override @useResult
$Res call({
 List<EtherscanTx> txs, String error
});




}
/// @nodoc
class __$EtherscanTxResultCopyWithImpl<$Res>
    implements _$EtherscanTxResultCopyWith<$Res> {
  __$EtherscanTxResultCopyWithImpl(this._self, this._then);

  final _EtherscanTxResult _self;
  final $Res Function(_EtherscanTxResult) _then;

/// Create a copy of EtherscanTxResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? txs = null,Object? error = null,}) {
  return _then(_EtherscanTxResult(
txs: null == txs ? _self._txs : txs // ignore: cast_nullable_to_non_nullable
as List<EtherscanTx>,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EtherscanTx {

@JsonKey(fromJson: _asString) String get hash;@JsonKey(fromJson: _asString) String get to;@JsonKey(fromJson: _asString) String get value;@JsonKey(name: 'timeStamp', fromJson: _asInt) int get timeStamp;@JsonKey(name: 'isError', fromJson: _asString) String get isError;
/// Create a copy of EtherscanTx
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EtherscanTxCopyWith<EtherscanTx> get copyWith => _$EtherscanTxCopyWithImpl<EtherscanTx>(this as EtherscanTx, _$identity);

  /// Serializes this EtherscanTx to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EtherscanTx;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EtherscanTx&&(identical(other.hash, _this.hash) || other.hash == _this.hash)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.timeStamp, _this.timeStamp) || other.timeStamp == _this.timeStamp)&&(identical(other.isError, _this.isError) || other.isError == _this.isError));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EtherscanTx;
  return Object.hash(runtimeType,_this.hash,_this.to,_this.value,_this.timeStamp,_this.isError);
}

@override
String toString() {
  final _this = this as EtherscanTx;
  return 'EtherscanTx(hash: ${_this.hash}, to: ${_this.to}, value: ${_this.value}, timeStamp: ${_this.timeStamp}, isError: ${_this.isError})';
}


}

/// @nodoc
abstract mixin class $EtherscanTxCopyWith<$Res>  {
  factory $EtherscanTxCopyWith(EtherscanTx value, $Res Function(EtherscanTx) _then) = _$EtherscanTxCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _asString) String hash,@JsonKey(fromJson: _asString) String to,@JsonKey(fromJson: _asString) String value,@JsonKey(name: 'timeStamp', fromJson: _asInt) int timeStamp,@JsonKey(name: 'isError', fromJson: _asString) String isError
});




}
/// @nodoc
class _$EtherscanTxCopyWithImpl<$Res>
    implements $EtherscanTxCopyWith<$Res> {
  _$EtherscanTxCopyWithImpl(this._self, this._then);

  final EtherscanTx _self;
  final $Res Function(EtherscanTx) _then;

/// Create a copy of EtherscanTx
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hash = null,Object? to = null,Object? value = null,Object? timeStamp = null,Object? isError = null,}) {
  return _then(EtherscanTx(
hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,timeStamp: null == timeStamp ? _self.timeStamp : timeStamp // ignore: cast_nullable_to_non_nullable
as int,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EtherscanTx].
extension EtherscanTxPatterns on EtherscanTx {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EtherscanTx value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EtherscanTx() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EtherscanTx value)  $default,){
final _that = this;
switch (_that) {
case _EtherscanTx():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EtherscanTx value)?  $default,){
final _that = this;
switch (_that) {
case _EtherscanTx() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _asString)  String hash, @JsonKey(fromJson: _asString)  String to, @JsonKey(fromJson: _asString)  String value, @JsonKey(name: 'timeStamp', fromJson: _asInt)  int timeStamp, @JsonKey(name: 'isError', fromJson: _asString)  String isError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EtherscanTx() when $default != null:
return $default(_that.hash,_that.to,_that.value,_that.timeStamp,_that.isError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _asString)  String hash, @JsonKey(fromJson: _asString)  String to, @JsonKey(fromJson: _asString)  String value, @JsonKey(name: 'timeStamp', fromJson: _asInt)  int timeStamp, @JsonKey(name: 'isError', fromJson: _asString)  String isError)  $default,) {final _that = this;
switch (_that) {
case _EtherscanTx():
return $default(_that.hash,_that.to,_that.value,_that.timeStamp,_that.isError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _asString)  String hash, @JsonKey(fromJson: _asString)  String to, @JsonKey(fromJson: _asString)  String value, @JsonKey(name: 'timeStamp', fromJson: _asInt)  int timeStamp, @JsonKey(name: 'isError', fromJson: _asString)  String isError)?  $default,) {final _that = this;
switch (_that) {
case _EtherscanTx() when $default != null:
return $default(_that.hash,_that.to,_that.value,_that.timeStamp,_that.isError);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EtherscanTx implements EtherscanTx {
  const _EtherscanTx({@JsonKey(fromJson: _asString) this.hash = '', @JsonKey(fromJson: _asString) this.to = '', @JsonKey(fromJson: _asString) this.value = '0', @JsonKey(name: 'timeStamp', fromJson: _asInt) this.timeStamp = 0, @JsonKey(name: 'isError', fromJson: _asString) this.isError = '0'});
  factory _EtherscanTx.fromJson(Map<String, dynamic> json) => _$EtherscanTxFromJson(json);

@override@JsonKey(fromJson: _asString) final  String hash;
@override@JsonKey(fromJson: _asString) final  String to;
@override@JsonKey(fromJson: _asString) final  String value;
@override@JsonKey(name: 'timeStamp', fromJson: _asInt) final  int timeStamp;
@override@JsonKey(name: 'isError', fromJson: _asString) final  String isError;

/// Create a copy of EtherscanTx
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EtherscanTxCopyWith<_EtherscanTx> get copyWith => __$EtherscanTxCopyWithImpl<_EtherscanTx>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EtherscanTxToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EtherscanTx&&(identical(other.hash, hash) || other.hash == hash)&&(identical(other.to, to) || other.to == to)&&(identical(other.value, value) || other.value == value)&&(identical(other.timeStamp, timeStamp) || other.timeStamp == timeStamp)&&(identical(other.isError, isError) || other.isError == isError));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hash,to,value,timeStamp,isError);
}

@override
String toString() {
    return 'EtherscanTx(hash: $hash, to: $to, value: $value, timeStamp: $timeStamp, isError: $isError)';
}


}

/// @nodoc
abstract mixin class _$EtherscanTxCopyWith<$Res> implements $EtherscanTxCopyWith<$Res> {
  factory _$EtherscanTxCopyWith(_EtherscanTx value, $Res Function(_EtherscanTx) _then) = __$EtherscanTxCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _asString) String hash,@JsonKey(fromJson: _asString) String to,@JsonKey(fromJson: _asString) String value,@JsonKey(name: 'timeStamp', fromJson: _asInt) int timeStamp,@JsonKey(name: 'isError', fromJson: _asString) String isError
});




}
/// @nodoc
class __$EtherscanTxCopyWithImpl<$Res>
    implements _$EtherscanTxCopyWith<$Res> {
  __$EtherscanTxCopyWithImpl(this._self, this._then);

  final _EtherscanTx _self;
  final $Res Function(_EtherscanTx) _then;

/// Create a copy of EtherscanTx
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hash = null,Object? to = null,Object? value = null,Object? timeStamp = null,Object? isError = null,}) {
  return _then(_EtherscanTx(
hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,timeStamp: null == timeStamp ? _self.timeStamp : timeStamp // ignore: cast_nullable_to_non_nullable
as int,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
