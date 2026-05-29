import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/post.dart';
import '../providers/post_providers.dart';
import '../state/ui_state.dart';

final postListViewModelProvider =
    StateNotifierProvider<PostListViewModel, UiState<List<Post>>>(
  PostListViewModel.new,
);

class PostListViewModel extends StateNotifier<UiState<List<Post>>> {
  final Ref ref;

  PostListViewModel(this.ref) : super(UiState.loading()) {
    fetch();
  }

  Future<void> fetch() async {
    state = UiState.loading();

    final useCase = ref.read(getPostUseCaseProvider);
    final result = await useCase();

    state = result.when(
      success: (data) => UiState.success(data),
      failure: (message, _) => UiState.error(message),
    );
  }
}