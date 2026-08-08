import 'user_model.dart';

class CommentModel {
  final String id;
  final UserModel author;
  final String content;
  final String timeAgo;
  final int likes;
  final List<CommentModel> replies;

  const CommentModel({
    required this.id,
    required this.author,
    required this.content,
    required this.timeAgo,
    this.likes = 0,
    this.replies = const [],
  });
}
