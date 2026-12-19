import 'package:ecocycle_company/core/error/failures.dart';

/// Explicit success-or-failure return wrapper for clean error propagation.
sealed class Result<T> {
  const Result();

  /// Returns whether this result holds a [Success] value.
  bool get isSuccess => this is Success<T>;

  /// Returns whether this result holds an [Err] failure.
  bool get isFailure => this is Err<T>;

  /// Maps either branch of the result to a single value of type [R].
  R fold<R>({
    required R Function(T value) onSuccess,
    required R Function(Failure failure) onFailure,
  }) {
    return switch (this) {
      Success<T>(:final value) => onSuccess(value),
      Err<T>(:final failure) => onFailure(failure),
    };
  }
}

/// Successful outcome wrapping [value].
final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

/// Failed outcome wrapping [failure].
final class Err<T> extends Result<T> {
  const Err(this.failure);

  final Failure failure;
}
