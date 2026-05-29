import '../../core/result.dart';
import '../entities/post.dart';
import '../repository/post_repository.dart';

class GetPostDetailUseCase {
  final PostRepository repository;

  GetPostDetailUseCase(this.repository);

  Future<Result<Post?>> call(int id) {
    return repository.getPostDetail(id);
  }
}