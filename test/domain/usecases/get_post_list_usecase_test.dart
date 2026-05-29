import 'package:flutter_api_sample/core/result.dart';
import 'package:flutter_api_sample/domain/entities/post.dart';
import 'package:flutter_api_sample/domain/usecases/get_post_list_usecase.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';

void main() {
  group('GetPostsUseCase', () {
    final posts = [
      Post(id: 1, userId: 10, title: 'title', body: 'body'),
    ];

    test('Repository が Success を返すとき同じ結果を返す', () async {
      final useCase = GetPostsUseCase(
        FakePostRepository(getPostsResult: Success(posts)),
      );

      final result = await useCase();

      expect(result, isA<Success<List<Post>>>());
      expect((result as Success<List<Post>>).data, posts);
    });

    test('Repository が Failure を返すとき同じ結果を返す', () async {
      final failure = Failure<List<Post>>(
        message: '一覧取得に失敗しました',
        error: Exception('network error'),
      );
      final useCase = GetPostsUseCase(
        FakePostRepository(getPostsResult: failure),
      );

      final result = await useCase();

      expect(result, isA<Failure<List<Post>>>());
      expect((result as Failure<List<Post>>).message, failure.message);
      expect(result.error, failure.error);
    });
  });
}
