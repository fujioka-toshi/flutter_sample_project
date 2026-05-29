import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/post.dart';
import '../viewmodels/post_list_view_model.dart';
import '../widgets/empty_view.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../state/ui_state.dart';

class PostListScreen extends ConsumerWidget {
  const PostListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(postListViewModelProvider);
    final viewModel = ref.read(postListViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('投稿一覧'),
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.fetch,
        child: _buildBody(context, state, viewModel)
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    UiState<List<Post>> state,
    PostListViewModel viewModel,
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
    final posts = state.data ?? [];
    if (posts.isEmpty) {
      return const EmptyView();
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: posts.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final post = posts[index];

        return ListTile(
          title: Text(post.title),
          subtitle: Text(post.body),
          onTap: () => context.push('/posts/${post.id}'),
        );
      },
    );
  }
}