enum AiSender { user, ai }

class AiChatMessage {
  final String id;
  final AiSender sender;
  final String text;
  final bool isTyping;
  final String? attachmentName;

  const AiChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    this.isTyping = false,
    this.attachmentName,
  });
}
