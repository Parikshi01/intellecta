import 'user_model.dart';

enum PostType { research, paper, project, question, announcement, conference, job, funding }

class PostModel {
  final String id;
  final PostType type;
  final UserModel author;
  final String field; // e.g. "AI", "Physics"
  final String content;
  final String? title; // paper / project title
  final String? imageUrl;
  final String? chartAssetHint; // description used to render a stub chart
  final bool hasAiSummary;
  final String? aiSummary;
  final int likes;
  final int comments;
  final int shares;
  final int citationsCount;
  final int bookmarks;
  final String timeAgo;
  final List<String> tags;
  final bool liked;
  final bool bookmarked;

  const PostModel({
    required this.id,
    required this.type,
    required this.author,
    required this.field,
    required this.content,
    this.title,
    this.imageUrl,
    this.chartAssetHint,
    this.hasAiSummary = false,
    this.aiSummary,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.citationsCount = 0,
    this.bookmarks = 0,
    required this.timeAgo,
    this.tags = const [],
    this.liked = false,
    this.bookmarked = false,
  });

  PostModel copyWith({bool? liked, bool? bookmarked, int? likes, int? bookmarks}) {
    return PostModel(
      id: id,
      type: type,
      author: author,
      field: field,
      content: content,
      title: title,
      imageUrl: imageUrl,
      chartAssetHint: chartAssetHint,
      hasAiSummary: hasAiSummary,
      aiSummary: aiSummary,
      likes: likes ?? this.likes,
      comments: comments,
      shares: shares,
      citationsCount: citationsCount,
      bookmarks: bookmarks ?? this.bookmarks,
      timeAgo: timeAgo,
      tags: tags,
      liked: liked ?? this.liked,
      bookmarked: bookmarked ?? this.bookmarked,
    );
  }
}
