import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/post/post_block.dart';
import '../models/post_model.dart';
import '../blocs/post/post_event.dart';
import '../blocs/post/post_state.dart';

class PostForm extends StatelessWidget {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Post')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: BlocConsumer<PostBloc, PostState>(
          listener: (context, state) {
            if (state is PostSuccess) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text('✅ Post Created')));
            } else if (state is PostFailure) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text('❌ Post Failed')));
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                TextField(controller: titleController, decoration: InputDecoration(labelText: 'Title')),
                TextField(controller: bodyController, decoration: InputDecoration(labelText: 'Body')),
                SizedBox(height: 20),
                if (state is PostLoading)
                  CircularProgressIndicator()
                else
                  ElevatedButton(
                    onPressed: () {
                      final post = PostModel(
                        title: titleController.text,
                        body: bodyController.text,
                      );
                      context.read<PostBloc>().add(CreatePostEvent(post));
                    },
                    child: Text('Submit'),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
