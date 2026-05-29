sealed class Result<T> {
  const Result();

  R when<R>({
    required R Function(T data) success,
    required R Function(String message, Object? error) failure,
  });
}

class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(String message, Object? error) failure,
  }) {
    return success(data);
  }
}

class Failure<T> extends Result<T> {
  final String message;
  final Object? error;

  const Failure({
    required this.message,
    this.error,
  });

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(String message, Object? error) failure,
  }) {
    return failure(message, error);
  }
}