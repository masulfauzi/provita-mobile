// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaksi.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Transaksi {

 String get id; String get rekeningId; String get judul; DateTime get waktu;/// Nominal positif dalam rupiah; arah ditentukan [arah].
 int get nominal; ArahTransaksi get arah; KategoriTransaksi get kategori; String get referensi; StatusTransaksi get status; String get keterangan;/// Label badge di daftar, mis. "QRIS", "Transfer", "Kasir SMKN 2".
 String get label; String get metode;/// Merchant / penerima / pengirim.
 String? get pihak; int get biaya; String? get catatan;/// Nama ikon Material Symbols (opsional) untuk tampilan khusus.
 String? get ikon;
/// Create a copy of Transaksi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransaksiCopyWith<Transaksi> get copyWith => _$TransaksiCopyWithImpl<Transaksi>(this as Transaksi, _$identity);

  /// Serializes this Transaksi to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Transaksi;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Transaksi&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.rekeningId, _this.rekeningId) || other.rekeningId == _this.rekeningId)&&(identical(other.judul, _this.judul) || other.judul == _this.judul)&&(identical(other.waktu, _this.waktu) || other.waktu == _this.waktu)&&(identical(other.nominal, _this.nominal) || other.nominal == _this.nominal)&&(identical(other.arah, _this.arah) || other.arah == _this.arah)&&(identical(other.kategori, _this.kategori) || other.kategori == _this.kategori)&&(identical(other.referensi, _this.referensi) || other.referensi == _this.referensi)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.keterangan, _this.keterangan) || other.keterangan == _this.keterangan)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.metode, _this.metode) || other.metode == _this.metode)&&(identical(other.pihak, _this.pihak) || other.pihak == _this.pihak)&&(identical(other.biaya, _this.biaya) || other.biaya == _this.biaya)&&(identical(other.catatan, _this.catatan) || other.catatan == _this.catatan)&&(identical(other.ikon, _this.ikon) || other.ikon == _this.ikon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Transaksi;
  return Object.hash(runtimeType,_this.id,_this.rekeningId,_this.judul,_this.waktu,_this.nominal,_this.arah,_this.kategori,_this.referensi,_this.status,_this.keterangan,_this.label,_this.metode,_this.pihak,_this.biaya,_this.catatan,_this.ikon);
}

@override
String toString() {
  final _this = this as Transaksi;
  return 'Transaksi(id: ${_this.id}, rekeningId: ${_this.rekeningId}, judul: ${_this.judul}, waktu: ${_this.waktu}, nominal: ${_this.nominal}, arah: ${_this.arah}, kategori: ${_this.kategori}, referensi: ${_this.referensi}, status: ${_this.status}, keterangan: ${_this.keterangan}, label: ${_this.label}, metode: ${_this.metode}, pihak: ${_this.pihak}, biaya: ${_this.biaya}, catatan: ${_this.catatan}, ikon: ${_this.ikon})';
}


}

/// @nodoc
abstract mixin class $TransaksiCopyWith<$Res>  {
  factory $TransaksiCopyWith(Transaksi value, $Res Function(Transaksi) _then) = _$TransaksiCopyWithImpl;
@useResult
$Res call({
 String id, String rekeningId, String judul, DateTime waktu, int nominal, ArahTransaksi arah, KategoriTransaksi kategori, String referensi, StatusTransaksi status, String keterangan, String label, String metode, String? pihak, int biaya, String? catatan, String? ikon
});




}
/// @nodoc
class _$TransaksiCopyWithImpl<$Res>
    implements $TransaksiCopyWith<$Res> {
  _$TransaksiCopyWithImpl(this._self, this._then);

  final Transaksi _self;
  final $Res Function(Transaksi) _then;

/// Create a copy of Transaksi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rekeningId = null,Object? judul = null,Object? waktu = null,Object? nominal = null,Object? arah = null,Object? kategori = null,Object? referensi = null,Object? status = null,Object? keterangan = null,Object? label = null,Object? metode = null,Object? pihak = freezed,Object? biaya = null,Object? catatan = freezed,Object? ikon = freezed,}) {
  return _then(Transaksi(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rekeningId: null == rekeningId ? _self.rekeningId : rekeningId // ignore: cast_nullable_to_non_nullable
as String,judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as DateTime,nominal: null == nominal ? _self.nominal : nominal // ignore: cast_nullable_to_non_nullable
as int,arah: null == arah ? _self.arah : arah // ignore: cast_nullable_to_non_nullable
as ArahTransaksi,kategori: null == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as KategoriTransaksi,referensi: null == referensi ? _self.referensi : referensi // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusTransaksi,keterangan: null == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,metode: null == metode ? _self.metode : metode // ignore: cast_nullable_to_non_nullable
as String,pihak: freezed == pihak ? _self.pihak : pihak // ignore: cast_nullable_to_non_nullable
as String?,biaya: null == biaya ? _self.biaya : biaya // ignore: cast_nullable_to_non_nullable
as int,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,ikon: freezed == ikon ? _self.ikon : ikon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Transaksi].
extension TransaksiPatterns on Transaksi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Transaksi value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Transaksi() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Transaksi value)  $default,){
final _that = this;
switch (_that) {
case _Transaksi():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Transaksi value)?  $default,){
final _that = this;
switch (_that) {
case _Transaksi() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String rekeningId,  String judul,  DateTime waktu,  int nominal,  ArahTransaksi arah,  KategoriTransaksi kategori,  String referensi,  StatusTransaksi status,  String keterangan,  String label,  String metode,  String? pihak,  int biaya,  String? catatan,  String? ikon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Transaksi() when $default != null:
return $default(_that.id,_that.rekeningId,_that.judul,_that.waktu,_that.nominal,_that.arah,_that.kategori,_that.referensi,_that.status,_that.keterangan,_that.label,_that.metode,_that.pihak,_that.biaya,_that.catatan,_that.ikon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String rekeningId,  String judul,  DateTime waktu,  int nominal,  ArahTransaksi arah,  KategoriTransaksi kategori,  String referensi,  StatusTransaksi status,  String keterangan,  String label,  String metode,  String? pihak,  int biaya,  String? catatan,  String? ikon)  $default,) {final _that = this;
switch (_that) {
case _Transaksi():
return $default(_that.id,_that.rekeningId,_that.judul,_that.waktu,_that.nominal,_that.arah,_that.kategori,_that.referensi,_that.status,_that.keterangan,_that.label,_that.metode,_that.pihak,_that.biaya,_that.catatan,_that.ikon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String rekeningId,  String judul,  DateTime waktu,  int nominal,  ArahTransaksi arah,  KategoriTransaksi kategori,  String referensi,  StatusTransaksi status,  String keterangan,  String label,  String metode,  String? pihak,  int biaya,  String? catatan,  String? ikon)?  $default,) {final _that = this;
switch (_that) {
case _Transaksi() when $default != null:
return $default(_that.id,_that.rekeningId,_that.judul,_that.waktu,_that.nominal,_that.arah,_that.kategori,_that.referensi,_that.status,_that.keterangan,_that.label,_that.metode,_that.pihak,_that.biaya,_that.catatan,_that.ikon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Transaksi extends Transaksi {
  const _Transaksi({required this.id, required this.rekeningId, required this.judul, required this.waktu, required this.nominal, required this.arah, required this.kategori, required this.referensi, this.status = StatusTransaksi.berhasil, this.keterangan = '', this.label = '', this.metode = '', this.pihak, this.biaya = 0, this.catatan, this.ikon}): super._();
  factory _Transaksi.fromJson(Map<String, dynamic> json) => _$TransaksiFromJson(json);

@override final  String id;
@override final  String rekeningId;
@override final  String judul;
@override final  DateTime waktu;
/// Nominal positif dalam rupiah; arah ditentukan [arah].
@override final  int nominal;
@override final  ArahTransaksi arah;
@override final  KategoriTransaksi kategori;
@override final  String referensi;
@override@JsonKey() final  StatusTransaksi status;
@override@JsonKey() final  String keterangan;
/// Label badge di daftar, mis. "QRIS", "Transfer", "Kasir SMKN 2".
@override@JsonKey() final  String label;
@override@JsonKey() final  String metode;
/// Merchant / penerima / pengirim.
@override final  String? pihak;
@override@JsonKey() final  int biaya;
@override final  String? catatan;
/// Nama ikon Material Symbols (opsional) untuk tampilan khusus.
@override final  String? ikon;

/// Create a copy of Transaksi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransaksiCopyWith<_Transaksi> get copyWith => __$TransaksiCopyWithImpl<_Transaksi>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransaksiToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Transaksi&&(identical(other.id, id) || other.id == id)&&(identical(other.rekeningId, rekeningId) || other.rekeningId == rekeningId)&&(identical(other.judul, judul) || other.judul == judul)&&(identical(other.waktu, waktu) || other.waktu == waktu)&&(identical(other.nominal, nominal) || other.nominal == nominal)&&(identical(other.arah, arah) || other.arah == arah)&&(identical(other.kategori, kategori) || other.kategori == kategori)&&(identical(other.referensi, referensi) || other.referensi == referensi)&&(identical(other.status, status) || other.status == status)&&(identical(other.keterangan, keterangan) || other.keterangan == keterangan)&&(identical(other.label, label) || other.label == label)&&(identical(other.metode, metode) || other.metode == metode)&&(identical(other.pihak, pihak) || other.pihak == pihak)&&(identical(other.biaya, biaya) || other.biaya == biaya)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&(identical(other.ikon, ikon) || other.ikon == ikon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,rekeningId,judul,waktu,nominal,arah,kategori,referensi,status,keterangan,label,metode,pihak,biaya,catatan,ikon);
}

@override
String toString() {
    return 'Transaksi(id: $id, rekeningId: $rekeningId, judul: $judul, waktu: $waktu, nominal: $nominal, arah: $arah, kategori: $kategori, referensi: $referensi, status: $status, keterangan: $keterangan, label: $label, metode: $metode, pihak: $pihak, biaya: $biaya, catatan: $catatan, ikon: $ikon)';
}


}

/// @nodoc
abstract mixin class _$TransaksiCopyWith<$Res> implements $TransaksiCopyWith<$Res> {
  factory _$TransaksiCopyWith(_Transaksi value, $Res Function(_Transaksi) _then) = __$TransaksiCopyWithImpl;
@override @useResult
$Res call({
 String id, String rekeningId, String judul, DateTime waktu, int nominal, ArahTransaksi arah, KategoriTransaksi kategori, String referensi, StatusTransaksi status, String keterangan, String label, String metode, String? pihak, int biaya, String? catatan, String? ikon
});




}
/// @nodoc
class __$TransaksiCopyWithImpl<$Res>
    implements _$TransaksiCopyWith<$Res> {
  __$TransaksiCopyWithImpl(this._self, this._then);

  final _Transaksi _self;
  final $Res Function(_Transaksi) _then;

/// Create a copy of Transaksi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rekeningId = null,Object? judul = null,Object? waktu = null,Object? nominal = null,Object? arah = null,Object? kategori = null,Object? referensi = null,Object? status = null,Object? keterangan = null,Object? label = null,Object? metode = null,Object? pihak = freezed,Object? biaya = null,Object? catatan = freezed,Object? ikon = freezed,}) {
  return _then(_Transaksi(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rekeningId: null == rekeningId ? _self.rekeningId : rekeningId // ignore: cast_nullable_to_non_nullable
as String,judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as DateTime,nominal: null == nominal ? _self.nominal : nominal // ignore: cast_nullable_to_non_nullable
as int,arah: null == arah ? _self.arah : arah // ignore: cast_nullable_to_non_nullable
as ArahTransaksi,kategori: null == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as KategoriTransaksi,referensi: null == referensi ? _self.referensi : referensi // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusTransaksi,keterangan: null == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,metode: null == metode ? _self.metode : metode // ignore: cast_nullable_to_non_nullable
as String,pihak: freezed == pihak ? _self.pihak : pihak // ignore: cast_nullable_to_non_nullable
as String?,biaya: null == biaya ? _self.biaya : biaya // ignore: cast_nullable_to_non_nullable
as int,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,ikon: freezed == ikon ? _self.ikon : ikon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
