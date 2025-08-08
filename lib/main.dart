import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/post/post_block.dart';
import 'repositories/post_repository.dart';
import 'screens/post_form.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final PostRepository postRepository = PostRepository();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bloc Architecture Demo',
      home: BlocProvider(
        create: (context) => PostBloc(postRepository),
        child: PostForm(),
      ),
    );
  }
}
