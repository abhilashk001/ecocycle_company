/// Synchronous use case contract taking [Params] and returning [Output].
abstract interface class UseCase<Output, Params> {
  Output call(Params params);
}

/// Asynchronous use case contract taking [Params] and returning a [Future].
abstract interface class AsyncUseCase<Output, Params> {
  Future<Output> call(Params params);
}

/// Marker parameter class for use cases that do not accept input parameters.
final class NoParams {
  const NoParams();
}
