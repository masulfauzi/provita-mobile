// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'security_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Perangkat {

 String get id; String get nama; JenisPerangkat get jenis; String get lokasi; DateTime get terakhirAktif; bool get perangkatIni;
/// Create a copy of Perangkat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerangkatCopyWith<Perangkat> get copyWith => _$PerangkatCopyWithImpl<Perangkat>(this as Perangkat, _$identity);

  /// Serializes this Perangkat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Perangkat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Perangkat&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.jenis, _this.jenis) || other.jenis == _this.jenis)&&(identical(other.lokasi, _this.lokasi) || other.lokasi == _this.lokasi)&&(identical(other.terakhirAktif, _this.terakhirAktif) || other.terakhirAktif == _this.terakhirAktif)&&(identical(other.perangkatIni, _this.perangkatIni) || other.perangkatIni == _this.perangkatIni));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Perangkat;
  return Object.hash(runtimeType,_this.id,_this.nama,_this.jenis,_this.lokasi,_this.terakhirAktif,_this.perangkatIni);
}

@override
String toString() {
  final _this = this as Perangkat;
  return 'Perangkat(id: ${_this.id}, nama: ${_this.nama}, jenis: ${_this.jenis}, lokasi: ${_this.lokasi}, terakhirAktif: ${_this.terakhirAktif}, perangkatIni: ${_this.perangkatIni})';
}


}

/// @nodoc
abstract mixin class $PerangkatCopyWith<$Res>  {
  factory $PerangkatCopyWith(Perangkat value, $Res Function(Perangkat) _then) = _$PerangkatCopyWithImpl;
@useResult
$Res call({
 String id, String nama, JenisPerangkat jenis, String lokasi, DateTime terakhirAktif, bool perangkatIni
});




}
/// @nodoc
class _$PerangkatCopyWithImpl<$Res>
    implements $PerangkatCopyWith<$Res> {
  _$PerangkatCopyWithImpl(this._self, this._then);

  final Perangkat _self;
  final $Res Function(Perangkat) _then;

/// Create a copy of Perangkat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? jenis = null,Object? lokasi = null,Object? terakhirAktif = null,Object? perangkatIni = null,}) {
  return _then(Perangkat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisPerangkat,lokasi: null == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String,terakhirAktif: null == terakhirAktif ? _self.terakhirAktif : terakhirAktif // ignore: cast_nullable_to_non_nullable
as DateTime,perangkatIni: null == perangkatIni ? _self.perangkatIni : perangkatIni // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Perangkat].
extension PerangkatPatterns on Perangkat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Perangkat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Perangkat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Perangkat value)  $default,){
final _that = this;
switch (_that) {
case _Perangkat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Perangkat value)?  $default,){
final _that = this;
switch (_that) {
case _Perangkat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nama,  JenisPerangkat jenis,  String lokasi,  DateTime terakhirAktif,  bool perangkatIni)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Perangkat() when $default != null:
return $default(_that.id,_that.nama,_that.jenis,_that.lokasi,_that.terakhirAktif,_that.perangkatIni);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nama,  JenisPerangkat jenis,  String lokasi,  DateTime terakhirAktif,  bool perangkatIni)  $default,) {final _that = this;
switch (_that) {
case _Perangkat():
return $default(_that.id,_that.nama,_that.jenis,_that.lokasi,_that.terakhirAktif,_that.perangkatIni);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nama,  JenisPerangkat jenis,  String lokasi,  DateTime terakhirAktif,  bool perangkatIni)?  $default,) {final _that = this;
switch (_that) {
case _Perangkat() when $default != null:
return $default(_that.id,_that.nama,_that.jenis,_that.lokasi,_that.terakhirAktif,_that.perangkatIni);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Perangkat implements Perangkat {
  const _Perangkat({required this.id, required this.nama, required this.jenis, required this.lokasi, required this.terakhirAktif, this.perangkatIni = false});
  factory _Perangkat.fromJson(Map<String, dynamic> json) => _$PerangkatFromJson(json);

@override final  String id;
@override final  String nama;
@override final  JenisPerangkat jenis;
@override final  String lokasi;
@override final  DateTime terakhirAktif;
@override@JsonKey() final  bool perangkatIni;

/// Create a copy of Perangkat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PerangkatCopyWith<_Perangkat> get copyWith => __$PerangkatCopyWithImpl<_Perangkat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PerangkatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Perangkat&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.lokasi, lokasi) || other.lokasi == lokasi)&&(identical(other.terakhirAktif, terakhirAktif) || other.terakhirAktif == terakhirAktif)&&(identical(other.perangkatIni, perangkatIni) || other.perangkatIni == perangkatIni));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nama,jenis,lokasi,terakhirAktif,perangkatIni);
}

@override
String toString() {
    return 'Perangkat(id: $id, nama: $nama, jenis: $jenis, lokasi: $lokasi, terakhirAktif: $terakhirAktif, perangkatIni: $perangkatIni)';
}


}

/// @nodoc
abstract mixin class _$PerangkatCopyWith<$Res> implements $PerangkatCopyWith<$Res> {
  factory _$PerangkatCopyWith(_Perangkat value, $Res Function(_Perangkat) _then) = __$PerangkatCopyWithImpl;
@override @useResult
$Res call({
 String id, String nama, JenisPerangkat jenis, String lokasi, DateTime terakhirAktif, bool perangkatIni
});




}
/// @nodoc
class __$PerangkatCopyWithImpl<$Res>
    implements _$PerangkatCopyWith<$Res> {
  __$PerangkatCopyWithImpl(this._self, this._then);

  final _Perangkat _self;
  final $Res Function(_Perangkat) _then;

/// Create a copy of Perangkat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? jenis = null,Object? lokasi = null,Object? terakhirAktif = null,Object? perangkatIni = null,}) {
  return _then(_Perangkat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as JenisPerangkat,lokasi: null == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String,terakhirAktif: null == terakhirAktif ? _self.terakhirAktif : terakhirAktif // ignore: cast_nullable_to_non_nullable
as DateTime,perangkatIni: null == perangkatIni ? _self.perangkatIni : perangkatIni // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PilihanLimit {

 int get nominal; String get label; bool get butuhIzin;
/// Create a copy of PilihanLimit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PilihanLimitCopyWith<PilihanLimit> get copyWith => _$PilihanLimitCopyWithImpl<PilihanLimit>(this as PilihanLimit, _$identity);

  /// Serializes this PilihanLimit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PilihanLimit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PilihanLimit&&(identical(other.nominal, _this.nominal) || other.nominal == _this.nominal)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.butuhIzin, _this.butuhIzin) || other.butuhIzin == _this.butuhIzin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PilihanLimit;
  return Object.hash(runtimeType,_this.nominal,_this.label,_this.butuhIzin);
}

@override
String toString() {
  final _this = this as PilihanLimit;
  return 'PilihanLimit(nominal: ${_this.nominal}, label: ${_this.label}, butuhIzin: ${_this.butuhIzin})';
}


}

/// @nodoc
abstract mixin class $PilihanLimitCopyWith<$Res>  {
  factory $PilihanLimitCopyWith(PilihanLimit value, $Res Function(PilihanLimit) _then) = _$PilihanLimitCopyWithImpl;
@useResult
$Res call({
 int nominal, String label, bool butuhIzin
});




}
/// @nodoc
class _$PilihanLimitCopyWithImpl<$Res>
    implements $PilihanLimitCopyWith<$Res> {
  _$PilihanLimitCopyWithImpl(this._self, this._then);

  final PilihanLimit _self;
  final $Res Function(PilihanLimit) _then;

/// Create a copy of PilihanLimit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nominal = null,Object? label = null,Object? butuhIzin = null,}) {
  return _then(PilihanLimit(
nominal: null == nominal ? _self.nominal : nominal // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,butuhIzin: null == butuhIzin ? _self.butuhIzin : butuhIzin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PilihanLimit].
extension PilihanLimitPatterns on PilihanLimit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PilihanLimit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PilihanLimit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PilihanLimit value)  $default,){
final _that = this;
switch (_that) {
case _PilihanLimit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PilihanLimit value)?  $default,){
final _that = this;
switch (_that) {
case _PilihanLimit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int nominal,  String label,  bool butuhIzin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PilihanLimit() when $default != null:
return $default(_that.nominal,_that.label,_that.butuhIzin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int nominal,  String label,  bool butuhIzin)  $default,) {final _that = this;
switch (_that) {
case _PilihanLimit():
return $default(_that.nominal,_that.label,_that.butuhIzin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int nominal,  String label,  bool butuhIzin)?  $default,) {final _that = this;
switch (_that) {
case _PilihanLimit() when $default != null:
return $default(_that.nominal,_that.label,_that.butuhIzin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PilihanLimit implements PilihanLimit {
  const _PilihanLimit({required this.nominal, required this.label, this.butuhIzin = false});
  factory _PilihanLimit.fromJson(Map<String, dynamic> json) => _$PilihanLimitFromJson(json);

@override final  int nominal;
@override final  String label;
@override@JsonKey() final  bool butuhIzin;

/// Create a copy of PilihanLimit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PilihanLimitCopyWith<_PilihanLimit> get copyWith => __$PilihanLimitCopyWithImpl<_PilihanLimit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PilihanLimitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PilihanLimit&&(identical(other.nominal, nominal) || other.nominal == nominal)&&(identical(other.label, label) || other.label == label)&&(identical(other.butuhIzin, butuhIzin) || other.butuhIzin == butuhIzin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nominal,label,butuhIzin);
}

@override
String toString() {
    return 'PilihanLimit(nominal: $nominal, label: $label, butuhIzin: $butuhIzin)';
}


}

/// @nodoc
abstract mixin class _$PilihanLimitCopyWith<$Res> implements $PilihanLimitCopyWith<$Res> {
  factory _$PilihanLimitCopyWith(_PilihanLimit value, $Res Function(_PilihanLimit) _then) = __$PilihanLimitCopyWithImpl;
@override @useResult
$Res call({
 int nominal, String label, bool butuhIzin
});




}
/// @nodoc
class __$PilihanLimitCopyWithImpl<$Res>
    implements _$PilihanLimitCopyWith<$Res> {
  __$PilihanLimitCopyWithImpl(this._self, this._then);

  final _PilihanLimit _self;
  final $Res Function(_PilihanLimit) _then;

/// Create a copy of PilihanLimit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nominal = null,Object? label = null,Object? butuhIzin = null,}) {
  return _then(_PilihanLimit(
nominal: null == nominal ? _self.nominal : nominal // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,butuhIzin: null == butuhIzin ? _self.butuhIzin : butuhIzin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$SecurityOverview {

 int get limitHarian; int get terpakaiHariIni; List<PilihanLimit> get pilihanLimit; List<Perangkat> get perangkat; int get pinTerakhirDiubahHari; int get biometrikMaksTanpaPin;
/// Create a copy of SecurityOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityOverviewCopyWith<SecurityOverview> get copyWith => _$SecurityOverviewCopyWithImpl<SecurityOverview>(this as SecurityOverview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SecurityOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityOverview&&(identical(other.limitHarian, _this.limitHarian) || other.limitHarian == _this.limitHarian)&&(identical(other.terpakaiHariIni, _this.terpakaiHariIni) || other.terpakaiHariIni == _this.terpakaiHariIni)&&const DeepCollectionEquality().equals(other.pilihanLimit, _this.pilihanLimit)&&const DeepCollectionEquality().equals(other.perangkat, _this.perangkat)&&(identical(other.pinTerakhirDiubahHari, _this.pinTerakhirDiubahHari) || other.pinTerakhirDiubahHari == _this.pinTerakhirDiubahHari)&&(identical(other.biometrikMaksTanpaPin, _this.biometrikMaksTanpaPin) || other.biometrikMaksTanpaPin == _this.biometrikMaksTanpaPin));
}


@override
int get hashCode {
  final _this = this as SecurityOverview;
  return Object.hash(runtimeType,_this.limitHarian,_this.terpakaiHariIni,const DeepCollectionEquality().hash(_this.pilihanLimit),const DeepCollectionEquality().hash(_this.perangkat),_this.pinTerakhirDiubahHari,_this.biometrikMaksTanpaPin);
}

@override
String toString() {
  final _this = this as SecurityOverview;
  return 'SecurityOverview(limitHarian: ${_this.limitHarian}, terpakaiHariIni: ${_this.terpakaiHariIni}, pilihanLimit: ${_this.pilihanLimit}, perangkat: ${_this.perangkat}, pinTerakhirDiubahHari: ${_this.pinTerakhirDiubahHari}, biometrikMaksTanpaPin: ${_this.biometrikMaksTanpaPin})';
}


}

/// @nodoc
abstract mixin class $SecurityOverviewCopyWith<$Res>  {
  factory $SecurityOverviewCopyWith(SecurityOverview value, $Res Function(SecurityOverview) _then) = _$SecurityOverviewCopyWithImpl;
@useResult
$Res call({
 int limitHarian, int terpakaiHariIni, List<PilihanLimit> pilihanLimit, List<Perangkat> perangkat, int pinTerakhirDiubahHari, int biometrikMaksTanpaPin
});




}
/// @nodoc
class _$SecurityOverviewCopyWithImpl<$Res>
    implements $SecurityOverviewCopyWith<$Res> {
  _$SecurityOverviewCopyWithImpl(this._self, this._then);

  final SecurityOverview _self;
  final $Res Function(SecurityOverview) _then;

/// Create a copy of SecurityOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? limitHarian = null,Object? terpakaiHariIni = null,Object? pilihanLimit = null,Object? perangkat = null,Object? pinTerakhirDiubahHari = null,Object? biometrikMaksTanpaPin = null,}) {
  return _then(SecurityOverview(
limitHarian: null == limitHarian ? _self.limitHarian : limitHarian // ignore: cast_nullable_to_non_nullable
as int,terpakaiHariIni: null == terpakaiHariIni ? _self.terpakaiHariIni : terpakaiHariIni // ignore: cast_nullable_to_non_nullable
as int,pilihanLimit: null == pilihanLimit ? _self.pilihanLimit : pilihanLimit // ignore: cast_nullable_to_non_nullable
as List<PilihanLimit>,perangkat: null == perangkat ? _self.perangkat : perangkat // ignore: cast_nullable_to_non_nullable
as List<Perangkat>,pinTerakhirDiubahHari: null == pinTerakhirDiubahHari ? _self.pinTerakhirDiubahHari : pinTerakhirDiubahHari // ignore: cast_nullable_to_non_nullable
as int,biometrikMaksTanpaPin: null == biometrikMaksTanpaPin ? _self.biometrikMaksTanpaPin : biometrikMaksTanpaPin // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityOverview].
extension SecurityOverviewPatterns on SecurityOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityOverview value)  $default,){
final _that = this;
switch (_that) {
case _SecurityOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityOverview value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int limitHarian,  int terpakaiHariIni,  List<PilihanLimit> pilihanLimit,  List<Perangkat> perangkat,  int pinTerakhirDiubahHari,  int biometrikMaksTanpaPin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityOverview() when $default != null:
return $default(_that.limitHarian,_that.terpakaiHariIni,_that.pilihanLimit,_that.perangkat,_that.pinTerakhirDiubahHari,_that.biometrikMaksTanpaPin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int limitHarian,  int terpakaiHariIni,  List<PilihanLimit> pilihanLimit,  List<Perangkat> perangkat,  int pinTerakhirDiubahHari,  int biometrikMaksTanpaPin)  $default,) {final _that = this;
switch (_that) {
case _SecurityOverview():
return $default(_that.limitHarian,_that.terpakaiHariIni,_that.pilihanLimit,_that.perangkat,_that.pinTerakhirDiubahHari,_that.biometrikMaksTanpaPin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int limitHarian,  int terpakaiHariIni,  List<PilihanLimit> pilihanLimit,  List<Perangkat> perangkat,  int pinTerakhirDiubahHari,  int biometrikMaksTanpaPin)?  $default,) {final _that = this;
switch (_that) {
case _SecurityOverview() when $default != null:
return $default(_that.limitHarian,_that.terpakaiHariIni,_that.pilihanLimit,_that.perangkat,_that.pinTerakhirDiubahHari,_that.biometrikMaksTanpaPin);case _:
  return null;

}
}

}

/// @nodoc


class _SecurityOverview extends SecurityOverview {
  const _SecurityOverview({required this.limitHarian, required this.terpakaiHariIni, required  List<PilihanLimit> pilihanLimit, required  List<Perangkat> perangkat, required this.pinTerakhirDiubahHari, required this.biometrikMaksTanpaPin}): _pilihanLimit = pilihanLimit,_perangkat = perangkat,super._();
  

@override final  int limitHarian;
@override final  int terpakaiHariIni;
 final  List<PilihanLimit> _pilihanLimit;
@override List<PilihanLimit> get pilihanLimit {
  if (_pilihanLimit is EqualUnmodifiableListView) return _pilihanLimit;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pilihanLimit);
}

 final  List<Perangkat> _perangkat;
@override List<Perangkat> get perangkat {
  if (_perangkat is EqualUnmodifiableListView) return _perangkat;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_perangkat);
}

@override final  int pinTerakhirDiubahHari;
@override final  int biometrikMaksTanpaPin;

/// Create a copy of SecurityOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityOverviewCopyWith<_SecurityOverview> get copyWith => __$SecurityOverviewCopyWithImpl<_SecurityOverview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityOverview&&(identical(other.limitHarian, limitHarian) || other.limitHarian == limitHarian)&&(identical(other.terpakaiHariIni, terpakaiHariIni) || other.terpakaiHariIni == terpakaiHariIni)&&const DeepCollectionEquality().equals(other.pilihanLimit, _pilihanLimit)&&const DeepCollectionEquality().equals(other.perangkat, _perangkat)&&(identical(other.pinTerakhirDiubahHari, pinTerakhirDiubahHari) || other.pinTerakhirDiubahHari == pinTerakhirDiubahHari)&&(identical(other.biometrikMaksTanpaPin, biometrikMaksTanpaPin) || other.biometrikMaksTanpaPin == biometrikMaksTanpaPin));
}


@override
int get hashCode {
    return Object.hash(runtimeType,limitHarian,terpakaiHariIni,const DeepCollectionEquality().hash(_pilihanLimit),const DeepCollectionEquality().hash(_perangkat),pinTerakhirDiubahHari,biometrikMaksTanpaPin);
}

@override
String toString() {
    return 'SecurityOverview(limitHarian: $limitHarian, terpakaiHariIni: $terpakaiHariIni, pilihanLimit: $pilihanLimit, perangkat: $perangkat, pinTerakhirDiubahHari: $pinTerakhirDiubahHari, biometrikMaksTanpaPin: $biometrikMaksTanpaPin)';
}


}

/// @nodoc
abstract mixin class _$SecurityOverviewCopyWith<$Res> implements $SecurityOverviewCopyWith<$Res> {
  factory _$SecurityOverviewCopyWith(_SecurityOverview value, $Res Function(_SecurityOverview) _then) = __$SecurityOverviewCopyWithImpl;
@override @useResult
$Res call({
 int limitHarian, int terpakaiHariIni, List<PilihanLimit> pilihanLimit, List<Perangkat> perangkat, int pinTerakhirDiubahHari, int biometrikMaksTanpaPin
});




}
/// @nodoc
class __$SecurityOverviewCopyWithImpl<$Res>
    implements _$SecurityOverviewCopyWith<$Res> {
  __$SecurityOverviewCopyWithImpl(this._self, this._then);

  final _SecurityOverview _self;
  final $Res Function(_SecurityOverview) _then;

/// Create a copy of SecurityOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? limitHarian = null,Object? terpakaiHariIni = null,Object? pilihanLimit = null,Object? perangkat = null,Object? pinTerakhirDiubahHari = null,Object? biometrikMaksTanpaPin = null,}) {
  return _then(_SecurityOverview(
limitHarian: null == limitHarian ? _self.limitHarian : limitHarian // ignore: cast_nullable_to_non_nullable
as int,terpakaiHariIni: null == terpakaiHariIni ? _self.terpakaiHariIni : terpakaiHariIni // ignore: cast_nullable_to_non_nullable
as int,pilihanLimit: null == pilihanLimit ? _self._pilihanLimit : pilihanLimit // ignore: cast_nullable_to_non_nullable
as List<PilihanLimit>,perangkat: null == perangkat ? _self._perangkat : perangkat // ignore: cast_nullable_to_non_nullable
as List<Perangkat>,pinTerakhirDiubahHari: null == pinTerakhirDiubahHari ? _self.pinTerakhirDiubahHari : pinTerakhirDiubahHari // ignore: cast_nullable_to_non_nullable
as int,biometrikMaksTanpaPin: null == biometrikMaksTanpaPin ? _self.biometrikMaksTanpaPin : biometrikMaksTanpaPin // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
