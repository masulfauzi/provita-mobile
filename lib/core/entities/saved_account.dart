import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'saved_account.freezed.dart';
part 'saved_account.g.dart';

/// Akun yang pernah login di perangkat ini (ditampilkan di layar login).
@freezed
abstract class SavedAccount with _$SavedAccount {
  const factory({
    required String nomorInduk,
    required String nama,
    required Peran peran,
    String? kelas,
    String? nomorRekening,
  }) = _SavedAccount;

  factory fromJson(Map<String, dynamic> json) => _$SavedAccountFromJson(json);
}
