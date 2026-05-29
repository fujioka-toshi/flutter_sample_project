import '../../core/result.dart';
import '../entities/post.dart';
import '../repository/post_repository.dart';

class GetPostsUseCase {
  final PostRepository repository;

  GetPostsUseCase(this.repository);

  Future<Result<List<Post>>> call() {
    return repository.getPosts();
  }
}