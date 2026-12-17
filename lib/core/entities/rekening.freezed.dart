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

 String get id; String get nomor; String get nama; JenisRekening get jenis;/// Saldo dalam **sen** (int, tidak pernah double).
 int get saldoSen; StatusRekening get status; bool get utama; DateTime? get tanggalBuka;/// Persen per tahun apa adanya dari server, mis. "3.50".
 String? get sukuBunga; DateTime? get jatuhTempo;
/// Create a copy of Rekening
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RekeningCopyWith<Rekening> get copyWith => _$RekeningCopyWithImpl<Rekening>(this as Rekening, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Rekening;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Rekening&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nomor, _this.nomor) || other.nomor == _this.nomor)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.jenis, _this.jenis) || other.jenis == _this.jenis)&&(identical(other.saldoSen, _this.saldoSen) || other.saldoSen == _this.saldoSen)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.utama, _this.utama) || other.utama == _this.utama)&&(identical(other.tanggalBuka, _this.tanggalBuka) || other.tanggalBuka == _this.tanggalBuka)&&(identical(other.sukuBunga, _this.sukuBunga) || other.sukuBunga == _this.sukuBunga)&&(identical(other.jatuhTempo, _this.jatuhTempo) || other.jatuhTempo == _this.jatuhTempo));
}


@override
int get hashCode {
  final _this = this as Rekening;
  return Object.hash(runtimeType,_this.id,_this.nomor,_this.nama,_this.jenis,_this.saldoSen,_this.status,_this.utama,_this.tanggalBuka,_this.sukuBunga,_this.jatuhTempo);
}

@override
String toString() {
  final _this = this as Rekening;
  return 'Rekening(id: ${_this.id}, nomor: ${_this.nomor}, nama: ${_this.nama}, jenis: ${_this.jenis}, saldoSen: ${_this.saldoSen}, status: ${_this.status}, utama: ${_this.utama}, tanggalBuka: ${_this.tanggalBuka}, sukuBunga: ${_this.sukuBunga}, jatuhTempo: ${_this.jatuhTempo})';
}


}

/// @nodoc
abstract mixin class $RekeningCopyWith<$Res>  {
  factory $RekeningCopyWith(Rekening value, $Res Function(Rekening) _then) = _$RekeningCopyWithImpl;
@useResult
$Res call({
 String id, String nomor, String nama, JenisRekening jenis, int saldoSen, StatusRekening status, bool utama, DateTime? tanggalBuka, String? sukuBunga, DateTime? jatuhTempo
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nomor = null,Object? nama = null,Object? jenis = null,Object? saldoSen = null,Object? status = null,Object? utama = null,Object? tanggalBuka = freezed,Object? sukuBunga = freezed,Object? jatuhTempo = freezed,}) {
  return _then(Rekening(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nomor: null == nomor ? _self.nomor : nomor // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisRekening,saldoSen: null == saldoSen ? _self.saldoSen : saldoSen // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusRekening,utama: null == utama ? _self.utama : utama // ignore: cast_nullable_to_non_nullable
as bool,tanggalBuka: freezed == tanggalBuka ? _self.tanggalBuka : tanggalBuka // ignore: cast_nullable_to_non_nullable
as DateTime?,sukuBunga: freezed == sukuBunga ? _self.sukuBunga : sukuBunga // ignore: cast_nullable_to_non_nullable
as String?,jatuhTempo: freezed == jatuhTempo ? _self.jatuhTempo : jatuhTempo // ignore: cast_nullable_to_non_nullable
as DateTime?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nomor,  String nama,  JenisRekening jenis,  int saldoSen,  StatusRekening status,  bool utama,  DateTime? tanggalBuka,  String? sukuBunga,  DateTime? jatuhTempo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Rekening() when $default != null:
return $default(_that.id,_that.nomor,_that.nama,_that.jenis,_that.saldoSen,_that.status,_that.utama,_that.tanggalBuka,_that.sukuBunga,_that.jatuhTempo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nomor,  String nama,  JenisRekening jenis,  int saldoSen,  StatusRekening status,  bool utama,  DateTime? tanggalBuka,  String? sukuBunga,  DateTime? jatuhTempo)  $default,) {final _that = this;
switch (_that) {
case _Rekening():
return $default(_that.id,_that.nomor,_that.nama,_that.jenis,_that.saldoSen,_that.status,_that.utama,_that.tanggalBuka,_that.sukuBunga,_that.jatuhTempo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nomor,  String nama,  JenisRekening jenis,  int saldoSen,  StatusRekening status,  bool utama,  DateTime? tanggalBuka,  String? sukuBunga,  DateTime? jatuhTempo)?  $default,) {final _that = this;
switch (_that) {
case _Rekening() when $default != null:
return $default(_that.id,_that.nomor,_that.nama,_that.jenis,_that.saldoSen,_that.status,_that.utama,_that.tanggalBuka,_that.sukuBunga,_that.jatuhTempo);case _:
  return null;

}
}

}

/// @nodoc


class _Rekening extends Rekening {
  const _Rekening({required this.id, required this.nomor, required this.nama, required this.jenis, required this.saldoSen, this.status = StatusRekening.aktif, this.utama = false, this.tanggalBuka, this.sukuBunga, this.jatuhTempo}): super._();
  

@override final  String id;
@override final  String nomor;
@override final  String nama;
@override final  JenisRekening jenis;
/// Saldo dalam **sen** (int, tidak pernah double).
@override final  int saldoSen;
@override@JsonKey() final  StatusRekening status;
@override@JsonKey() final  bool utama;
@override final  DateTime? tanggalBuka;
/// Persen per tahun apa adanya dari server, mis. "3.50".
@override final  String? sukuBunga;
@override final  DateTime? jatuhTempo;

/// Create a copy of Rekening
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RekeningCopyWith<_Rekening> get copyWith => __$RekeningCopyWithImpl<_Rekening>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Rekening&&(identical(other.id, id) || other.id == id)&&(identical(other.nomor, nomor) || other.nomor == nomor)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.saldoSen, saldoSen) || other.saldoSen == saldoSen)&&(identical(other.status, status) || other.status == status)&&(identical(other.utama, utama) || other.utama == utama)&&(identical(other.tanggalBuka, tanggalBuka) || other.tanggalBuka == tanggalBuka)&&(identical(other.sukuBunga, sukuBunga) || other.sukuBunga == sukuBunga)&&(identical(other.jatuhTempo, jatuhTempo) || other.jatuhTempo == jatuhTempo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,nomor,nama,jenis,saldoSen,status,utama,tanggalBuka,sukuBunga,jatuhTempo);
}

@override
String toString() {
    return 'Rekening(id: $id, nomor: $nomor, nama: $nama, jenis: $jenis, saldoSen: $saldoSen, status: $status, utama: $utama, tanggalBuka: $tanggalBuka, sukuBunga: $sukuBunga, jatuhTempo: $jatuhTempo)';
}


}

/// @nodoc
abstract mixin class _$RekeningCopyWith<$Res> implements $RekeningCopyWith<$Res> {
  factory _$RekeningCopyWith(_Rekening value, $Res Function(_Rekening) _then) = __$RekeningCopyWithImpl;
@override @useResult
$Res call({
 String id, String nomor, String nama, JenisRekening jenis, int saldoSen, StatusRekening status, bool utama, DateTime? tanggalBuka, String? sukuBunga, DateTime? jatuhTempo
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nomor = null,Object? nama = null,Object? jenis = null,Object? saldoSen = null,Object? status = null,Object? utama = null,Object? tanggalBuka = freezed,Object? sukuBunga = freezed,Object? jatuhTempo = freezed,}) {
  return _then(_Rekening(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nomor: null == nomor ? _self.nomor : nomor // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisRekening,saldoSen: null == saldoSen ? _self.saldoSen : saldoSen // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusRekening,utama: null == utama ? _self.utama : utama // ignore: cast_nullable_to_non_nullable
as bool,tanggalBuka: freezed == tanggalBuka ? _self.tanggalBuka : tanggalBuka // ignore: cast_nullable_to_non_nullable
as DateTime?,sukuBunga: freezed == sukuBunga ? _self.sukuBunga : sukuBunga // ignore: cast_nullable_to_non_nullable
as String?,jatuhTempo: freezed == jatuhTempo ? _self.jatuhTempo : jatuhTempo // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
