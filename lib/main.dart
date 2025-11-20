import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/api_service.dart';
import 'repositories/post_repository.dart';
import 'providers/post_provider.dart';
import 'pages/post_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => ApiService()),
        Provider(
          create: (context) => PostRepository(context.read<ApiService>()),
        ),
        ChangeNotifierProvider(
          create: (context) => PostProvider(context.read<PostRepository>()),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: PostPage());
  }
}
