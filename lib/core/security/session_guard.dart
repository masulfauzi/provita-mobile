import 'dart:async';

import 'package:bank_provita/core/security/lock_screen.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:clock/clock.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Batas tanpa aktivitas sebelum terkunci / keluar (kebijakan sekolah: 5 menit).
final sessionTimeoutProvider = Provider<Duration>((ref) => const Duration(minutes: 5));

/// Mengunci (biometrik aktif) atau mengeluarkan nasabah setelah
/// [sessionTimeoutProvider] tanpa sentuhan, dan saat aplikasi kembali dari
/// background lebih lama dari batas tersebut.
///
/// Dipasang di atas Navigator: selama terkunci [LockScreen] menutup semua isi,
/// termasuk dialog, bottom sheet, dan tujuan deep link.
class SessionGuard extends ConsumerStatefulWidget {
  const new({required this.child, super.key});
  final Widget child;

  @override
  ConsumerState<SessionGuard> createState() => _SessionGuardState();
}

class _SessionGuardState extends ConsumerState<SessionGuard> {
  Timer? _idleTimer;
  DateTime? _hiddenAt;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _onHide, onShow: _onShow);
    _restartTimer();
  }

  @override
  void dispose() {
    _idleTimer?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  Duration get _timeout => ref.read(sessionTimeoutProvider);

  void _restartTimer() {
    _idleTimer?.cancel();
    if (ref.read(sessionProvider) == null) return;
    _idleTimer = Timer(_timeout, _expire);
  }

  void _expire({bool kembali = false}) {
    _idleTimer?.cancel();
    unawaited(ref.read(sessionProvider.notifier).idle(mintaOtomatis: kembali));
  }

  void _onHide() {
    _hiddenAt = clock.now();
    _idleTimer?.cancel();
  }

  void _onShow() {
    final hiddenAt = _hiddenAt;
    _hiddenAt = null;
    if (hiddenAt != null && clock.now().difference(hiddenAt) >= _timeout) {
      _expire(kembali: true);
    } else {
      _restartTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(sessionProvider, (_, next) => next == null ? _idleTimer?.cancel() : _restartTimer());
    final lock = ref.watch(appLockProvider);
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _restartTimer(),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ExcludeFocus(
            excluding: lock != null,
            child: ExcludeSemantics(excluding: lock != null, child: widget.child),
          ),
          if (lock != null) LockScreen(lock: lock),
        ],
      ),
    );
  }
}
