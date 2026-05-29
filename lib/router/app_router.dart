import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../presentation/screens/post_detail_screen.dart';
import '../presentation/screens/post_list_screen.dart';

class AppRouteObserver extends NavigatorObserver {
  void _log(String action, Route<dynamic>? route, [Route<dynamic>? previous]) {
    final currentName = route?.settings.name ?? '(unnamed)';
    final previousName = previous?.settings.name ?? '(none)';
    debugPrint('[RouterObserver] $action: current=$currentName, previous=$previousName');
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // 遷移時
    _log('didPush', route, previousRoute);
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // 終了時
    _log('didPop', route, previousRoute);
    super.didPop(route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    // 置き換え時
    _log('didReplace', newRoute, oldRoute);
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // 削除時
    _log('didRemove', route, previousRoute);
    super.didRemove(route, previousRoute);
  }
}

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) {
    debugPrint('[GoRouter.redirect] location=${state.uri}');
    return null;
  },
  observers: [
    AppRouteObserver(),
  ],
  routes: [
    GoRoute(
      name: 'postList',
      path: '/',
      builder: (context, state) => const PostListScreen(),
    ),
    GoRoute(
      name: 'postDetail',
      path: '/posts/:postId',
      builder: (context, state) {
        final postId = int.parse(state.pathParameters['postId']!);
        return PostDetailScreen(postId: postId);
      },
    ),
  ],
);