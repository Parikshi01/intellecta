import 'user_model.dart';

class ChatMessage {
  final String id;
  final String text;
  final bool fromMe;
  final String time;
  final bool read;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.fromMe,
    required this.time,
    this.read = false,
  });
}

class ConversationModel {
  final String id;
  final UserModel participant;
  final String lastMessage;
  final String time;
  final int unread;
  final bool online;
  final List<ChatMessage> messages;

  const ConversationModel({
    required this.id,
    required this.participant,
    required this.lastMessage,
    required this.time,
    this.unread = 0,
    this.online = false,
    this.messages = const [],
  });
}
