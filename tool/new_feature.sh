#!/usr/bin/env bash
# Membuat kerangka fitur baru mengikuti arsitektur modular (lihat docs/architecture.md).
# Pemakaian: tool/new_feature.sh tabungan_berjangka
set -euo pipefail

name="${1:-}"
if [[ ! "$name" =~ ^[a-z][a-z0-9_]*$ ]]; then
  echo "Pemakaian: tool/new_feature.sh <nama_fitur_snake_case>" >&2
  exit 1
fi

root="lib/features/$name"
if [[ -e "$root" ]]; then
  echo "Fitur '$name' sudah ada." >&2
  exit 1
fi

# snake_case -> PascalCase / camelCase
pascal="$(echo "$name" | perl -pe 's/(^|_)([a-z0-9])/\U$2/g')"
camel="$(echo "$pascal" | perl -pe 's/^([A-Z])/\l$1/')"

mkdir -p "$root"/{data/sources,data/models,domain/entities,presentation/{pages,widgets,providers}} "assets/mock/$name"

cat > "$root/domain/${name}_repository.dart" <<DART
import 'package:bank_provita/core/result/result.dart';

/// Kontrak data fitur $name.
abstract interface class ${pascal}Repository {
  Future<Result<List<Map<String, dynamic>>>> getItems();
}
DART

cat > "$root/data/sources/${name}_source.dart" <<DART
abstract interface class ${pascal}Source {
  Future<List<Map<String, dynamic>>> getItems();
}
DART

cat > "$root/data/sources/${name}_mock_source.dart" <<DART
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/features/$name/data/sources/${name}_source.dart';

/// Membaca assets/mock/$name/data.json.
class ${pascal}MockSource implements ${pascal}Source {
  ${pascal}MockSource(this.server);
  final MockServer server;

  @override
  Future<List<Map<String, dynamic>>> getItems() => server.request(() => server.loadList('$name/data.json'));
}
DART

cat > "$root/data/sources/${name}_remote_source.dart" <<DART
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/$name/data/sources/${name}_source.dart';
import 'package:dio/dio.dart';

class ${pascal}RemoteSource implements ${pascal}Source {
  ${pascal}RemoteSource(this.dio);
  final Dio dio;

  @override
  Future<List<Map<String, dynamic>>> getItems() async =>
      unwrapData<List<dynamic>>(await dio.get<dynamic>('/$name')).cast<Map<String, dynamic>>();
}
DART

cat > "$root/data/${name}_repository_impl.dart" <<DART
import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/$name/data/sources/${name}_source.dart';
import 'package:bank_provita/features/$name/domain/${name}_repository.dart';

class ${pascal}RepositoryImpl implements ${pascal}Repository {
  ${pascal}RepositoryImpl(this.source);
  final ${pascal}Source source;

  @override
  Future<Result<List<Map<String, dynamic>>>> getItems() => guardCall(source.getItems);
}
DART

cat > "$root/presentation/providers/${name}_providers.dart" <<DART
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/$name/data/${name}_repository_impl.dart';
import 'package:bank_provita/features/$name/data/sources/${name}_mock_source.dart';
import 'package:bank_provita/features/$name/data/sources/${name}_remote_source.dart';
import 'package:bank_provita/features/$name/domain/${name}_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part '${name}_providers.g.dart';

@riverpod
${pascal}Repository ${camel}Repository(Ref ref) => ${pascal}RepositoryImpl(
  ref.watch(envProvider).useMock
      ? ${pascal}MockSource(ref.watch(mockServerProvider))
      : ${pascal}RemoteSource(ref.watch(dioProvider)),
);

@riverpod
Future<List<Map<String, dynamic>>> ${camel}Items(Ref ref) async =>
    (await ref.watch(${camel}RepositoryProvider).getItems()).getOrThrow();
DART

cat > "$root/presentation/pages/${name}_page.dart" <<DART
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/$name/presentation/providers/${name}_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ${pascal}Page extends ConsumerWidget {
  const ${pascal}Page({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(${camel}ItemsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('$pascal')),
      body: switch (items) {
        AsyncData(:final value) when value.isEmpty => const EmptyState(title: 'Kosong', message: 'Belum ada data.'),
        AsyncData(:final value) => ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [for (final item in value) ListTile(title: Text('\$item'))],
        ),
        AsyncError(:final error) => ErrorState(error: error, onRetry: () => ref.invalidate(${camel}ItemsProvider)),
        _ => const ShimmerList(),
      },
    );
  }
}
DART

cat > "$root/${name}_routes.dart" <<DART
import 'package:bank_provita/features/$name/presentation/pages/${name}_page.dart';
import 'package:go_router/go_router.dart';

/// Daftarkan path di core/router/app_routes.dart lalu gabungkan list ini di app/router.dart.
final ${camel}Routes = <RouteBase>[
  GoRoute(path: '/${name//_/-}', builder: (context, state) => const ${pascal}Page()),
];
DART

echo '[]' > "assets/mock/$name/data.json"

cat <<INFO
Fitur '$name' dibuat di $root.
Langkah berikutnya:
  1. Tambahkan '  - assets/mock/$name/' ke bagian assets di pubspec.yaml.
  2. Tambahkan ...${camel}Routes ke app/router.dart (dan path ke core/router/app_routes.dart).
  3. dart run build_runner build -d
  4. dart run tool/check_feature_imports.dart
INFO
