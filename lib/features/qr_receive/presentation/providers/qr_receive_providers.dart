import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'qr_receive_providers.g.dart';

class ReceiveSettings {
  const ReceiveSettings({this.rekeningId, this.nominal, this.catatan = ''});
  final String? rekeningId;
  final int? nominal;
  final String catatan;
}

/// Pilihan rekening penerima & nominal tetap.
@riverpod
class ReceiveSettingsController extends _$ReceiveSettingsController {
  @override
  ReceiveSettings build() => const ReceiveSettings();

  void selectRekening(String id) =>
      state = ReceiveSettings(rekeningId: id, nominal: state.nominal, catatan: state.catatan);

  void setFixed(int nominal, String catatan) =>
      state = ReceiveSettings(rekeningId: state.rekeningId, nominal: nominal, catatan: catatan);

  void setFlexible() => state = ReceiveSettings(rekeningId: state.rekeningId);
}
