import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RiverpodLogger extends ProviderObserver {
  const RiverpodLogger();

  static const int _maxTextLength = 120;

  String _providerLabel(ProviderBase<Object?> provider) {
    return provider.name ?? provider.runtimeType.toString();
  }

  String _compact(Object? value) {
    if (value is AsyncValue<Object?>) {
      return value.when(
        data: (data) => 'AsyncData(${_compact(data)})',
        loading: () => 'AsyncLoading',
        error: (error, _) => 'AsyncError($error)',
      );
    }

    if (value is Iterable) {
      return '${value.runtimeType}(length=${value.length})';
    }

    if (value is Map) {
      return '${value.runtimeType}(length=${value.length})';
    }

    if (value == null) return 'null';

    final text = value.toString();
    if (text.length <= _maxTextLength) return text;
    return '${text.substring(0, _maxTextLength)}...';
  }

  @override
  void didAddProvider(
    ProviderBase<Object?> provider,
    Object? value,
    ProviderContainer container,
  ) {
    if (!kDebugMode) return;
    debugPrint('[Riverpod][ADD] ${_providerLabel(provider)} value=${_compact(value)}');
  }

  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    if (!kDebugMode) return;
    debugPrint(
      '[Riverpod][UPDATE] ${_providerLabel(provider)} '
      'from=${_compact(previousValue)} to=${_compact(newValue)}',
    );
  }

  @override
  void didDisposeProvider(
    ProviderBase<Object?> provider,
    ProviderContainer container,
  ) {
    if (!kDebugMode) return;
    debugPrint('[Riverpod][DISPOSE] ${_providerLabel(provider)}');
  }

  @override
  void providerDidFail(
    ProviderBase<Object?> provider,
    Object error,
    StackTrace stackTrace,
    ProviderContainer container,
  ) {
    if (!kDebugMode) return;
    debugPrint(
      '[Riverpod][ERROR] ${_providerLabel(provider)} error=$error',
    );
  }
}
