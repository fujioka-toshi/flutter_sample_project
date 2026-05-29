import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/post.dart';
import '../viewmodels/post_detail_view_model.dart';
import '..//widgets/empty_view.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../state/ui_state.dart';

class PostDetailScreen extends ConsumerWidget {
  final int postId;

  const PostDetailScreen({
    super.key,
    required this.postId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(postDetailViewModelProvider(postId));
    final viewModel = ref.read(postDetailViewModelProvider(postId).notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('投稿詳細'),
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.fetch,
        child: _buildBody(state, viewModel),
      ),
    );
  }

  Widget _buildBody(
    UiState<Post?> state,
    PostDetailViewModel viewModel,
  ) {
    if (state.isLoading) {
      return const LoadingView();
    }

    if (state.error != null) {
      return ErrorView(
        message: state.error!,
        onRetry: viewModel.fetch,
      );
    }

    final post = state.data;

    if (post == null) {
      return const EmptyView();
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(post.title),
        const SizedBox(height: 16),
        Text(post.body),
      ],
    );
  }
}