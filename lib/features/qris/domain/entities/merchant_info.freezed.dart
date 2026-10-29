// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'merchant_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MerchantInfo {

 String get nmid; String get nama; String get lokasi; String get kategori; bool get resmi;
/// Create a copy of MerchantInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MerchantInfoCopyWith<MerchantInfo> get copyWith => _$MerchantInfoCopyWithImpl<MerchantInfo>(this as MerchantInfo, _$identity);

  /// Serializes this MerchantInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MerchantInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MerchantInfo&&(identical(other.nmid, _this.nmid) || other.nmid == _this.nmid)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.lokasi, _this.lokasi) || other.lokasi == _this.lokasi)&&(identical(other.kategori, _this.kategori) || other.kategori == _this.kategori)&&(identical(other.resmi, _this.resmi) || other.resmi == _this.resmi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MerchantInfo;
  return Object.hash(runtimeType,_this.nmid,_this.nama,_this.lokasi,_this.kategori,_this.resmi);
}

@override
String toString() {
  final _this = this as MerchantInfo;
  return 'MerchantInfo(nmid: ${_this.nmid}, nama: ${_this.nama}, lokasi: ${_this.lokasi}, kategori: ${_this.kategori}, resmi: ${_this.resmi})';
}


}

/// @nodoc
abstract mixin class $MerchantInfoCopyWith<$Res>  {
  factory $MerchantInfoCopyWith(MerchantInfo value, $Res Function(MerchantInfo) _then) = _$MerchantInfoCopyWithImpl;
@useResult
$Res call({
 String nmid, String nama, String lokasi, String kategori, bool resmi
});




}
/// @nodoc
class _$MerchantInfoCopyWithImpl<$Res>
    implements $MerchantInfoCopyWith<$Res> {
  _$MerchantInfoCopyWithImpl(this._self, this._then);

  final MerchantInfo _self;
  final $Res Function(MerchantInfo) _then;

/// Create a copy of MerchantInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nmid = null,Object? nama = null,Object? lokasi = null,Object? kategori = null,Object? resmi = null,}) {
  return _then(MerchantInfo(
nmid: null == nmid ? _self.nmid : nmid // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,lokasi: null == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String,kategori: null == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as String,resmi: null == resmi ? _self.resmi : resmi // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MerchantInfo].
extension MerchantInfoPatterns on MerchantInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MerchantInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MerchantInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MerchantInfo value)  $default,){
final _that = this;
switch (_that) {
case _MerchantInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MerchantInfo value)?  $default,){
final _that = this;
switch (_that) {
case _MerchantInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nmid,  String nama,  String lokasi,  String kategori,  bool resmi)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MerchantInfo() when $default != null:
return $default(_that.nmid,_that.nama,_that.lokasi,_that.kategori,_that.resmi);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nmid,  String nama,  String lokasi,  String kategori,  bool resmi)  $default,) {final _that = this;
switch (_that) {
case _MerchantInfo():
return $default(_that.nmid,_that.nama,_that.lokasi,_that.kategori,_that.resmi);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nmid,  String nama,  String lokasi,  String kategori,  bool resmi)?  $default,) {final _that = this;
switch (_that) {
case _MerchantInfo() when $default != null:
return $default(_that.nmid,_that.nama,_that.lokasi,_that.kategori,_that.resmi);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MerchantInfo implements MerchantInfo {
  const _MerchantInfo({required this.nmid, required this.nama, this.lokasi = 'SMK Negeri 2 Semarang', this.kategori = 'Merchant', this.resmi = false});
  factory _MerchantInfo.fromJson(Map<String, dynamic> json) => _$MerchantInfoFromJson(json);

@override final  String nmid;
@override final  String nama;
@override@JsonKey() final  String lokasi;
@override@JsonKey() final  String kategori;
@override@JsonKey() final  bool resmi;

/// Create a copy of MerchantInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MerchantInfoCopyWith<_MerchantInfo> get copyWith => __$MerchantInfoCopyWithImpl<_MerchantInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MerchantInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MerchantInfo&&(identical(other.nmid, nmid) || other.nmid == nmid)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.lokasi, lokasi) || other.lokasi == lokasi)&&(identical(other.kategori, kategori) || other.kategori == kategori)&&(identical(other.resmi, resmi) || other.resmi == resmi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nmid,nama,lokasi,kategori,resmi);
}

@override
String toString() {
    return 'MerchantInfo(nmid: $nmid, nama: $nama, lokasi: $lokasi, kategori: $kategori, resmi: $resmi)';
}


}

/// @nodoc
abstract mixin class _$MerchantInfoCopyWith<$Res> implements $MerchantInfoCopyWith<$Res> {
  factory _$MerchantInfoCopyWith(_MerchantInfo value, $Res Function(_MerchantInfo) _then) = __$MerchantInfoCopyWithImpl;
@override @useResult
$Res call({
 String nmid, String nama, String lokasi, String kategori, bool resmi
});




}
/// @nodoc
class __$MerchantInfoCopyWithImpl<$Res>
    implements _$MerchantInfoCopyWith<$Res> {
  __$MerchantInfoCopyWithImpl(this._self, this._then);

  final _MerchantInfo _self;
  final $Res Function(_MerchantInfo) _then;

/// Create a copy of MerchantInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nmid = null,Object? nama = null,Object? lokasi = null,Object? kategori = null,Object? resmi = null,}) {
  return _then(_MerchantInfo(
nmid: null == nmid ? _self.nmid : nmid // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,lokasi: null == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String,kategori: null == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as String,resmi: null == resmi ? _self.resmi : resmi // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
