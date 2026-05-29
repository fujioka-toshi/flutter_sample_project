import '../../domain/entities/post.dart';
import '../../domain/repository/post_repository.dart';
import '../datasources/post_api_service.dart';
import '../../core/result.dart';

class PostRepositoryImpl implements PostRepository {
  final PostApiService apiService;

  PostRepositoryImpl(this.apiService);

  @override
  Future<Result<List<Post>>> getPosts() async {
    try {
      final dtoList = await apiService.fetchPosts();
      final posts = dtoList.map((e) => e.toEntity()).toList();
      return Success(posts);
    } catch (e) {
      return Failure(
        message: '一覧取得に失敗しました',
        error: e,
      );
    }
  }

  @override
  Future<Result<Post?>> getPostDetail(int id) async {
    try {
      final dto = await apiService.fetchPostDetail(id);
      return Success(dto?.toEntity());
    } catch (e) {
      return Failure(
        message: '詳細取得に失敗しました',
        error: e,
      );
    }
  }
}