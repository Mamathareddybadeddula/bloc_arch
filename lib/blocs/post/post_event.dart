import '../../models/post_model.dart';

abstract class PostEvent {}

class CreatePostEvent extends PostEvent {
  final PostModel post;

  CreatePostEvent(this.post);
}
