import 'user_model.dart';

enum NotificationType { like, comment, citation, follow, mention, publication, aiDigest, funding }

class NotificationModel {
  final String id;
  final NotificationType type;
  final UserModel? actor;
  final String message;
  final String timeAgo;
  final bool read;
  final String? contextTitle; // e.g. paper title referenced

  const NotificationModel({
    required this.id,
    required this.type,
    this.actor,
    required this.message,
    required this.timeAgo,
    this.read = false,
    this.contextTitle,
  });
}
