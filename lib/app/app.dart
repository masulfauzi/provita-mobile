import 'package:bank_provita/app/dev/dev_panel.dart';
import 'package:bank_provita/app/router.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/security/session_guard.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BankProvitaApp extends ConsumerWidget {
  const BankProvitaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(envProvider);
    return MaterialApp.router(
      title: env.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.light,
      locale: const Locale('id', 'ID'),
      supportedLocales: const [Locale('id', 'ID'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) =>
          SessionGuard(child: env.enableDevPanel ? DevPanelOverlay(child: child!) : child!),
    );
  }
}
