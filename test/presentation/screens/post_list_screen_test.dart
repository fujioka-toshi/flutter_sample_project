import 'package:flutter/material.dart';
import 'package:flutter_api_sample/core/result.dart';
import 'package:flutter_api_sample/domain/entities/post.dart';
import 'package:flutter_api_sample/domain/usecases/get_post_list_usecase.dart';
import 'package:flutter_api_sample/presentation/providers/post_providers.dart';
import 'package:flutter_api_sample/presentation/screens/post_list_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';

void main() {
  group('PostListScreen', () {
    final posts = [
      Post(id: 1, userId: 10, title: 'test title', body: 'test body'),
    ];

    Widget buildTestWidget(List<Override> overrides) {
      return ProviderScope(
        overrides: overrides,
        child: const MaterialApp(
          home: PostListScreen(),
        ),
      );
    }

    testWidgets('読み込み中は CircularProgressIndicator を表示する', (tester) async {
      await tester.pumpWidget(
        buildTestWidget([
          getPostUseCaseProvider.overrideWithValue(
            GetPostsUseCase(
              FakePostRepository(getPostsResult: Success(posts)),
            ),
          ),
        ]),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('取得成功時に投稿一覧を表示する', (tester) async {
      await tester.pumpWidget(
        buildTestWidget([
          getPostUseCaseProvider.overrideWithValue(
            GetPostsUseCase(
              FakePostRepository(getPostsResult: Success(posts)),
            ),
          ),
        ]),
      );

      await tester.pumpAndSettle();

      expect(find.text('投稿一覧'), findsOneWidget);
      expect(find.text('test title'), findsOneWidget);
      expect(find.text('test body'), findsOneWidget);
    });

    testWidgets('取得失敗時にエラーメッセージを表示する', (tester) async {
      await tester.pumpWidget(
        buildTestWidget([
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
        ]),
      );

      await tester.pumpAndSettle();

      expect(find.text('一覧取得に失敗しました'), findsOneWidget);
      expect(find.text('再読み込み'), findsOneWidget);
    });

    testWidgets('空一覧のとき EmptyView を表示する', (tester) async {
      await tester.pumpWidget(
        buildTestWidget([
          getPostUseCaseProvider.overrideWithValue(
            GetPostsUseCase(
              FakePostRepository(getPostsResult: const Success([])),
            ),
          ),
        ]),
      );

      await tester.pumpAndSettle();

      expect(find.text('データがありません'), findsOneWidget);
    });
  });
}
