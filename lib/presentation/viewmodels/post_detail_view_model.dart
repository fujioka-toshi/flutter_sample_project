import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/post.dart';
import '../providers/post_providers.dart';
import '../state/ui_state.dart';

final postDetailViewModelProvider =
    StateNotifierProvider.family<PostDetailViewModel, UiState<Post?>, int>(
  (ref, postId) => PostDetailViewModel(ref, postId),
);

class PostDetailViewModel extends StateNotifier<UiState<Post?>> {
  final Ref ref;
  final int postId;

  PostDetailViewModel(this.ref, this.postId)
      : super(UiState.loading()) {
    fetch();
  }

  Future<void> fetch() async {
    state = UiState.loading();

    final useCase = ref.read(getPostDetailUseCaseProvider);
    final result = await useCase(postId);

    state = result.when(
      success: (data) => UiState.success(data),
      failure: (message, _) => UiState.error(message),
    );
  }
}