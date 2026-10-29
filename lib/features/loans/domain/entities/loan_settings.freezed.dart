// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loan_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TujuanPinjaman {

 String get id; String get label; String get ikon;
/// Create a copy of TujuanPinjaman
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TujuanPinjamanCopyWith<TujuanPinjaman> get copyWith => _$TujuanPinjamanCopyWithImpl<TujuanPinjaman>(this as TujuanPinjaman, _$identity);

  /// Serializes this TujuanPinjaman to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TujuanPinjaman;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TujuanPinjaman&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.ikon, _this.ikon) || other.ikon == _this.ikon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TujuanPinjaman;
  return Object.hash(runtimeType,_this.id,_this.label,_this.ikon);
}

@override
String toString() {
  final _this = this as TujuanPinjaman;
  return 'TujuanPinjaman(id: ${_this.id}, label: ${_this.label}, ikon: ${_this.ikon})';
}


}

/// @nodoc
abstract mixin class $TujuanPinjamanCopyWith<$Res>  {
  factory $TujuanPinjamanCopyWith(TujuanPinjaman value, $Res Function(TujuanPinjaman) _then) = _$TujuanPinjamanCopyWithImpl;
@useResult
$Res call({
 String id, String label, String ikon
});




}
/// @nodoc
class _$TujuanPinjamanCopyWithImpl<$Res>
    implements $TujuanPinjamanCopyWith<$Res> {
  _$TujuanPinjamanCopyWithImpl(this._self, this._then);

  final TujuanPinjaman _self;
  final $Res Function(TujuanPinjaman) _then;

/// Create a copy of TujuanPinjaman
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? ikon = null,}) {
  return _then(TujuanPinjaman(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,ikon: null == ikon ? _self.ikon : ikon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TujuanPinjaman].
extension TujuanPinjamanPatterns on TujuanPinjaman {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TujuanPinjaman value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TujuanPinjaman() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TujuanPinjaman value)  $default,){
final _that = this;
switch (_that) {
case _TujuanPinjaman():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TujuanPinjaman value)?  $default,){
final _that = this;
switch (_that) {
case _TujuanPinjaman() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  String ikon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TujuanPinjaman() when $default != null:
return $default(_that.id,_that.label,_that.ikon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  String ikon)  $default,) {final _that = this;
switch (_that) {
case _TujuanPinjaman():
return $default(_that.id,_that.label,_that.ikon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  String ikon)?  $default,) {final _that = this;
switch (_that) {
case _TujuanPinjaman() when $default != null:
return $default(_that.id,_that.label,_that.ikon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TujuanPinjaman implements TujuanPinjaman {
  const _TujuanPinjaman({required this.id, required this.label, required this.ikon});
  factory _TujuanPinjaman.fromJson(Map<String, dynamic> json) => _$TujuanPinjamanFromJson(json);

@override final  String id;
@override final  String label;
@override final  String ikon;

/// Create a copy of TujuanPinjaman
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TujuanPinjamanCopyWith<_TujuanPinjaman> get copyWith => __$TujuanPinjamanCopyWithImpl<_TujuanPinjaman>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TujuanPinjamanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TujuanPinjaman&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.ikon, ikon) || other.ikon == ikon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,ikon);
}

@override
String toString() {
    return 'TujuanPinjaman(id: $id, label: $label, ikon: $ikon)';
}


}

/// @nodoc
abstract mixin class _$TujuanPinjamanCopyWith<$Res> implements $TujuanPinjamanCopyWith<$Res> {
  factory _$TujuanPinjamanCopyWith(_TujuanPinjaman value, $Res Function(_TujuanPinjaman) _then) = __$TujuanPinjamanCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, String ikon
});




}
/// @nodoc
class __$TujuanPinjamanCopyWithImpl<$Res>
    implements _$TujuanPinjamanCopyWith<$Res> {
  __$TujuanPinjamanCopyWithImpl(this._self, this._then);

  final _TujuanPinjaman _self;
  final $Res Function(_TujuanPinjaman) _then;

/// Create a copy of TujuanPinjaman
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? ikon = null,}) {
  return _then(_TujuanPinjaman(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,ikon: null == ikon ? _self.ikon : ikon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$KontakBankMini {

 String get nama; String get jam; String get whatsapp; String get lokasi;
/// Create a copy of KontakBankMini
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KontakBankMiniCopyWith<KontakBankMini> get copyWith => _$KontakBankMiniCopyWithImpl<KontakBankMini>(this as KontakBankMini, _$identity);

  /// Serializes this KontakBankMini to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KontakBankMini;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KontakBankMini&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.jam, _this.jam) || other.jam == _this.jam)&&(identical(other.whatsapp, _this.whatsapp) || other.whatsapp == _this.whatsapp)&&(identical(other.lokasi, _this.lokasi) || other.lokasi == _this.lokasi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KontakBankMini;
  return Object.hash(runtimeType,_this.nama,_this.jam,_this.whatsapp,_this.lokasi);
}

@override
String toString() {
  final _this = this as KontakBankMini;
  return 'KontakBankMini(nama: ${_this.nama}, jam: ${_this.jam}, whatsapp: ${_this.whatsapp}, lokasi: ${_this.lokasi})';
}


}

/// @nodoc
abstract mixin class $KontakBankMiniCopyWith<$Res>  {
  factory $KontakBankMiniCopyWith(KontakBankMini value, $Res Function(KontakBankMini) _then) = _$KontakBankMiniCopyWithImpl;
@useResult
$Res call({
 String nama, String jam, String whatsapp, String lokasi
});




}
/// @nodoc
class _$KontakBankMiniCopyWithImpl<$Res>
    implements $KontakBankMiniCopyWith<$Res> {
  _$KontakBankMiniCopyWithImpl(this._self, this._then);

  final KontakBankMini _self;
  final $Res Function(KontakBankMini) _then;

/// Create a copy of KontakBankMini
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nama = null,Object? jam = null,Object? whatsapp = null,Object? lokasi = null,}) {
  return _then(KontakBankMini(
nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jam: null == jam ? _self.jam : jam // ignore: cast_nullable_to_non_nullable
as String,whatsapp: null == whatsapp ? _self.whatsapp : whatsapp // ignore: cast_nullable_to_non_nullable
as String,lokasi: null == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [KontakBankMini].
extension KontakBankMiniPatterns on KontakBankMini {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KontakBankMini value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KontakBankMini() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KontakBankMini value)  $default,){
final _that = this;
switch (_that) {
case _KontakBankMini():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KontakBankMini value)?  $default,){
final _that = this;
switch (_that) {
case _KontakBankMini() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nama,  String jam,  String whatsapp,  String lokasi)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KontakBankMini() when $default != null:
return $default(_that.nama,_that.jam,_that.whatsapp,_that.lokasi);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nama,  String jam,  String whatsapp,  String lokasi)  $default,) {final _that = this;
switch (_that) {
case _KontakBankMini():
return $default(_that.nama,_that.jam,_that.whatsapp,_that.lokasi);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nama,  String jam,  String whatsapp,  String lokasi)?  $default,) {final _that = this;
switch (_that) {
case _KontakBankMini() when $default != null:
return $default(_that.nama,_that.jam,_that.whatsapp,_that.lokasi);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KontakBankMini implements KontakBankMini {
  const _KontakBankMini({required this.nama, required this.jam, required this.whatsapp, required this.lokasi});
  factory _KontakBankMini.fromJson(Map<String, dynamic> json) => _$KontakBankMiniFromJson(json);

@override final  String nama;
@override final  String jam;
@override final  String whatsapp;
@override final  String lokasi;

/// Create a copy of KontakBankMini
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KontakBankMiniCopyWith<_KontakBankMini> get copyWith => __$KontakBankMiniCopyWithImpl<_KontakBankMini>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KontakBankMiniToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KontakBankMini&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.jam, jam) || other.jam == jam)&&(identical(other.whatsapp, whatsapp) || other.whatsapp == whatsapp)&&(identical(other.lokasi, lokasi) || other.lokasi == lokasi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nama,jam,whatsapp,lokasi);
}

@override
String toString() {
    return 'KontakBankMini(nama: $nama, jam: $jam, whatsapp: $whatsapp, lokasi: $lokasi)';
}


}

/// @nodoc
abstract mixin class _$KontakBankMiniCopyWith<$Res> implements $KontakBankMiniCopyWith<$Res> {
  factory _$KontakBankMiniCopyWith(_KontakBankMini value, $Res Function(_KontakBankMini) _then) = __$KontakBankMiniCopyWithImpl;
@override @useResult
$Res call({
 String nama, String jam, String whatsapp, String lokasi
});




}
/// @nodoc
class __$KontakBankMiniCopyWithImpl<$Res>
    implements _$KontakBankMiniCopyWith<$Res> {
  __$KontakBankMiniCopyWithImpl(this._self, this._then);

  final _KontakBankMini _self;
  final $Res Function(_KontakBankMini) _then;

/// Create a copy of KontakBankMini
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nama = null,Object? jam = null,Object? whatsapp = null,Object? lokasi = null,}) {
  return _then(_KontakBankMini(
nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,jam: null == jam ? _self.jam : jam // ignore: cast_nullable_to_non_nullable
as String,whatsapp: null == whatsapp ? _self.whatsapp : whatsapp // ignore: cast_nullable_to_non_nullable
as String,lokasi: null == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LoanSettings {

 int get plafonMin; int get plafonMax; int get plafonStep; int get plafonDefault; List<int> get tenorBulan; int get tenorDefault; double get jasaPersenPerTahun; List<TujuanPinjaman> get tujuan; KontakBankMini get kontak; int get biayaAdmin;
/// Create a copy of LoanSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoanSettingsCopyWith<LoanSettings> get copyWith => _$LoanSettingsCopyWithImpl<LoanSettings>(this as LoanSettings, _$identity);

  /// Serializes this LoanSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoanSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoanSettings&&(identical(other.plafonMin, _this.plafonMin) || other.plafonMin == _this.plafonMin)&&(identical(other.plafonMax, _this.plafonMax) || other.plafonMax == _this.plafonMax)&&(identical(other.plafonStep, _this.plafonStep) || other.plafonStep == _this.plafonStep)&&(identical(other.plafonDefault, _this.plafonDefault) || other.plafonDefault == _this.plafonDefault)&&const DeepCollectionEquality().equals(other.tenorBulan, _this.tenorBulan)&&(identical(other.tenorDefault, _this.tenorDefault) || other.tenorDefault == _this.tenorDefault)&&(identical(other.jasaPersenPerTahun, _this.jasaPersenPerTahun) || other.jasaPersenPerTahun == _this.jasaPersenPerTahun)&&const DeepCollectionEquality().equals(other.tujuan, _this.tujuan)&&(identical(other.kontak, _this.kontak) || other.kontak == _this.kontak)&&(identical(other.biayaAdmin, _this.biayaAdmin) || other.biayaAdmin == _this.biayaAdmin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoanSettings;
  return Object.hash(runtimeType,_this.plafonMin,_this.plafonMax,_this.plafonStep,_this.plafonDefault,const DeepCollectionEquality().hash(_this.tenorBulan),_this.tenorDefault,_this.jasaPersenPerTahun,const DeepCollectionEquality().hash(_this.tujuan),_this.kontak,_this.biayaAdmin);
}

@override
String toString() {
  final _this = this as LoanSettings;
  return 'LoanSettings(plafonMin: ${_this.plafonMin}, plafonMax: ${_this.plafonMax}, plafonStep: ${_this.plafonStep}, plafonDefault: ${_this.plafonDefault}, tenorBulan: ${_this.tenorBulan}, tenorDefault: ${_this.tenorDefault}, jasaPersenPerTahun: ${_this.jasaPersenPerTahun}, tujuan: ${_this.tujuan}, kontak: ${_this.kontak}, biayaAdmin: ${_this.biayaAdmin})';
}


}

/// @nodoc
abstract mixin class $LoanSettingsCopyWith<$Res>  {
  factory $LoanSettingsCopyWith(LoanSettings value, $Res Function(LoanSettings) _then) = _$LoanSettingsCopyWithImpl;
@useResult
$Res call({
 int plafonMin, int plafonMax, int plafonStep, int plafonDefault, List<int> tenorBulan, int tenorDefault, double jasaPersenPerTahun, List<TujuanPinjaman> tujuan, KontakBankMini kontak, int biayaAdmin
});


$KontakBankMiniCopyWith<$Res> get kontak;

}
/// @nodoc
class _$LoanSettingsCopyWithImpl<$Res>
    implements $LoanSettingsCopyWith<$Res> {
  _$LoanSettingsCopyWithImpl(this._self, this._then);

  final LoanSettings _self;
  final $Res Function(LoanSettings) _then;

/// Create a copy of LoanSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plafonMin = null,Object? plafonMax = null,Object? plafonStep = null,Object? plafonDefault = null,Object? tenorBulan = null,Object? tenorDefault = null,Object? jasaPersenPerTahun = null,Object? tujuan = null,Object? kontak = null,Object? biayaAdmin = null,}) {
  return _then(LoanSettings(
plafonMin: null == plafonMin ? _self.plafonMin : plafonMin // ignore: cast_nullable_to_non_nullable
as int,plafonMax: null == plafonMax ? _self.plafonMax : plafonMax // ignore: cast_nullable_to_non_nullable
as int,plafonStep: null == plafonStep ? _self.plafonStep : plafonStep // ignore: cast_nullable_to_non_nullable
as int,plafonDefault: null == plafonDefault ? _self.plafonDefault : plafonDefault // ignore: cast_nullable_to_non_nullable
as int,tenorBulan: null == tenorBulan ? _self.tenorBulan : tenorBulan // ignore: cast_nullable_to_non_nullable
as List<int>,tenorDefault: null == tenorDefault ? _self.tenorDefault : tenorDefault // ignore: cast_nullable_to_non_nullable
as int,jasaPersenPerTahun: null == jasaPersenPerTahun ? _self.jasaPersenPerTahun : jasaPersenPerTahun // ignore: cast_nullable_to_non_nullable
as double,tujuan: null == tujuan ? _self.tujuan : tujuan // ignore: cast_nullable_to_non_nullable
as List<TujuanPinjaman>,kontak: null == kontak ? _self.kontak : kontak // ignore: cast_nullable_to_non_nullable
as KontakBankMini,biayaAdmin: null == biayaAdmin ? _self.biayaAdmin : biayaAdmin // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of LoanSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KontakBankMiniCopyWith<$Res> get kontak {
  
  return $KontakBankMiniCopyWith<$Res>(_self.kontak, (value) {
    return _then(_self.copyWith(kontak: value));
  });
}
}


/// Adds pattern-matching-related methods to [LoanSettings].
extension LoanSettingsPatterns on LoanSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoanSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoanSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoanSettings value)  $default,){
final _that = this;
switch (_that) {
case _LoanSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoanSettings value)?  $default,){
final _that = this;
switch (_that) {
case _LoanSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int plafonMin,  int plafonMax,  int plafonStep,  int plafonDefault,  List<int> tenorBulan,  int tenorDefault,  double jasaPersenPerTahun,  List<TujuanPinjaman> tujuan,  KontakBankMini kontak,  int biayaAdmin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoanSettings() when $default != null:
return $default(_that.plafonMin,_that.plafonMax,_that.plafonStep,_that.plafonDefault,_that.tenorBulan,_that.tenorDefault,_that.jasaPersenPerTahun,_that.tujuan,_that.kontak,_that.biayaAdmin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int plafonMin,  int plafonMax,  int plafonStep,  int plafonDefault,  List<int> tenorBulan,  int tenorDefault,  double jasaPersenPerTahun,  List<TujuanPinjaman> tujuan,  KontakBankMini kontak,  int biayaAdmin)  $default,) {final _that = this;
switch (_that) {
case _LoanSettings():
return $default(_that.plafonMin,_that.plafonMax,_that.plafonStep,_that.plafonDefault,_that.tenorBulan,_that.tenorDefault,_that.jasaPersenPerTahun,_that.tujuan,_that.kontak,_that.biayaAdmin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int plafonMin,  int plafonMax,  int plafonStep,  int plafonDefault,  List<int> tenorBulan,  int tenorDefault,  double jasaPersenPerTahun,  List<TujuanPinjaman> tujuan,  KontakBankMini kontak,  int biayaAdmin)?  $default,) {final _that = this;
switch (_that) {
case _LoanSettings() when $default != null:
return $default(_that.plafonMin,_that.plafonMax,_that.plafonStep,_that.plafonDefault,_that.tenorBulan,_that.tenorDefault,_that.jasaPersenPerTahun,_that.tujuan,_that.kontak,_that.biayaAdmin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoanSettings implements LoanSettings {
  const _LoanSettings({required this.plafonMin, required this.plafonMax, required this.plafonStep, required this.plafonDefault, required  List<int> tenorBulan, required this.tenorDefault, required this.jasaPersenPerTahun, required  List<TujuanPinjaman> tujuan, required this.kontak, this.biayaAdmin = 0}): _tenorBulan = tenorBulan,_tujuan = tujuan;
  factory _LoanSettings.fromJson(Map<String, dynamic> json) => _$LoanSettingsFromJson(json);

@override final  int plafonMin;
@override final  int plafonMax;
@override final  int plafonStep;
@override final  int plafonDefault;
 final  List<int> _tenorBulan;
@override List<int> get tenorBulan {
  if (_tenorBulan is EqualUnmodifiableListView) return _tenorBulan;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tenorBulan);
}

@override final  int tenorDefault;
@override final  double jasaPersenPerTahun;
 final  List<TujuanPinjaman> _tujuan;
@override List<TujuanPinjaman> get tujuan {
  if (_tujuan is EqualUnmodifiableListView) return _tujuan;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tujuan);
}

@override final  KontakBankMini kontak;
@override@JsonKey() final  int biayaAdmin;

/// Create a copy of LoanSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoanSettingsCopyWith<_LoanSettings> get copyWith => __$LoanSettingsCopyWithImpl<_LoanSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoanSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoanSettings&&(identical(other.plafonMin, plafonMin) || other.plafonMin == plafonMin)&&(identical(other.plafonMax, plafonMax) || other.plafonMax == plafonMax)&&(identical(other.plafonStep, plafonStep) || other.plafonStep == plafonStep)&&(identical(other.plafonDefault, plafonDefault) || other.plafonDefault == plafonDefault)&&const DeepCollectionEquality().equals(other.tenorBulan, _tenorBulan)&&(identical(other.tenorDefault, tenorDefault) || other.tenorDefault == tenorDefault)&&(identical(other.jasaPersenPerTahun, jasaPersenPerTahun) || other.jasaPersenPerTahun == jasaPersenPerTahun)&&const DeepCollectionEquality().equals(other.tujuan, _tujuan)&&(identical(other.kontak, kontak) || other.kontak == kontak)&&(identical(other.biayaAdmin, biayaAdmin) || other.biayaAdmin == biayaAdmin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,plafonMin,plafonMax,plafonStep,plafonDefault,const DeepCollectionEquality().hash(_tenorBulan),tenorDefault,jasaPersenPerTahun,const DeepCollectionEquality().hash(_tujuan),kontak,biayaAdmin);
}

@override
String toString() {
    return 'LoanSettings(plafonMin: $plafonMin, plafonMax: $plafonMax, plafonStep: $plafonStep, plafonDefault: $plafonDefault, tenorBulan: $tenorBulan, tenorDefault: $tenorDefault, jasaPersenPerTahun: $jasaPersenPerTahun, tujuan: $tujuan, kontak: $kontak, biayaAdmin: $biayaAdmin)';
}


}

/// @nodoc
abstract mixin class _$LoanSettingsCopyWith<$Res> implements $LoanSettingsCopyWith<$Res> {
  factory _$LoanSettingsCopyWith(_LoanSettings value, $Res Function(_LoanSettings) _then) = __$LoanSettingsCopyWithImpl;
@override @useResult
$Res call({
 int plafonMin, int plafonMax, int plafonStep, int plafonDefault, List<int> tenorBulan, int tenorDefault, double jasaPersenPerTahun, List<TujuanPinjaman> tujuan, KontakBankMini kontak, int biayaAdmin
});


@override $KontakBankMiniCopyWith<$Res> get kontak;

}
/// @nodoc
class __$LoanSettingsCopyWithImpl<$Res>
    implements _$LoanSettingsCopyWith<$Res> {
  __$LoanSettingsCopyWithImpl(this._self, this._then);

  final _LoanSettings _self;
  final $Res Function(_LoanSettings) _then;

/// Create a copy of LoanSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plafonMin = null,Object? plafonMax = null,Object? plafonStep = null,Object? plafonDefault = null,Object? tenorBulan = null,Object? tenorDefault = null,Object? jasaPersenPerTahun = null,Object? tujuan = null,Object? kontak = null,Object? biayaAdmin = null,}) {
  return _then(_LoanSettings(
plafonMin: null == plafonMin ? _self.plafonMin : plafonMin // ignore: cast_nullable_to_non_nullable
as int,plafonMax: null == plafonMax ? _self.plafonMax : plafonMax // ignore: cast_nullable_to_non_nullable
as int,plafonStep: null == plafonStep ? _self.plafonStep : plafonStep // ignore: cast_nullable_to_non_nullable
as int,plafonDefault: null == plafonDefault ? _self.plafonDefault : plafonDefault // ignore: cast_nullable_to_non_nullable
as int,tenorBulan: null == tenorBulan ? _self._tenorBulan : tenorBulan // ignore: cast_nullable_to_non_nullable
as List<int>,tenorDefault: null == tenorDefault ? _self.tenorDefault : tenorDefault // ignore: cast_nullable_to_non_nullable
as int,jasaPersenPerTahun: null == jasaPersenPerTahun ? _self.jasaPersenPerTahun : jasaPersenPerTahun // ignore: cast_nullable_to_non_nullable
as double,tujuan: null == tujuan ? _self._tujuan : tujuan // ignore: cast_nullable_to_non_nullable
as List<TujuanPinjaman>,kontak: null == kontak ? _self.kontak : kontak // ignore: cast_nullable_to_non_nullable
as KontakBankMini,biayaAdmin: null == biayaAdmin ? _self.biayaAdmin : biayaAdmin // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of LoanSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KontakBankMiniCopyWith<$Res> get kontak {
  
  return $KontakBankMiniCopyWith<$Res>(_self.kontak, (value) {
    return _then(_self.copyWith(kontak: value));
  });
}
}

// dart format on
