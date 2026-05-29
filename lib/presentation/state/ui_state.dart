class UiState<T> {
  final bool isLoading;
  final T? data;
  final String? error;

  const UiState({
    this.isLoading = false,
    this.data,
    this.error,
  });

  factory UiState.loading() => const UiState(isLoading: true);

  factory UiState.success(T data) => UiState(data: data);

  factory UiState.error(String message) => UiState(error: message);

  @override
  String toString() {
    return 'UiState<$T>(isLoading: $isLoading, data: $data, error: $error)';
  }
}