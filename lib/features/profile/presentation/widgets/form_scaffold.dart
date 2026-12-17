import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Kerangka layar formulir akun: app bar, pesan gagal umum, dan isi.
class FormScaffold extends StatelessWidget {
  const FormScaffold({required this.title, required this.children, this.failure, super.key});

  final String title;
  final List<Widget> children;

  /// Ditampilkan sebagai banner bila bukan error per isian.
  final Failure? failure;

  @override
  Widget build(BuildContext context) {
    final f = failure;
    return SecureScreen(
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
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
                    detail: f.retryAfter == null ? null : 'Coba lagi dalam ${f.retryAfter!.inSeconds} detik.',
                    tone: BannerTone.error,
                  ),
                  AppSpacing.gapMd,
                ],
                ...children,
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
