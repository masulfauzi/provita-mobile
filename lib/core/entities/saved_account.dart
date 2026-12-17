/// Akun terakhir yang login di perangkat ini: mengisi No. HP di layar login dan
/// sapaan di layar kunci. Disimpan di Keychain / Keystore, tanpa password.
class SavedAccount {
  const new({required this.id, required this.noHp, required this.nama});

  /// `null` bila data berasal dari versi lama atau rusak.
  static SavedAccount? tryParse(Object? json) => switch (json) {
    {'id': final String id, 'no_hp': final String noHp, 'nama': final String nama} => SavedAccount(
      id: id,
      noHp: noHp,
      nama: nama,
    ),
    _ => null,
  };

  final String id;
  final String noHp;
  final String nama;

  Map<String, dynamic> toJson() => {'id': id, 'no_hp': noHp, 'nama': nama};
}
