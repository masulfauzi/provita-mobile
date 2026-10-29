import 'dart:async';

import 'package:bank_provita/core/session/session_controller.dart';
import 'package:clock/clock.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Batas tanpa aktivitas sebelum auto-logout (kebijakan sekolah: 5 menit).
final sessionTimeoutProvider = Provider<Duration>((ref) => const Duration(minutes: 5));

/// Auto-logout setelah [sessionTimeoutProvider] tanpa sentuhan, dan saat
/// aplikasi kembali dari background lebih lama dari batas tersebut.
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
  }

  @override
  void dispose() {
    _idleTimer?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  bool get _loggedIn => ref.read(sessionProvider) != null;
  Duration get _timeout => ref.read(sessionTimeoutProvider);

  void _restartTimer() {
    _idleTimer?.cancel();
    if (!_loggedIn) return;
    _idleTimer = Timer(_timeout, _expire);
  }

  void _expire() {
    _idleTimer?.cancel();
    if (_loggedIn) ref.read(sessionProvider.notifier).end(LogoutReason.timeout);
  }

  void _onHide() {
    _hiddenAt = clock.now();
    _idleTimer?.cancel();
  }

  void _onShow() {
    final hiddenAt = _hiddenAt;
    _hiddenAt = null;
    if (hiddenAt != null && clock.now().difference(hiddenAt) >= _timeout) {
      _expire();
    } else {
      _restartTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(sessionProvider, (prev, next) {
      if (next == null) {
        _idleTimer?.cancel();
      } else {
        _restartTimer();
      }
    });
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _restartTimer(),
      child: widget.child,
    );
  }
}
