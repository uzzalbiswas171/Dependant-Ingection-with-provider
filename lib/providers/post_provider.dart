import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../repositories/post_repository.dart';

class PostProvider extends ChangeNotifier {
  final PostRepository repository;

  PostProvider(this.repository);

  List<PostModel> posts = [];
  bool loading = false;

  Future<void> loadPosts() async {
    loading = true;
    notifyListeners();

    posts = await repository.fetchPosts();

    loading = false;
    notifyListeners();
  }
}
