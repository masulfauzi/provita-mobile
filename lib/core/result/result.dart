import 'package:bank_provita/core/result/failure.dart';

export 'failure.dart';

/// Hasil operasi repository: [Success] berisi data, [Err] berisi [Failure].
sealed class Result<T> {
  const new();

  bool get isSuccess => this is Success<T>;

  T? get valueOrNull => switch (this) {
    Success(:final value) => value,
    Err() => null,
  };

  /// Mengembalikan nilai atau melempar [Failure] (dipakai provider agar
  /// error masuk ke `AsyncValue.error`).
  T getOrThrow() => switch (this) {
    Success(:final value) => value,
    Err(:final failure) => throw failure,
  };

  R when<R>({required R Function(T value) success, required R Function(Failure failure) failure}) =>
      switch (this) {
        Success(:final value) => success(value),
        Err(failure: final f) => failure(f),
      };
}

final class Success<T> extends Result<T> {
  const new(this.value);
  final T value;
}

final class Err<T> extends Result<T> {
  const new(this.failure);
  final Failure failure;
}
