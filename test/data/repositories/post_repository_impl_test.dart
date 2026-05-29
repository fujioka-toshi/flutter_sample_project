import 'package:flutter_api_sample/core/result.dart';
import 'package:flutter_api_sample/data/models/post_dto.dart';
import 'package:flutter_api_sample/data/repositories/post_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';

void main() {
  group('PostRepositoryImpl', () {
    const dto = PostDto(
      id: 1,
      userId: 10,
      title: 'title',
      body: 'body',
    );

    test('getPosts が API 成功時に Post 一覧を返す', () async {
      final repository = PostRepositoryImpl(
        FakePostApiService(
          fetchPostsHandler: () async => [dto],
        ),
      );

      final result = await repository.getPosts();

      expect(result, isA<Success>());
      final posts = (result as Success).data as List;
      expect(posts.length, 1);
      expect(posts.first.id, 1);
      expect(posts.first.title, 'title');
    });

    test('getPosts が API 失敗時に Failure を返す', () async {
      final repository = PostRepositoryImpl(
        FakePostApiService(
          fetchPostsHandler: () async => throw Exception('network error'),
        ),
      );

      final result = await repository.getPosts();

      expect(result, isA<Failure>());
      expect((result as Failure).message, '一覧取得に失敗しました');
    });

    test('getPostDetail が API 成功時に Post を返す', () async {
      final repository = PostRepositoryImpl(
        FakePostApiService(
          fetchPostDetailHandler: (id) async => dto,
        ),
      );

      final result = await repository.getPostDetail(1);

      expect(result, isA<Success>());
      final post = (result as Success).data;
      expect(post?.id, 1);
      expect(post?.title, 'title');
    });

    test('getPostDetail が null のとき Success(null) を返す', () async {
      final repository = PostRepositoryImpl(
        FakePostApiService(
          fetchPostDetailHandler: (id) async => null,
        ),
      );

      final result = await repository.getPostDetail(999);

      expect(result, isA<Success>());
      expect((result as Success).data, isNull);
    });

    test('getPostDetail が API 失敗時に Failure を返す', () async {
      final repository = PostRepositoryImpl(
        FakePostApiService(
          fetchPostDetailHandler: (id) async => throw Exception('network error'),
        ),
      );

      final result = await repository.getPostDetail(1);

      expect(result, isA<Failure>());
      expect((result as Failure).message, '詳細取得に失敗しました');
    });
  });
}
