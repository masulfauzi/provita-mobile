import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/retry_lock.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Kerangka layar formulir akun: app bar, pesan gagal umum, dan isi.
class FormScaffold extends StatefulWidget {
  const FormScaffold({required this.title, required this.children, this.failure, super.key});

  final String title;
  final List<Widget> children;

  /// Ditampilkan sebagai banner bila bukan error per isian.
  final Failure? failure;

  @override
  State<FormScaffold> createState() => _FormScaffoldState();
}

class _FormScaffoldState extends State<FormScaffold> with CountdownTicker {
  /// Hitung mundur dari server (429), bisa sampai satu jam.
  RetryLock? _lock;

  @override
  void didUpdateWidget(FormScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    final f = widget.failure;
    if (identical(f, oldWidget.failure)) return;
    _lock = f?.retryAfter == null ? null : RetryLock(f!.retryAfter!);
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.failure;
    final menunggu = (_lock?.sisaDetik ?? 0) > 0;
    syncTicker(aktif: menunggu);
    return SecureScreen(
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          leading: BackButton(onPressed: () => kembaliKeProfil(context)),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (f != null && f.fieldErrors.isEmpty) ...[
                  MessageBanner(
                    key: const ValueKey('form-error'),
                    message: f.message,
                    detail: switch (_lock) {
                      null => null,
                      final lock when menunggu => 'Coba lagi dalam ${lock.sisaTeks}.',
                      _ => 'Silakan coba lagi sekarang.',
                    },
                    tone: BannerTone.error,
                  ),
                  AppSpacing.gapMd,
                ],
                ...widget.children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Layar yang dibuka lewat deep link tidak punya halaman sebelumnya.
void kembaliKeProfil(BuildContext context) =>
    context.canPop() ? context.pop() : context.go(AppRoutes.profile);

/// Kembali sambil menampilkan pesan berhasil.
void selesai(BuildContext context, String pesan) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  kembaliKeProfil(context);
}
