import 'package:flutter/material.dart';
import 'package:flutter_api_sample/core/result.dart';
import 'package:flutter_api_sample/domain/entities/post.dart';
import 'package:flutter_api_sample/domain/usecases/get_post_detail_usecase.dart';
import 'package:flutter_api_sample/presentation/providers/post_providers.dart';
import 'package:flutter_api_sample/presentation/screens/post_detail_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';

void main() {
  group('PostDetailScreen', () {
    final post = Post(id: 1, userId: 10, title: 'detail title', body: 'detail body');

    Widget buildTestWidget(List<Override> overrides) {
      return ProviderScope(
        overrides: overrides,
        child: MaterialApp(
          home: PostDetailScreen(postId: post.id),
        ),
      );
    }

    testWidgets('読み込み中は CircularProgressIndicator を表示する', (tester) async {
      await tester.pumpWidget(
        buildTestWidget([
          getPostDetailUseCaseProvider.overrideWithValue(
            GetPostDetailUseCase(
              FakePostRepository(
                getPostsResult: const Success([]),
                getPostDetailResult: Success(post),
              ),
            ),
          ),
        ]),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('取得成功時に投稿詳細を表示する', (tester) async {
      await tester.pumpWidget(
        buildTestWidget([
          getPostDetailUseCaseProvider.overrideWithValue(
            GetPostDetailUseCase(
              FakePostRepository(
                getPostsResult: const Success([]),
                getPostDetailResult: Success(post),
              ),
            ),
          ),
        ]),
      );

      await tester.pumpAndSettle();

      expect(find.text('投稿詳細'), findsOneWidget);
      expect(find.text('detail title'), findsOneWidget);
      expect(find.text('detail body'), findsOneWidget);
    });

    testWidgets('取得失敗時にエラーメッセージを表示する', (tester) async {
      await tester.pumpWidget(
        buildTestWidget([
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
        ]),
      );

      await tester.pumpAndSettle();

      expect(find.text('詳細取得に失敗しました'), findsOneWidget);
      expect(find.text('再読み込み'), findsOneWidget);
    });

    testWidgets('投稿が null のとき EmptyView を表示する', (tester) async {
      await tester.pumpWidget(
        buildTestWidget([
          getPostDetailUseCaseProvider.overrideWithValue(
            GetPostDetailUseCase(
              FakePostRepository(
                getPostsResult: const Success([]),
                getPostDetailResult: const Success(null),
              ),
            ),
          ),
        ]),
      );

      await tester.pumpAndSettle();

      expect(find.text('データがありません'), findsOneWidget);
    });
  });
}
