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

 String get id; String get nama; Peran get peran; String get nomorNasabah;/// NIS/NISN untuk siswa, NIP untuk guru/staf.
 String get nomorInduk; String get sekolah;/// Kelas siswa ("X RPL 1") atau jabatan guru.
 String? get kelas; DateTime? get tanggalLahir; String? get telepon;
/// Create a copy of Nasabah
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NasabahCopyWith<Nasabah> get copyWith => _$NasabahCopyWithImpl<Nasabah>(this as Nasabah, _$identity);

  /// Serializes this Nasabah to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Nasabah;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Nasabah&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.peran, _this.peran) || other.peran == _this.peran)&&(identical(other.nomorNasabah, _this.nomorNasabah) || other.nomorNasabah == _this.nomorNasabah)&&(identical(other.nomorInduk, _this.nomorInduk) || other.nomorInduk == _this.nomorInduk)&&(identical(other.sekolah, _this.sekolah) || other.sekolah == _this.sekolah)&&(identical(other.kelas, _this.kelas) || other.kelas == _this.kelas)&&(identical(other.tanggalLahir, _this.tanggalLahir) || other.tanggalLahir == _this.tanggalLahir)&&(identical(other.telepon, _this.telepon) || other.telepon == _this.telepon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Nasabah;
  return Object.hash(runtimeType,_this.id,_this.nama,_this.peran,_this.nomorNasabah,_this.nomorInduk,_this.sekolah,_this.kelas,_this.tanggalLahir,_this.telepon);
}

@override
String toString() {
  final _this = this as Nasabah;
  return 'Nasabah(id: ${_this.id}, nama: ${_this.nama}, peran: ${_this.peran}, nomorNasabah: ${_this.nomorNasabah}, nomorInduk: ${_this.nomorInduk}, sekolah: ${_this.sekolah}, kelas: ${_this.kelas}, tanggalLahir: ${_this.tanggalLahir}, telepon: ${_this.telepon})';
}


}

/// @nodoc
abstract mixin class $NasabahCopyWith<$Res>  {
  factory $NasabahCopyWith(Nasabah value, $Res Function(Nasabah) _then) = _$NasabahCopyWithImpl;
@useResult
$Res call({
 String id, String nama, Peran peran, String nomorNasabah, String nomorInduk, String sekolah, String? kelas, DateTime? tanggalLahir, String? telepon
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? peran = null,Object? nomorNasabah = null,Object? nomorInduk = null,Object? sekolah = null,Object? kelas = freezed,Object? tanggalLahir = freezed,Object? telepon = freezed,}) {
  return _then(Nasabah(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,peran: null == peran ? _self.peran : peran // ignore: cast_nullable_to_non_nullable
as Peran,nomorNasabah: null == nomorNasabah ? _self.nomorNasabah : nomorNasabah // ignore: cast_nullable_to_non_nullable
as String,nomorInduk: null == nomorInduk ? _self.nomorInduk : nomorInduk // ignore: cast_nullable_to_non_nullable
as String,sekolah: null == sekolah ? _self.sekolah : sekolah // ignore: cast_nullable_to_non_nullable
as String,kelas: freezed == kelas ? _self.kelas : kelas // ignore: cast_nullable_to_non_nullable
as String?,tanggalLahir: freezed == tanggalLahir ? _self.tanggalLahir : tanggalLahir // ignore: cast_nullable_to_non_nullable
as DateTime?,telepon: freezed == telepon ? _self.telepon : telepon // ignore: cast_nullable_to_non_nullable
as String?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nama,  Peran peran,  String nomorNasabah,  String nomorInduk,  String sekolah,  String? kelas,  DateTime? tanggalLahir,  String? telepon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Nasabah() when $default != null:
return $default(_that.id,_that.nama,_that.peran,_that.nomorNasabah,_that.nomorInduk,_that.sekolah,_that.kelas,_that.tanggalLahir,_that.telepon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nama,  Peran peran,  String nomorNasabah,  String nomorInduk,  String sekolah,  String? kelas,  DateTime? tanggalLahir,  String? telepon)  $default,) {final _that = this;
switch (_that) {
case _Nasabah():
return $default(_that.id,_that.nama,_that.peran,_that.nomorNasabah,_that.nomorInduk,_that.sekolah,_that.kelas,_that.tanggalLahir,_that.telepon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nama,  Peran peran,  String nomorNasabah,  String nomorInduk,  String sekolah,  String? kelas,  DateTime? tanggalLahir,  String? telepon)?  $default,) {final _that = this;
switch (_that) {
case _Nasabah() when $default != null:
return $default(_that.id,_that.nama,_that.peran,_that.nomorNasabah,_that.nomorInduk,_that.sekolah,_that.kelas,_that.tanggalLahir,_that.telepon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Nasabah extends Nasabah {
  const _Nasabah({required this.id, required this.nama, required this.peran, required this.nomorNasabah, required this.nomorInduk, this.sekolah = 'SMK Negeri 2 Semarang', this.kelas, this.tanggalLahir, this.telepon}): super._();
  factory _Nasabah.fromJson(Map<String, dynamic> json) => _$NasabahFromJson(json);

@override final  String id;
@override final  String nama;
@override final  Peran peran;
@override final  String nomorNasabah;
/// NIS/NISN untuk siswa, NIP untuk guru/staf.
@override final  String nomorInduk;
@override@JsonKey() final  String sekolah;
/// Kelas siswa ("X RPL 1") atau jabatan guru.
@override final  String? kelas;
@override final  DateTime? tanggalLahir;
@override final  String? telepon;

/// Create a copy of Nasabah
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NasabahCopyWith<_Nasabah> get copyWith => __$NasabahCopyWithImpl<_Nasabah>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NasabahToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Nasabah&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.peran, peran) || other.peran == peran)&&(identical(other.nomorNasabah, nomorNasabah) || other.nomorNasabah == nomorNasabah)&&(identical(other.nomorInduk, nomorInduk) || other.nomorInduk == nomorInduk)&&(identical(other.sekolah, sekolah) || other.sekolah == sekolah)&&(identical(other.kelas, kelas) || other.kelas == kelas)&&(identical(other.tanggalLahir, tanggalLahir) || other.tanggalLahir == tanggalLahir)&&(identical(other.telepon, telepon) || other.telepon == telepon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nama,peran,nomorNasabah,nomorInduk,sekolah,kelas,tanggalLahir,telepon);
}

@override
String toString() {
    return 'Nasabah(id: $id, nama: $nama, peran: $peran, nomorNasabah: $nomorNasabah, nomorInduk: $nomorInduk, sekolah: $sekolah, kelas: $kelas, tanggalLahir: $tanggalLahir, telepon: $telepon)';
}


}

/// @nodoc
abstract mixin class _$NasabahCopyWith<$Res> implements $NasabahCopyWith<$Res> {
  factory _$NasabahCopyWith(_Nasabah value, $Res Function(_Nasabah) _then) = __$NasabahCopyWithImpl;
@override @useResult
$Res call({
 String id, String nama, Peran peran, String nomorNasabah, String nomorInduk, String sekolah, String? kelas, DateTime? tanggalLahir, String? telepon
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? peran = null,Object? nomorNasabah = null,Object? nomorInduk = null,Object? sekolah = null,Object? kelas = freezed,Object? tanggalLahir = freezed,Object? telepon = freezed,}) {
  return _then(_Nasabah(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,peran: null == peran ? _self.peran : peran // ignore: cast_nullable_to_non_nullable
as Peran,nomorNasabah: null == nomorNasabah ? _self.nomorNasabah : nomorNasabah // ignore: cast_nullable_to_non_nullable
as String,nomorInduk: null == nomorInduk ? _self.nomorInduk : nomorInduk // ignore: cast_nullable_to_non_nullable
as String,sekolah: null == sekolah ? _self.sekolah : sekolah // ignore: cast_nullable_to_non_nullable
as String,kelas: freezed == kelas ? _self.kelas : kelas // ignore: cast_nullable_to_non_nullable
as String?,tanggalLahir: freezed == tanggalLahir ? _self.tanggalLahir : tanggalLahir // ignore: cast_nullable_to_non_nullable
as DateTime?,telepon: freezed == telepon ? _self.telepon : telepon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
