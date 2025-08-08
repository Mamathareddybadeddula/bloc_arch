import 'package:flutter_bloc/flutter_bloc.dart';
import 'post_event.dart';
import 'post_state.dart';
import '../../repositories/post_repository.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repository;

  PostBloc(this.repository) : super(PostInitial()) {
    on<CreatePostEvent>((event, emit) async {
      emit(PostLoading());
      try {
        final success = await repository.createPost(event.post);
        emit(success ? PostSuccess() : PostFailure());
      } catch (_) {
        emit(PostFailure());
      }
    });
  }
}
