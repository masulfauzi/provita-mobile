// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedAccount {

 String get nomorInduk; String get nama; Peran get peran; String? get kelas; String? get nomorRekening;
/// Create a copy of SavedAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedAccountCopyWith<SavedAccount> get copyWith => _$SavedAccountCopyWithImpl<SavedAccount>(this as SavedAccount, _$identity);

  /// Serializes this SavedAccount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SavedAccount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedAccount&&(identical(other.nomorInduk, _this.nomorInduk) || other.nomorInduk == _this.nomorInduk)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.peran, _this.peran) || other.peran == _this.peran)&&(identical(other.kelas, _this.kelas) || other.kelas == _this.kelas)&&(identical(other.nomorRekening, _this.nomorRekening) || other.nomorRekening == _this.nomorRekening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SavedAccount;
  return Object.hash(runtimeType,_this.nomorInduk,_this.nama,_this.peran,_this.kelas,_this.nomorRekening);
}

@override
String toString() {
  final _this = this as SavedAccount;
  return 'SavedAccount(nomorInduk: ${_this.nomorInduk}, nama: ${_this.nama}, peran: ${_this.peran}, kelas: ${_this.kelas}, nomorRekening: ${_this.nomorRekening})';
}


}

/// @nodoc
abstract mixin class $SavedAccountCopyWith<$Res>  {
  factory $SavedAccountCopyWith(SavedAccount value, $Res Function(SavedAccount) _then) = _$SavedAccountCopyWithImpl;
@useResult
$Res call({
 String nomorInduk, String nama, Peran peran, String? kelas, String? nomorRekening
});




}
/// @nodoc
class _$SavedAccountCopyWithImpl<$Res>
    implements $SavedAccountCopyWith<$Res> {
  _$SavedAccountCopyWithImpl(this._self, this._then);

  final SavedAccount _self;
  final $Res Function(SavedAccount) _then;

/// Create a copy of SavedAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nomorInduk = null,Object? nama = null,Object? peran = null,Object? kelas = freezed,Object? nomorRekening = freezed,}) {
  return _then(SavedAccount(
nomorInduk: null == nomorInduk ? _self.nomorInduk : nomorInduk // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,peran: null == peran ? _self.peran : peran // ignore: cast_nullable_to_non_nullable
as Peran,kelas: freezed == kelas ? _self.kelas : kelas // ignore: cast_nullable_to_non_nullable
as String?,nomorRekening: freezed == nomorRekening ? _self.nomorRekening : nomorRekening // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedAccount].
extension SavedAccountPatterns on SavedAccount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedAccount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedAccount value)  $default,){
final _that = this;
switch (_that) {
case _SavedAccount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedAccount value)?  $default,){
final _that = this;
switch (_that) {
case _SavedAccount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nomorInduk,  String nama,  Peran peran,  String? kelas,  String? nomorRekening)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedAccount() when $default != null:
return $default(_that.nomorInduk,_that.nama,_that.peran,_that.kelas,_that.nomorRekening);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nomorInduk,  String nama,  Peran peran,  String? kelas,  String? nomorRekening)  $default,) {final _that = this;
switch (_that) {
case _SavedAccount():
return $default(_that.nomorInduk,_that.nama,_that.peran,_that.kelas,_that.nomorRekening);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nomorInduk,  String nama,  Peran peran,  String? kelas,  String? nomorRekening)?  $default,) {final _that = this;
switch (_that) {
case _SavedAccount() when $default != null:
return $default(_that.nomorInduk,_that.nama,_that.peran,_that.kelas,_that.nomorRekening);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SavedAccount implements SavedAccount {
  const _SavedAccount({required this.nomorInduk, required this.nama, required this.peran, this.kelas, this.nomorRekening});
  factory _SavedAccount.fromJson(Map<String, dynamic> json) => _$SavedAccountFromJson(json);

@override final  String nomorInduk;
@override final  String nama;
@override final  Peran peran;
@override final  String? kelas;
@override final  String? nomorRekening;

/// Create a copy of SavedAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedAccountCopyWith<_SavedAccount> get copyWith => __$SavedAccountCopyWithImpl<_SavedAccount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SavedAccountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedAccount&&(identical(other.nomorInduk, nomorInduk) || other.nomorInduk == nomorInduk)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.peran, peran) || other.peran == peran)&&(identical(other.kelas, kelas) || other.kelas == kelas)&&(identical(other.nomorRekening, nomorRekening) || other.nomorRekening == nomorRekening));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nomorInduk,nama,peran,kelas,nomorRekening);
}

@override
String toString() {
    return 'SavedAccount(nomorInduk: $nomorInduk, nama: $nama, peran: $peran, kelas: $kelas, nomorRekening: $nomorRekening)';
}


}

/// @nodoc
abstract mixin class _$SavedAccountCopyWith<$Res> implements $SavedAccountCopyWith<$Res> {
  factory _$SavedAccountCopyWith(_SavedAccount value, $Res Function(_SavedAccount) _then) = __$SavedAccountCopyWithImpl;
@override @useResult
$Res call({
 String nomorInduk, String nama, Peran peran, String? kelas, String? nomorRekening
});




}
/// @nodoc
class __$SavedAccountCopyWithImpl<$Res>
    implements _$SavedAccountCopyWith<$Res> {
  __$SavedAccountCopyWithImpl(this._self, this._then);

  final _SavedAccount _self;
  final $Res Function(_SavedAccount) _then;

/// Create a copy of SavedAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nomorInduk = null,Object? nama = null,Object? peran = null,Object? kelas = freezed,Object? nomorRekening = freezed,}) {
  return _then(_SavedAccount(
nomorInduk: null == nomorInduk ? _self.nomorInduk : nomorInduk // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,peran: null == peran ? _self.peran : peran // ignore: cast_nullable_to_non_nullable
as Peran,kelas: freezed == kelas ? _self.kelas : kelas // ignore: cast_nullable_to_non_nullable
as String?,nomorRekening: freezed == nomorRekening ? _self.nomorRekening : nomorRekening // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
