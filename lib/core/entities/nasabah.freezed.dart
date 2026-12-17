// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nasabah.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Nasabah {

 String get id; String get nama; JenisNasabah get jenis;/// NIS siswa, atau No. nasabah bila nasabah tidak punya NIS.
 String get nis;/// No. HP untuk login, selalu bentuk `08…`.
 String get noHp; String get namaPanggilan; String get sekolah;/// Kelas siswa ("X RPL 1"); `null` untuk jenis lain.
 String? get kelas; List<String> get nomorRekening;/// Login berhasil sebelum sesi ini (jam WIB).
 DateTime? get loginTerakhir;
/// Create a copy of Nasabah
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NasabahCopyWith<Nasabah> get copyWith => _$NasabahCopyWithImpl<Nasabah>(this as Nasabah, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Nasabah;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Nasabah&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.jenis, _this.jenis) || other.jenis == _this.jenis)&&(identical(other.nis, _this.nis) || other.nis == _this.nis)&&(identical(other.noHp, _this.noHp) || other.noHp == _this.noHp)&&(identical(other.namaPanggilan, _this.namaPanggilan) || other.namaPanggilan == _this.namaPanggilan)&&(identical(other.sekolah, _this.sekolah) || other.sekolah == _this.sekolah)&&(identical(other.kelas, _this.kelas) || other.kelas == _this.kelas)&&const DeepCollectionEquality().equals(other.nomorRekening, _this.nomorRekening)&&(identical(other.loginTerakhir, _this.loginTerakhir) || other.loginTerakhir == _this.loginTerakhir));
}


@override
int get hashCode {
  final _this = this as Nasabah;
  return Object.hash(runtimeType,_this.id,_this.nama,_this.jenis,_this.nis,_this.noHp,_this.namaPanggilan,_this.sekolah,_this.kelas,const DeepCollectionEquality().hash(_this.nomorRekening),_this.loginTerakhir);
}

@override
String toString() {
  final _this = this as Nasabah;
  return 'Nasabah(id: ${_this.id}, nama: ${_this.nama}, jenis: ${_this.jenis}, nis: ${_this.nis}, noHp: ${_this.noHp}, namaPanggilan: ${_this.namaPanggilan}, sekolah: ${_this.sekolah}, kelas: ${_this.kelas}, nomorRekening: ${_this.nomorRekening}, loginTerakhir: ${_this.loginTerakhir})';
}


}

/// @nodoc
abstract mixin class $NasabahCopyWith<$Res>  {
  factory $NasabahCopyWith(Nasabah value, $Res Function(Nasabah) _then) = _$NasabahCopyWithImpl;
@useResult
$Res call({
 String id, String nama, JenisNasabah jenis, String nis, String noHp, String namaPanggilan, String sekolah, String? kelas, List<String> nomorRekening, DateTime? loginTerakhir
});




}
/// @nodoc
class _$NasabahCopyWithImpl<$Res>
    implements $NasabahCopyWith<$Res> {
  _$NasabahCopyWithImpl(this._self, this._then);

  final Nasabah _self;
  final $Res Function(Nasabah) _then;

/// Create a copy of Nasabah
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? jenis = null,Object? nis = null,Object? noHp = null,Object? namaPanggilan = null,Object? sekolah = null,Object? kelas = freezed,Object? nomorRekening = null,Object? loginTerakhir = freezed,}) {
  return _then(Nasabah(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisNasabah,nis: null == nis ? _self.nis : nis // ignore: cast_nullable_to_non_nullable
as String,noHp: null == noHp ? _self.noHp : noHp // ignore: cast_nullable_to_non_nullable
as String,namaPanggilan: null == namaPanggilan ? _self.namaPanggilan : namaPanggilan // ignore: cast_nullable_to_non_nullable
as String,sekolah: null == sekolah ? _self.sekolah : sekolah // ignore: cast_nullable_to_non_nullable
as String,kelas: freezed == kelas ? _self.kelas : kelas // ignore: cast_nullable_to_non_nullable
as String?,nomorRekening: null == nomorRekening ? _self.nomorRekening : nomorRekening // ignore: cast_nullable_to_non_nullable
as List<String>,loginTerakhir: freezed == loginTerakhir ? _self.loginTerakhir : loginTerakhir // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Nasabah].
extension NasabahPatterns on Nasabah {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Nasabah value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Nasabah() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Nasabah value)  $default,){
final _that = this;
switch (_that) {
case _Nasabah():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Nasabah value)?  $default,){
final _that = this;
switch (_that) {
case _Nasabah() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nama,  JenisNasabah jenis,  String nis,  String noHp,  String namaPanggilan,  String sekolah,  String? kelas,  List<String> nomorRekening,  DateTime? loginTerakhir)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Nasabah() when $default != null:
return $default(_that.id,_that.nama,_that.jenis,_that.nis,_that.noHp,_that.namaPanggilan,_that.sekolah,_that.kelas,_that.nomorRekening,_that.loginTerakhir);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nama,  JenisNasabah jenis,  String nis,  String noHp,  String namaPanggilan,  String sekolah,  String? kelas,  List<String> nomorRekening,  DateTime? loginTerakhir)  $default,) {final _that = this;
switch (_that) {
case _Nasabah():
return $default(_that.id,_that.nama,_that.jenis,_that.nis,_that.noHp,_that.namaPanggilan,_that.sekolah,_that.kelas,_that.nomorRekening,_that.loginTerakhir);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nama,  JenisNasabah jenis,  String nis,  String noHp,  String namaPanggilan,  String sekolah,  String? kelas,  List<String> nomorRekening,  DateTime? loginTerakhir)?  $default,) {final _that = this;
switch (_that) {
case _Nasabah() when $default != null:
return $default(_that.id,_that.nama,_that.jenis,_that.nis,_that.noHp,_that.namaPanggilan,_that.sekolah,_that.kelas,_that.nomorRekening,_that.loginTerakhir);case _:
  return null;

}
}

}

/// @nodoc


class _Nasabah extends Nasabah {
  const _Nasabah({required this.id, required this.nama, required this.jenis, required this.nis, required this.noHp, this.namaPanggilan = '', this.sekolah = 'SMK Negeri 2 Semarang', this.kelas,  List<String> nomorRekening = const <String>[], this.loginTerakhir}): _nomorRekening = nomorRekening,super._();
  

@override final  String id;
@override final  String nama;
@override final  JenisNasabah jenis;
/// NIS siswa, atau No. nasabah bila nasabah tidak punya NIS.
@override final  String nis;
/// No. HP untuk login, selalu bentuk `08…`.
@override final  String noHp;
@override@JsonKey() final  String namaPanggilan;
@override@JsonKey() final  String sekolah;
/// Kelas siswa ("X RPL 1"); `null` untuk jenis lain.
@override final  String? kelas;
 final  List<String> _nomorRekening;
@override@JsonKey() List<String> get nomorRekening {
  if (_nomorRekening is EqualUnmodifiableListView) return _nomorRekening;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nomorRekening);
}

/// Login berhasil sebelum sesi ini (jam WIB).
@override final  DateTime? loginTerakhir;

/// Create a copy of Nasabah
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NasabahCopyWith<_Nasabah> get copyWith => __$NasabahCopyWithImpl<_Nasabah>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Nasabah&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.nis, nis) || other.nis == nis)&&(identical(other.noHp, noHp) || other.noHp == noHp)&&(identical(other.namaPanggilan, namaPanggilan) || other.namaPanggilan == namaPanggilan)&&(identical(other.sekolah, sekolah) || other.sekolah == sekolah)&&(identical(other.kelas, kelas) || other.kelas == kelas)&&const DeepCollectionEquality().equals(other.nomorRekening, _nomorRekening)&&(identical(other.loginTerakhir, loginTerakhir) || other.loginTerakhir == loginTerakhir));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,nama,jenis,nis,noHp,namaPanggilan,sekolah,kelas,const DeepCollectionEquality().hash(_nomorRekening),loginTerakhir);
}

@override
String toString() {
    return 'Nasabah(id: $id, nama: $nama, jenis: $jenis, nis: $nis, noHp: $noHp, namaPanggilan: $namaPanggilan, sekolah: $sekolah, kelas: $kelas, nomorRekening: $nomorRekening, loginTerakhir: $loginTerakhir)';
}


}

/// @nodoc
abstract mixin class _$NasabahCopyWith<$Res> implements $NasabahCopyWith<$Res> {
  factory _$NasabahCopyWith(_Nasabah value, $Res Function(_Nasabah) _then) = __$NasabahCopyWithImpl;
@override @useResult
$Res call({
 String id, String nama, JenisNasabah jenis, String nis, String noHp, String namaPanggilan, String sekolah, String? kelas, List<String> nomorRekening, DateTime? loginTerakhir
});




}
/// @nodoc
class __$NasabahCopyWithImpl<$Res>
    implements _$NasabahCopyWith<$Res> {
  __$NasabahCopyWithImpl(this._self, this._then);

  final _Nasabah _self;
  final $Res Function(_Nasabah) _then;

/// Create a copy of Nasabah
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? jenis = null,Object? nis = null,Object? noHp = null,Object? namaPanggilan = null,Object? sekolah = null,Object? kelas = freezed,Object? nomorRekening = null,Object? loginTerakhir = freezed,}) {
  return _then(_Nasabah(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisNasabah,nis: null == nis ? _self.nis : nis // ignore: cast_nullable_to_non_nullable
as String,noHp: null == noHp ? _self.noHp : noHp // ignore: cast_nullable_to_non_nullable
as String,namaPanggilan: null == namaPanggilan ? _self.namaPanggilan : namaPanggilan // ignore: cast_nullable_to_non_nullable
as String,sekolah: null == sekolah ? _self.sekolah : sekolah // ignore: cast_nullable_to_non_nullable
as String,kelas: freezed == kelas ? _self.kelas : kelas // ignore: cast_nullable_to_non_nullable
as String?,nomorRekening: null == nomorRekening ? _self._nomorRekening : nomorRekening // ignore: cast_nullable_to_non_nullable
as List<String>,loginTerakhir: freezed == loginTerakhir ? _self.loginTerakhir : loginTerakhir // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
