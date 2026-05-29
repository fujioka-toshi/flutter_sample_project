import 'package:flutter_api_sample/core/result.dart';
import 'package:flutter_api_sample/data/datasources/post_api_service.dart';
import 'package:flutter_api_sample/data/models/post_dto.dart';
import 'package:flutter_api_sample/domain/entities/post.dart';
import 'package:flutter_api_sample/domain/repository/post_repository.dart';

class FakePostRepository implements PostRepository {
  FakePostRepository({
    required this.getPostsResult,
    this.getPostDetailResult = const Success(null),
  });

  final Result<List<Post>> getPostsResult;
  final Result<Post?> getPostDetailResult;

  @override
  Future<Result<List<Post>>> getPosts() async => getPostsResult;

  @override
  Future<Result<Post?>> getPostDetail(int id) async => getPostDetailResult;
}

class FakePostApiService extends PostApiService {
  FakePostApiService({
    this.fetchPostsHandler,
    this.fetchPostDetailHandler,
  });

  final Future<List<PostDto>> Function()? fetchPostsHandler;
  final Future<PostDto?> Function(int id)? fetchPostDetailHandler;

  @override
  Future<List<PostDto>> fetchPosts() {
    return fetchPostsHandler!();
  }

  @override
  Future<PostDto?> fetchPostDetail(int id) {
    return fetchPostDetailHandler!(id);
  }
}
