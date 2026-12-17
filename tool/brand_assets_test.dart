// Membuat ulang aset merek di `assets/branding/` dari token design.md.
//
// Jalankan:  flutter test tool/brand_assets_test.dart
// Lalu:      dart run flutter_launcher_icons -f flutter_launcher_icons-<flavor>.yaml
//            dart run flutter_native_splash:create
//
// Bukan bagian dari suite `flutter test` (berada di luar folder test/).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _size = 1024.0;

void main() {
  setUpAll(() async {
    final loader = FontLoader(AppTypography.fontFamily)
      ..addFont(rootBundle.load('assets/fonts/PlusJakartaSans-Bold.ttf'));
    await loader.load();
  });

  Future<void> render(WidgetTester tester, String file, Widget child) async {
    tester.view
      ..physicalSize = const Size.square(_size)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: RepaintBoundary(
            key: key,
            child: SizedBox.square(dimension: _size, child: child),
          ),
        ),
      ),
    );
    await tester.runAsync(() async {
      final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      await File('assets/branding/$file').writeAsBytes(bytes!.buffer.asUint8List());
    });
  }

  testWidgets('icon.png', (t) => render(t, 'icon.png', const _Icon()));
  testWidgets('icon_dev.png', (t) => render(t, 'icon_dev.png', const _Icon(label: 'DEV')));
  testWidgets(
    'icon_staging.png',
    (t) => render(t, 'icon_staging.png', const _Icon(label: 'STAGING', labelColor: AppColors.unguInk)),
  );
  // Foreground adaptive icon & gambar splash: transparan, di atas latar #0369A1.
  testWidgets('logo.png', (t) => render(t, 'logo.png', const _Mark()));
}

/// Huruf P putih + titik biru langit, berpusat di kanvas 1024.
class _Mark extends StatelessWidget {
  const _Mark();

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        Center(
          child: Text(
            'P',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontWeight: FontWeight.w700,
              fontSize: 480,
              height: 1,
              color: AppColors.white,
            ),
          ),
        ),
        Positioned(
          left: 616,
          top: 616,
          child: SizedBox.square(
            dimension: 96,
            child: DecoratedBox(
              decoration: BoxDecoration(color: AppColors.aksen, shape: BoxShape.circle),
            ),
          ),
        ),
      ],
    );
  }
}

class _Icon extends StatelessWidget {
  const _Icon({this.label, this.labelColor = AppColors.warningInk});

  final String? label;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppColors.brandGradient),
      child: Stack(
        children: [
          const Positioned.fill(child: _Mark()),
          if (label != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 204,
              child: ColoredBox(
                color: labelColor,
                child: Center(
                  child: Text(
                    label!,
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: 120,
                      height: 1,
                      letterSpacing: 4,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
