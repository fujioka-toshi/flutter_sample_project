import 'package:flutter_api_sample/core/result.dart';
import 'package:flutter_api_sample/domain/entities/post.dart';
import 'package:flutter_api_sample/domain/usecases/get_post_detail_usecase.dart';
import 'package:flutter_api_sample/presentation/providers/post_providers.dart';
import 'package:flutter_api_sample/presentation/viewmodels/post_detail_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';
import '../../helpers/view_model_test_helper.dart';

void main() {
  group('PostDetailViewModel', () {
    final post = Post(id: 1, userId: 10, title: 'title', body: 'body');

    test('fetch 成功時に success 状態になる', () async {
      final container = ProviderContainer(
        overrides: [
          getPostDetailUseCaseProvider.overrideWithValue(
            GetPostDetailUseCase(
              FakePostRepository(
                getPostsResult: const Success([]),
                getPostDetailResult: Success(post),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container.read(postDetailViewModelProvider(1));
      await waitUntilViewModelSettled(
        container,
        postDetailViewModelProvider(1),
      );

      final state = container.read(postDetailViewModelProvider(1));
      expect(state.isLoading, isFalse);
      expect(state.error, isNull);
      expect(state.data?.id, post.id);
      expect(state.data?.title, post.title);
    });

    test('fetch 失敗時に error 状態になる', () async {
      final container = ProviderContainer(
        overrides: [
          getPostDetailUseCaseProvider.overrideWithValue(
            GetPostDetailUseCase(
              FakePostRepository(
                getPostsResult: const Success([]),
                getPostDetailResult: Failure(
                  message: '詳細取得に失敗しました',
                  error: Exception('network error'),
                ),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      container.read(postDetailViewModelProvider(1));
      await waitUntilViewModelSettled(
        container,
        postDetailViewModelProvider(1),
      );

      final state = container.read(postDetailViewModelProvider(1));
      expect(state.isLoading, isFalse);
      expect(state.data, isNull);
      expect(state.error, '詳細取得に失敗しました');
    });
  });
}
