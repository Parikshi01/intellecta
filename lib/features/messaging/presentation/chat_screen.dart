import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../data/dummy/dummy_messages.dart';
import '../../../data/models/message_model.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.conversationId});
  final String conversationId;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  late List<ChatMessage> messages;
  late ConversationModel conversation;

  @override
  void initState() {
    super.initState();
    conversation = DummyMessages.conversations.firstWhere(
      (c) => c.id == widget.conversationId,
      orElse: () => DummyMessages.conversations.first,
    );
    messages = List.of(conversation.messages);
  }

  void _send() {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      messages.add(ChatMessage(id: 'm${messages.length}', text: text, fromMe: true, time: 'Now', read: false));
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Symbols.arrow_back_rounded), onPressed: () => context.pop()),
        titleSpacing: 0,
        title: Row(
          children: [
            AppAvatar(imageUrl: conversation.participant.avatarUrl, name: conversation.participant.name, size: 34),
            const SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(conversation.participant.name, style: AppTypography.labelLarge),
                Text(
                  conversation.online ? 'Active now' : 'Offline',
                  style: AppTypography.bodySmall.copyWith(color: conversation.online ? AppColors.success : AppColors.textTertiary),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Symbols.call_rounded), onPressed: () {}),
          IconButton(icon: const Icon(Symbols.info_rounded), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.lg),
              itemCount: messages.length,
              itemBuilder: (context, i) => _bubble(messages[i]),
            ),
          ),
          _composer(),
        ],
      ),
    );
  }

  Widget _bubble(ChatMessage m) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: m.fromMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
              decoration: BoxDecoration(
                color: m.fromMe ? AppColors.accent : AppColors.card,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(AppRadius.lg),
                  topRight: const Radius.circular(AppRadius.lg),
                  bottomLeft: Radius.circular(m.fromMe ? AppRadius.lg : 4),
                  bottomRight: Radius.circular(m.fromMe ? 4 : AppRadius.lg),
                ),
              ),
              child: Text(m.text, style: AppTypography.bodyLarge.copyWith(color: m.fromMe ? Colors.white : AppColors.textPrimary)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _composer() {
    return Container(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.sm,
        bottom: MediaQuery.of(context).padding.bottom + AppSpacing.sm,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        children: [
          IconButton(icon: const Icon(Symbols.add_circle_outline_rounded, color: AppColors.textSecondary), onPressed: () {}),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(color: AppColors.border),
              ),
              child: TextField(
                controller: controller,
                style: AppTypography.bodyLarge,
                onSubmitted: (_) => _send(),
                decoration: const InputDecoration(
                  hintText: 'iMessage',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Material(
            color: AppColors.accent,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: _send,
              child: const Padding(
                padding: EdgeInsets.all(AppSpacing.sm + 2),
                child: Icon(Symbols.arrow_upward_rounded, size: 20, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
