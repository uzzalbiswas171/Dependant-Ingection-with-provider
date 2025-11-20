import '../models/post_model.dart';
import '../services/api_service.dart';

class PostRepository {
  final ApiService api;

  PostRepository(this.api);

  Future<List<PostModel>> fetchPosts() async {
    final data = await api.getJson(
      "https://jsonplaceholder.typicode.com/posts",
    );
    return data.map<PostModel>((json) => PostModel.fromJson(json)).toList();
  }
}
