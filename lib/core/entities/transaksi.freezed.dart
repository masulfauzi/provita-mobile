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

/// Kunci unik. Jangan memakai [referensi]: nomor bukti bisa sama.
 String get id; String get rekeningId;/// Jam WIB, apa pun zona waktu perangkat.
 DateTime get waktu;/// Nominal positif dalam **sen**; arah ditentukan [arah].
 int get nominalSen; ArahTransaksi get arah; KategoriTransaksi get kategori; String get referensi; String get keterangan; int? get saldoSetelahSen;/// Nama petugas; "Sistem" untuk transaksi otomatis.
 String? get petugas;
/// Create a copy of Transaksi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransaksiCopyWith<Transaksi> get copyWith => _$TransaksiCopyWithImpl<Transaksi>(this as Transaksi, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Transaksi;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Transaksi&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.rekeningId, _this.rekeningId) || other.rekeningId == _this.rekeningId)&&(identical(other.waktu, _this.waktu) || other.waktu == _this.waktu)&&(identical(other.nominalSen, _this.nominalSen) || other.nominalSen == _this.nominalSen)&&(identical(other.arah, _this.arah) || other.arah == _this.arah)&&(identical(other.kategori, _this.kategori) || other.kategori == _this.kategori)&&(identical(other.referensi, _this.referensi) || other.referensi == _this.referensi)&&(identical(other.keterangan, _this.keterangan) || other.keterangan == _this.keterangan)&&(identical(other.saldoSetelahSen, _this.saldoSetelahSen) || other.saldoSetelahSen == _this.saldoSetelahSen)&&(identical(other.petugas, _this.petugas) || other.petugas == _this.petugas));
}


@override
int get hashCode {
  final _this = this as Transaksi;
  return Object.hash(runtimeType,_this.id,_this.rekeningId,_this.waktu,_this.nominalSen,_this.arah,_this.kategori,_this.referensi,_this.keterangan,_this.saldoSetelahSen,_this.petugas);
}

@override
String toString() {
  final _this = this as Transaksi;
  return 'Transaksi(id: ${_this.id}, rekeningId: ${_this.rekeningId}, waktu: ${_this.waktu}, nominalSen: ${_this.nominalSen}, arah: ${_this.arah}, kategori: ${_this.kategori}, referensi: ${_this.referensi}, keterangan: ${_this.keterangan}, saldoSetelahSen: ${_this.saldoSetelahSen}, petugas: ${_this.petugas})';
}


}

/// @nodoc
abstract mixin class $TransaksiCopyWith<$Res>  {
  factory $TransaksiCopyWith(Transaksi value, $Res Function(Transaksi) _then) = _$TransaksiCopyWithImpl;
@useResult
$Res call({
 String id, String rekeningId, DateTime waktu, int nominalSen, ArahTransaksi arah, KategoriTransaksi kategori, String referensi, String keterangan, int? saldoSetelahSen, String? petugas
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rekeningId = null,Object? waktu = null,Object? nominalSen = null,Object? arah = null,Object? kategori = null,Object? referensi = null,Object? keterangan = null,Object? saldoSetelahSen = freezed,Object? petugas = freezed,}) {
  return _then(Transaksi(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rekeningId: null == rekeningId ? _self.rekeningId : rekeningId // ignore: cast_nullable_to_non_nullable
as String,waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as DateTime,nominalSen: null == nominalSen ? _self.nominalSen : nominalSen // ignore: cast_nullable_to_non_nullable
as int,arah: null == arah ? _self.arah : arah // ignore: cast_nullable_to_non_nullable
as ArahTransaksi,kategori: null == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as KategoriTransaksi,referensi: null == referensi ? _self.referensi : referensi // ignore: cast_nullable_to_non_nullable
as String,keterangan: null == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String,saldoSetelahSen: freezed == saldoSetelahSen ? _self.saldoSetelahSen : saldoSetelahSen // ignore: cast_nullable_to_non_nullable
as int?,petugas: freezed == petugas ? _self.petugas : petugas // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String rekeningId,  DateTime waktu,  int nominalSen,  ArahTransaksi arah,  KategoriTransaksi kategori,  String referensi,  String keterangan,  int? saldoSetelahSen,  String? petugas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Transaksi() when $default != null:
return $default(_that.id,_that.rekeningId,_that.waktu,_that.nominalSen,_that.arah,_that.kategori,_that.referensi,_that.keterangan,_that.saldoSetelahSen,_that.petugas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String rekeningId,  DateTime waktu,  int nominalSen,  ArahTransaksi arah,  KategoriTransaksi kategori,  String referensi,  String keterangan,  int? saldoSetelahSen,  String? petugas)  $default,) {final _that = this;
switch (_that) {
case _Transaksi():
return $default(_that.id,_that.rekeningId,_that.waktu,_that.nominalSen,_that.arah,_that.kategori,_that.referensi,_that.keterangan,_that.saldoSetelahSen,_that.petugas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String rekeningId,  DateTime waktu,  int nominalSen,  ArahTransaksi arah,  KategoriTransaksi kategori,  String referensi,  String keterangan,  int? saldoSetelahSen,  String? petugas)?  $default,) {final _that = this;
switch (_that) {
case _Transaksi() when $default != null:
return $default(_that.id,_that.rekeningId,_that.waktu,_that.nominalSen,_that.arah,_that.kategori,_that.referensi,_that.keterangan,_that.saldoSetelahSen,_that.petugas);case _:
  return null;

}
}

}

/// @nodoc


class _Transaksi extends Transaksi {
  const _Transaksi({required this.id, required this.rekeningId, required this.waktu, required this.nominalSen, required this.arah, required this.kategori, required this.referensi, this.keterangan = '', this.saldoSetelahSen, this.petugas}): super._();
  

/// Kunci unik. Jangan memakai [referensi]: nomor bukti bisa sama.
@override final  String id;
@override final  String rekeningId;
/// Jam WIB, apa pun zona waktu perangkat.
@override final  DateTime waktu;
/// Nominal positif dalam **sen**; arah ditentukan [arah].
@override final  int nominalSen;
@override final  ArahTransaksi arah;
@override final  KategoriTransaksi kategori;
@override final  String referensi;
@override@JsonKey() final  String keterangan;
@override final  int? saldoSetelahSen;
/// Nama petugas; "Sistem" untuk transaksi otomatis.
@override final  String? petugas;

/// Create a copy of Transaksi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransaksiCopyWith<_Transaksi> get copyWith => __$TransaksiCopyWithImpl<_Transaksi>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Transaksi&&(identical(other.id, id) || other.id == id)&&(identical(other.rekeningId, rekeningId) || other.rekeningId == rekeningId)&&(identical(other.waktu, waktu) || other.waktu == waktu)&&(identical(other.nominalSen, nominalSen) || other.nominalSen == nominalSen)&&(identical(other.arah, arah) || other.arah == arah)&&(identical(other.kategori, kategori) || other.kategori == kategori)&&(identical(other.referensi, referensi) || other.referensi == referensi)&&(identical(other.keterangan, keterangan) || other.keterangan == keterangan)&&(identical(other.saldoSetelahSen, saldoSetelahSen) || other.saldoSetelahSen == saldoSetelahSen)&&(identical(other.petugas, petugas) || other.petugas == petugas));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,rekeningId,waktu,nominalSen,arah,kategori,referensi,keterangan,saldoSetelahSen,petugas);
}

@override
String toString() {
    return 'Transaksi(id: $id, rekeningId: $rekeningId, waktu: $waktu, nominalSen: $nominalSen, arah: $arah, kategori: $kategori, referensi: $referensi, keterangan: $keterangan, saldoSetelahSen: $saldoSetelahSen, petugas: $petugas)';
}


}

/// @nodoc
abstract mixin class _$TransaksiCopyWith<$Res> implements $TransaksiCopyWith<$Res> {
  factory _$TransaksiCopyWith(_Transaksi value, $Res Function(_Transaksi) _then) = __$TransaksiCopyWithImpl;
@override @useResult
$Res call({
 String id, String rekeningId, DateTime waktu, int nominalSen, ArahTransaksi arah, KategoriTransaksi kategori, String referensi, String keterangan, int? saldoSetelahSen, String? petugas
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rekeningId = null,Object? waktu = null,Object? nominalSen = null,Object? arah = null,Object? kategori = null,Object? referensi = null,Object? keterangan = null,Object? saldoSetelahSen = freezed,Object? petugas = freezed,}) {
  return _then(_Transaksi(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rekeningId: null == rekeningId ? _self.rekeningId : rekeningId // ignore: cast_nullable_to_non_nullable
as String,waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as DateTime,nominalSen: null == nominalSen ? _self.nominalSen : nominalSen // ignore: cast_nullable_to_non_nullable
as int,arah: null == arah ? _self.arah : arah // ignore: cast_nullable_to_non_nullable
as ArahTransaksi,kategori: null == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as KategoriTransaksi,referensi: null == referensi ? _self.referensi : referensi // ignore: cast_nullable_to_non_nullable
as String,keterangan: null == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String,saldoSetelahSen: freezed == saldoSetelahSen ? _self.saldoSetelahSen : saldoSetelahSen // ignore: cast_nullable_to_non_nullable
as int?,petugas: freezed == petugas ? _self.petugas : petugas // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
