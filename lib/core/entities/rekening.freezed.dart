// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rekening.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Rekening {

 String get id; String get nomor; String get nama; JenisRekening get jenis;/// Saldo dalam rupiah (int, tidak pernah double).
 int get saldo;/// Label kecil di kartu, mis. "SPP & Ujian".
 String? get label;/// Keterangan status saldo, mis. "SPP Nov Tersedia".
 String? get keterangan; bool get aktif; bool get utama;
/// Create a copy of Rekening
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RekeningCopyWith<Rekening> get copyWith => _$RekeningCopyWithImpl<Rekening>(this as Rekening, _$identity);

  /// Serializes this Rekening to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Rekening;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Rekening&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nomor, _this.nomor) || other.nomor == _this.nomor)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.jenis, _this.jenis) || other.jenis == _this.jenis)&&(identical(other.saldo, _this.saldo) || other.saldo == _this.saldo)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.keterangan, _this.keterangan) || other.keterangan == _this.keterangan)&&(identical(other.aktif, _this.aktif) || other.aktif == _this.aktif)&&(identical(other.utama, _this.utama) || other.utama == _this.utama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Rekening;
  return Object.hash(runtimeType,_this.id,_this.nomor,_this.nama,_this.jenis,_this.saldo,_this.label,_this.keterangan,_this.aktif,_this.utama);
}

@override
String toString() {
  final _this = this as Rekening;
  return 'Rekening(id: ${_this.id}, nomor: ${_this.nomor}, nama: ${_this.nama}, jenis: ${_this.jenis}, saldo: ${_this.saldo}, label: ${_this.label}, keterangan: ${_this.keterangan}, aktif: ${_this.aktif}, utama: ${_this.utama})';
}


}

/// @nodoc
abstract mixin class $RekeningCopyWith<$Res>  {
  factory $RekeningCopyWith(Rekening value, $Res Function(Rekening) _then) = _$RekeningCopyWithImpl;
@useResult
$Res call({
 String id, String nomor, String nama, JenisRekening jenis, int saldo, String? label, String? keterangan, bool aktif, bool utama
});




}
/// @nodoc
class _$RekeningCopyWithImpl<$Res>
    implements $RekeningCopyWith<$Res> {
  _$RekeningCopyWithImpl(this._self, this._then);

  final Rekening _self;
  final $Res Function(Rekening) _then;

/// Create a copy of Rekening
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nomor = null,Object? nama = null,Object? jenis = null,Object? saldo = null,Object? label = freezed,Object? keterangan = freezed,Object? aktif = null,Object? utama = null,}) {
  return _then(Rekening(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nomor: null == nomor ? _self.nomor : nomor // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisRekening,saldo: null == saldo ? _self.saldo : saldo // ignore: cast_nullable_to_non_nullable
as int,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,aktif: null == aktif ? _self.aktif : aktif // ignore: cast_nullable_to_non_nullable
as bool,utama: null == utama ? _self.utama : utama // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Rekening].
extension RekeningPatterns on Rekening {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Rekening value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Rekening() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Rekening value)  $default,){
final _that = this;
switch (_that) {
case _Rekening():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Rekening value)?  $default,){
final _that = this;
switch (_that) {
case _Rekening() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nomor,  String nama,  JenisRekening jenis,  int saldo,  String? label,  String? keterangan,  bool aktif,  bool utama)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Rekening() when $default != null:
return $default(_that.id,_that.nomor,_that.nama,_that.jenis,_that.saldo,_that.label,_that.keterangan,_that.aktif,_that.utama);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nomor,  String nama,  JenisRekening jenis,  int saldo,  String? label,  String? keterangan,  bool aktif,  bool utama)  $default,) {final _that = this;
switch (_that) {
case _Rekening():
return $default(_that.id,_that.nomor,_that.nama,_that.jenis,_that.saldo,_that.label,_that.keterangan,_that.aktif,_that.utama);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nomor,  String nama,  JenisRekening jenis,  int saldo,  String? label,  String? keterangan,  bool aktif,  bool utama)?  $default,) {final _that = this;
switch (_that) {
case _Rekening() when $default != null:
return $default(_that.id,_that.nomor,_that.nama,_that.jenis,_that.saldo,_that.label,_that.keterangan,_that.aktif,_that.utama);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Rekening extends Rekening {
  const _Rekening({required this.id, required this.nomor, required this.nama, required this.jenis, required this.saldo, this.label, this.keterangan, this.aktif = true, this.utama = false}): super._();
  factory _Rekening.fromJson(Map<String, dynamic> json) => _$RekeningFromJson(json);

@override final  String id;
@override final  String nomor;
@override final  String nama;
@override final  JenisRekening jenis;
/// Saldo dalam rupiah (int, tidak pernah double).
@override final  int saldo;
/// Label kecil di kartu, mis. "SPP & Ujian".
@override final  String? label;
/// Keterangan status saldo, mis. "SPP Nov Tersedia".
@override final  String? keterangan;
@override@JsonKey() final  bool aktif;
@override@JsonKey() final  bool utama;

/// Create a copy of Rekening
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RekeningCopyWith<_Rekening> get copyWith => __$RekeningCopyWithImpl<_Rekening>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RekeningToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Rekening&&(identical(other.id, id) || other.id == id)&&(identical(other.nomor, nomor) || other.nomor == nomor)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.saldo, saldo) || other.saldo == saldo)&&(identical(other.label, label) || other.label == label)&&(identical(other.keterangan, keterangan) || other.keterangan == keterangan)&&(identical(other.aktif, aktif) || other.aktif == aktif)&&(identical(other.utama, utama) || other.utama == utama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nomor,nama,jenis,saldo,label,keterangan,aktif,utama);
}

@override
String toString() {
    return 'Rekening(id: $id, nomor: $nomor, nama: $nama, jenis: $jenis, saldo: $saldo, label: $label, keterangan: $keterangan, aktif: $aktif, utama: $utama)';
}


}

/// @nodoc
abstract mixin class _$RekeningCopyWith<$Res> implements $RekeningCopyWith<$Res> {
  factory _$RekeningCopyWith(_Rekening value, $Res Function(_Rekening) _then) = __$RekeningCopyWithImpl;
@override @useResult
$Res call({
 String id, String nomor, String nama, JenisRekening jenis, int saldo, String? label, String? keterangan, bool aktif, bool utama
});




}
/// @nodoc
class __$RekeningCopyWithImpl<$Res>
    implements _$RekeningCopyWith<$Res> {
  __$RekeningCopyWithImpl(this._self, this._then);

  final _Rekening _self;
  final $Res Function(_Rekening) _then;

/// Create a copy of Rekening
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nomor = null,Object? nama = null,Object? jenis = null,Object? saldo = null,Object? label = freezed,Object? keterangan = freezed,Object? aktif = null,Object? utama = null,}) {
  return _then(_Rekening(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nomor: null == nomor ? _self.nomor : nomor // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisRekening,saldo: null == saldo ? _self.saldo : saldo // ignore: cast_nullable_to_non_nullable
as int,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,aktif: null == aktif ? _self.aktif : aktif // ignore: cast_nullable_to_non_nullable
as bool,utama: null == utama ? _self.utama : utama // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
