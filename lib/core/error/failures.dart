/// Base failure type returned across domain and data boundaries.
sealed class Failure {
  const Failure(this.message);

  /// Human-readable description of the failure.
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// Failure caused by invalid input or command arguments.
final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// Failure caused by an unexpected runtime error.
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message);
}
