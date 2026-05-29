import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_api_sample/presentation/state/ui_state.dart';

Future<void> waitUntilViewModelSettled<T>(
  ProviderContainer container,
  ProviderListenable<UiState<T>> provider,
) async {
  for (var i = 0; i < 100; i++) {
    if (!container.read(provider).isLoading) {
      return;
    }
    await Future<void>.delayed(Duration.zero);
  }

  throw StateError('ViewModel did not settle: $provider');
}
