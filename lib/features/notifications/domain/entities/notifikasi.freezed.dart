// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifikasi.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Notifikasi {

 String get id; KategoriNotifikasi get kategori; JenisNotifikasi get jenis; String get judul; String get isi; DateTime get waktu;/// Label kecil, mis. "QRIS Kantin".
 String get label; bool get dibaca;/// Teks tautan aksi, mis. "Lihat Jadwal Lengkap".
 String? get aksi;
/// Create a copy of Notifikasi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotifikasiCopyWith<Notifikasi> get copyWith => _$NotifikasiCopyWithImpl<Notifikasi>(this as Notifikasi, _$identity);

  /// Serializes this Notifikasi to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Notifikasi;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Notifikasi&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kategori, _this.kategori) || other.kategori == _this.kategori)&&(identical(other.jenis, _this.jenis) || other.jenis == _this.jenis)&&(identical(other.judul, _this.judul) || other.judul == _this.judul)&&(identical(other.isi, _this.isi) || other.isi == _this.isi)&&(identical(other.waktu, _this.waktu) || other.waktu == _this.waktu)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.dibaca, _this.dibaca) || other.dibaca == _this.dibaca)&&(identical(other.aksi, _this.aksi) || other.aksi == _this.aksi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Notifikasi;
  return Object.hash(runtimeType,_this.id,_this.kategori,_this.jenis,_this.judul,_this.isi,_this.waktu,_this.label,_this.dibaca,_this.aksi);
}

@override
String toString() {
  final _this = this as Notifikasi;
  return 'Notifikasi(id: ${_this.id}, kategori: ${_this.kategori}, jenis: ${_this.jenis}, judul: ${_this.judul}, isi: ${_this.isi}, waktu: ${_this.waktu}, label: ${_this.label}, dibaca: ${_this.dibaca}, aksi: ${_this.aksi})';
}


}

/// @nodoc
abstract mixin class $NotifikasiCopyWith<$Res>  {
  factory $NotifikasiCopyWith(Notifikasi value, $Res Function(Notifikasi) _then) = _$NotifikasiCopyWithImpl;
@useResult
$Res call({
 String id, KategoriNotifikasi kategori, JenisNotifikasi jenis, String judul, String isi, DateTime waktu, String label, bool dibaca, String? aksi
});




}
/// @nodoc
class _$NotifikasiCopyWithImpl<$Res>
    implements $NotifikasiCopyWith<$Res> {
  _$NotifikasiCopyWithImpl(this._self, this._then);

  final Notifikasi _self;
  final $Res Function(Notifikasi) _then;

/// Create a copy of Notifikasi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kategori = null,Object? jenis = null,Object? judul = null,Object? isi = null,Object? waktu = null,Object? label = null,Object? dibaca = null,Object? aksi = freezed,}) {
  return _then(Notifikasi(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kategori: null == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as KategoriNotifikasi,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisNotifikasi,judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,isi: null == isi ? _self.isi : isi // ignore: cast_nullable_to_non_nullable
as String,waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as DateTime,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,dibaca: null == dibaca ? _self.dibaca : dibaca // ignore: cast_nullable_to_non_nullable
as bool,aksi: freezed == aksi ? _self.aksi : aksi // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Notifikasi].
extension NotifikasiPatterns on Notifikasi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Notifikasi value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Notifikasi() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Notifikasi value)  $default,){
final _that = this;
switch (_that) {
case _Notifikasi():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Notifikasi value)?  $default,){
final _that = this;
switch (_that) {
case _Notifikasi() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  KategoriNotifikasi kategori,  JenisNotifikasi jenis,  String judul,  String isi,  DateTime waktu,  String label,  bool dibaca,  String? aksi)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Notifikasi() when $default != null:
return $default(_that.id,_that.kategori,_that.jenis,_that.judul,_that.isi,_that.waktu,_that.label,_that.dibaca,_that.aksi);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  KategoriNotifikasi kategori,  JenisNotifikasi jenis,  String judul,  String isi,  DateTime waktu,  String label,  bool dibaca,  String? aksi)  $default,) {final _that = this;
switch (_that) {
case _Notifikasi():
return $default(_that.id,_that.kategori,_that.jenis,_that.judul,_that.isi,_that.waktu,_that.label,_that.dibaca,_that.aksi);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  KategoriNotifikasi kategori,  JenisNotifikasi jenis,  String judul,  String isi,  DateTime waktu,  String label,  bool dibaca,  String? aksi)?  $default,) {final _that = this;
switch (_that) {
case _Notifikasi() when $default != null:
return $default(_that.id,_that.kategori,_that.jenis,_that.judul,_that.isi,_that.waktu,_that.label,_that.dibaca,_that.aksi);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Notifikasi implements Notifikasi {
  const _Notifikasi({required this.id, required this.kategori, required this.jenis, required this.judul, required this.isi, required this.waktu, this.label = '', this.dibaca = false, this.aksi});
  factory _Notifikasi.fromJson(Map<String, dynamic> json) => _$NotifikasiFromJson(json);

@override final  String id;
@override final  KategoriNotifikasi kategori;
@override final  JenisNotifikasi jenis;
@override final  String judul;
@override final  String isi;
@override final  DateTime waktu;
/// Label kecil, mis. "QRIS Kantin".
@override@JsonKey() final  String label;
@override@JsonKey() final  bool dibaca;
/// Teks tautan aksi, mis. "Lihat Jadwal Lengkap".
@override final  String? aksi;

/// Create a copy of Notifikasi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotifikasiCopyWith<_Notifikasi> get copyWith => __$NotifikasiCopyWithImpl<_Notifikasi>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotifikasiToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Notifikasi&&(identical(other.id, id) || other.id == id)&&(identical(other.kategori, kategori) || other.kategori == kategori)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.judul, judul) || other.judul == judul)&&(identical(other.isi, isi) || other.isi == isi)&&(identical(other.waktu, waktu) || other.waktu == waktu)&&(identical(other.label, label) || other.label == label)&&(identical(other.dibaca, dibaca) || other.dibaca == dibaca)&&(identical(other.aksi, aksi) || other.aksi == aksi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kategori,jenis,judul,isi,waktu,label,dibaca,aksi);
}

@override
String toString() {
    return 'Notifikasi(id: $id, kategori: $kategori, jenis: $jenis, judul: $judul, isi: $isi, waktu: $waktu, label: $label, dibaca: $dibaca, aksi: $aksi)';
}


}

/// @nodoc
abstract mixin class _$NotifikasiCopyWith<$Res> implements $NotifikasiCopyWith<$Res> {
  factory _$NotifikasiCopyWith(_Notifikasi value, $Res Function(_Notifikasi) _then) = __$NotifikasiCopyWithImpl;
@override @useResult
$Res call({
 String id, KategoriNotifikasi kategori, JenisNotifikasi jenis, String judul, String isi, DateTime waktu, String label, bool dibaca, String? aksi
});




}
/// @nodoc
class __$NotifikasiCopyWithImpl<$Res>
    implements _$NotifikasiCopyWith<$Res> {
  __$NotifikasiCopyWithImpl(this._self, this._then);

  final _Notifikasi _self;
  final $Res Function(_Notifikasi) _then;

/// Create a copy of Notifikasi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kategori = null,Object? jenis = null,Object? judul = null,Object? isi = null,Object? waktu = null,Object? label = null,Object? dibaca = null,Object? aksi = freezed,}) {
  return _then(_Notifikasi(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kategori: null == kategori ? _self.kategori : kategori // ignore: cast_nullable_to_non_nullable
as KategoriNotifikasi,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisNotifikasi,judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,isi: null == isi ? _self.isi : isi // ignore: cast_nullable_to_non_nullable
as String,waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as DateTime,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,dibaca: null == dibaca ? _self.dibaca : dibaca // ignore: cast_nullable_to_non_nullable
as bool,aksi: freezed == aksi ? _self.aksi : aksi // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
