// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pengumuman.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Pengumuman {

 String get id; String get judul; String get isi;/// Bagian [isi] yang dicetak tebal.
 String? get tebal;
/// Create a copy of Pengumuman
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PengumumanCopyWith<Pengumuman> get copyWith => _$PengumumanCopyWithImpl<Pengumuman>(this as Pengumuman, _$identity);

  /// Serializes this Pengumuman to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Pengumuman;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pengumuman&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.judul, _this.judul) || other.judul == _this.judul)&&(identical(other.isi, _this.isi) || other.isi == _this.isi)&&(identical(other.tebal, _this.tebal) || other.tebal == _this.tebal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Pengumuman;
  return Object.hash(runtimeType,_this.id,_this.judul,_this.isi,_this.tebal);
}

@override
String toString() {
  final _this = this as Pengumuman;
  return 'Pengumuman(id: ${_this.id}, judul: ${_this.judul}, isi: ${_this.isi}, tebal: ${_this.tebal})';
}


}

/// @nodoc
abstract mixin class $PengumumanCopyWith<$Res>  {
  factory $PengumumanCopyWith(Pengumuman value, $Res Function(Pengumuman) _then) = _$PengumumanCopyWithImpl;
@useResult
$Res call({
 String id, String judul, String isi, String? tebal
});




}
/// @nodoc
class _$PengumumanCopyWithImpl<$Res>
    implements $PengumumanCopyWith<$Res> {
  _$PengumumanCopyWithImpl(this._self, this._then);

  final Pengumuman _self;
  final $Res Function(Pengumuman) _then;

/// Create a copy of Pengumuman
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? judul = null,Object? isi = null,Object? tebal = freezed,}) {
  return _then(Pengumuman(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,isi: null == isi ? _self.isi : isi // ignore: cast_nullable_to_non_nullable
as String,tebal: freezed == tebal ? _self.tebal : tebal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Pengumuman].
extension PengumumanPatterns on Pengumuman {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pengumuman value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pengumuman() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pengumuman value)  $default,){
final _that = this;
switch (_that) {
case _Pengumuman():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pengumuman value)?  $default,){
final _that = this;
switch (_that) {
case _Pengumuman() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String judul,  String isi,  String? tebal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pengumuman() when $default != null:
return $default(_that.id,_that.judul,_that.isi,_that.tebal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String judul,  String isi,  String? tebal)  $default,) {final _that = this;
switch (_that) {
case _Pengumuman():
return $default(_that.id,_that.judul,_that.isi,_that.tebal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String judul,  String isi,  String? tebal)?  $default,) {final _that = this;
switch (_that) {
case _Pengumuman() when $default != null:
return $default(_that.id,_that.judul,_that.isi,_that.tebal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pengumuman implements Pengumuman {
  const _Pengumuman({required this.id, required this.judul, required this.isi, this.tebal});
  factory _Pengumuman.fromJson(Map<String, dynamic> json) => _$PengumumanFromJson(json);

@override final  String id;
@override final  String judul;
@override final  String isi;
/// Bagian [isi] yang dicetak tebal.
@override final  String? tebal;

/// Create a copy of Pengumuman
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PengumumanCopyWith<_Pengumuman> get copyWith => __$PengumumanCopyWithImpl<_Pengumuman>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PengumumanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pengumuman&&(identical(other.id, id) || other.id == id)&&(identical(other.judul, judul) || other.judul == judul)&&(identical(other.isi, isi) || other.isi == isi)&&(identical(other.tebal, tebal) || other.tebal == tebal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,judul,isi,tebal);
}

@override
String toString() {
    return 'Pengumuman(id: $id, judul: $judul, isi: $isi, tebal: $tebal)';
}


}

/// @nodoc
abstract mixin class _$PengumumanCopyWith<$Res> implements $PengumumanCopyWith<$Res> {
  factory _$PengumumanCopyWith(_Pengumuman value, $Res Function(_Pengumuman) _then) = __$PengumumanCopyWithImpl;
@override @useResult
$Res call({
 String id, String judul, String isi, String? tebal
});




}
/// @nodoc
class __$PengumumanCopyWithImpl<$Res>
    implements _$PengumumanCopyWith<$Res> {
  __$PengumumanCopyWithImpl(this._self, this._then);

  final _Pengumuman _self;
  final $Res Function(_Pengumuman) _then;

/// Create a copy of Pengumuman
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? judul = null,Object? isi = null,Object? tebal = freezed,}) {
  return _then(_Pengumuman(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,isi: null == isi ? _self.isi : isi // ignore: cast_nullable_to_non_nullable
as String,tebal: freezed == tebal ? _self.tebal : tebal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
