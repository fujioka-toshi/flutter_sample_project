import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/post_api_service.dart';
import '../../data/repositories/post_repository_impl.dart';
import '../../domain/repository/post_repository.dart';
import '../../domain/usecases/get_post_detail_usecase.dart';
import '../../domain/usecases/get_post_list_usecase.dart';

final postApiServiceProvider = Provider<PostApiService>((ref) {
  return PostApiService();
});

final postRepositoryProvider = Provider<PostRepository>((ref) {
  final apiService = ref.watch(postApiServiceProvider);
  return PostRepositoryImpl(apiService);
});

final getPostUseCaseProvider = Provider<GetPostsUseCase>((ref) {
  final repository = ref.watch(postRepositoryProvider);
  return GetPostsUseCase(repository);
});

final getPostDetailUseCaseProvider = Provider<GetPostDetailUseCase>((ref) {
  final repository = ref.watch(postRepositoryProvider);
  return GetPostDetailUseCase(repository);
});