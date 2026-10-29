import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final mockServerProvider = Provider<MockServer>((ref) {
  final saved = ref.read(preferencesProvider).mockScenario;
  return MockServer(scenario: MockScenario.fromName(saved));
});

/// Skenario mock aktif; diubah dari dev panel.
final mockScenarioProvider = NotifierProvider<MockScenarioNotifier, MockScenario>(MockScenarioNotifier.new);

class MockScenarioNotifier extends Notifier<MockScenario> {
  @override
  MockScenario build() => ref.read(mockServerProvider).scenario;

  Future<void> set(MockScenario scenario) async {
    ref.read(mockServerProvider).scenario = scenario;
    state = scenario;
    await ref.read(preferencesProvider).setMockScenario(scenario.name);
  }
}

/// Dinaikkan setiap kali data mock di-reset / skenario diganti, agar provider
/// data yang bergantung padanya dimuat ulang.
final dataRevisionProvider = NotifierProvider<DataRevision, int>(DataRevision.new);

class DataRevision extends Notifier<int> {
  @override
  int build() => 0;
  void bump() => state++;
}
