import 'package:bank_provita/core/dto/nasabah_dto.dart';
import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/mock/mock_nasabah_store.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/features/profile/data/sources/profile_source.dart';

class ProfileMockSource implements ProfileSource {
  ProfileMockSource(this.server, {required this.session}) : store = MockNasabahStore(server);
  final MockServer server;
  final MockNasabahStore store;
  final Session? Function() session;

  String? get _id => session()?.nasabah.id;

  @override
  Future<ProfilNasabah> getProfil() => server.request(() async => profilFromJson(await store.profil(_id)));

  @override
  Future<ProfilNasabah> simpanProfil(DataPribadi data) =>
      server.request(() async => profilFromJson(await store.simpanProfil(_id, data.toJson())));

  @override
  Future<void> gantiPassword({required String lama, required String baru, required String ulangi}) =>
      server.request(
        () => store.gantiPassword(_id, {
          'password_lama': lama,
          'password': baru,
          'password_confirmation': ulangi,
        }, tokenIni: session()?.token),
      );

  @override
  Future<String> gantiNoHp({required String password, required String noHp, required String ulangi}) =>
      server.request(
        () => store.gantiNoHp(_id, {'password': password, 'no_hp': noHp, 'no_hp_confirmation': ulangi}),
      );

  @override
  Future<String?> hapusAkun({required String password}) =>
      server.request(() => store.hapusAkun(_id, password));
}
