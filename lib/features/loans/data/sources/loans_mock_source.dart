import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/features/loans/data/sources/loans_source.dart';
import 'package:bank_provita/features/loans/domain/entities/loan_settings.dart';

class LoansMockSource implements LoansSource {
  LoansMockSource(this.server);
  final MockServer server;

  @override
  Future<LoanSettings> getSettings() =>
      server.request(() async => LoanSettings.fromJson(await server.loadMap('loans/settings.json')));
}
