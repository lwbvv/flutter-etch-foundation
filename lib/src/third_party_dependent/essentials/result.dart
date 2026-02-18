sealed class Result<S, E> {
  const Result();

  factory Result.ok(S value) => Ok(value);
  factory Result.failure(E error) => Failure(error);
}

final class Ok<S, E> extends Result<S, E> {
  const Ok(this.value);
  final S value;
}

final class Failure<S, E> extends Result<S, E> {
  const Failure(this.error);
  final E error;
}

extension ResultX<S, E> on Result<S, E> {
  T when<T>(T Function(S value) ok, T Function(E error) failure) {
    return switch (this) {
      Ok(value: S value) => ok(value),
      Failure(error: E error) => failure(error),
    };
  }
}