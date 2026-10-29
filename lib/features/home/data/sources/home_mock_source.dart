import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/features/home/data/sources/home_source.dart';
import 'package:bank_provita/features/home/domain/entities/pengumuman.dart';

class HomeMockSource implements HomeSource {
  HomeMockSource(this.server);
  final MockServer server;

  @override
  Future<List<Pengumuman>> getPengumuman() => server.request(() async {
    final json = await server.loadMap('home/beranda.json');
    return (json['pengumuman'] as List).map((e) => Pengumuman.fromJson(e as Map<String, dynamic>)).toList();
  });
}
