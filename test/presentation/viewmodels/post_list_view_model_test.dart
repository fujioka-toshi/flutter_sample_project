import 'package:flutter_api_sample/core/result.dart';
import 'package:flutter_api_sample/domain/entities/post.dart';
import 'package:flutter_api_sample/domain/usecases/get_post_list_usecase.dart';
import 'package:flutter_api_sample/presentation/providers/post_providers.dart';
import 'package:flutter_api_sample/presentation/viewmodels/post_list_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';
import '../../helpers/view_model_test_helper.dart';

void main() {
  group('PostListViewModel', () {
    final posts = [
      Post(id: 1, userId: 10, title: 'title', body: 'body'),
    ];

    test('fetch 成功時に success 状態になる', () async {
      final container = ProviderContainer(
        overrides: [
          getPostUseCaseProvider.overrideWithValue(
            GetPostsUseCase(
              FakePostRepository(getPostsResult: Success(posts)),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container.read(postListViewModelProvider);
      await waitUntilViewModelSettled(container, postListViewModelProvider);

      final state = container.read(postListViewModelProvider);
      expect(state.isLoading, isFalse);
      expect(state.error, isNull);
      expect(state.data, posts);
    });

    test('fetch 失敗時に error 状態になる', () async {
      final container = ProviderContainer(
        overrides: [
          getPostUseCaseProvider.overrideWithValue(
            GetPostsUseCase(
              FakePostRepository(
                getPostsResult: Failure(
                  message: '一覧取得に失敗しました',
                  error: Exception('network error'),
                ),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container.read(postListViewModelProvider);
      await waitUntilViewModelSettled(container, postListViewModelProvider);

      final state = container.read(postListViewModelProvider);
      expect(state.isLoading, isFalse);
      expect(state.data, isNull);
      expect(state.error, '一覧取得に失敗しました');
    });
  });
}
