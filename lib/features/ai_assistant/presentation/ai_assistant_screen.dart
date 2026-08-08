import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart' show AppSpacing, AppRadius;
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../data/dummy/dummy_users.dart';
import '../../../data/models/ai_message_model.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final controller = TextEditingController();
  final scrollController = ScrollController();
  bool researchMode = false;

  final List<AiChatMessage> messages = [];

  static const suggestedPrompts = [
    'Summarize this paper for me',
    'Explain quantum entanglement simply',
    'Find recent work on sparse attention',
    'Critique my hypothesis',
  ];

  void _send(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      messages.add(AiChatMessage(id: 'u${messages.length}', sender: AiSender.user, text: text));
      messages.add(const AiChatMessage(id: 'typing', sender: AiSender.ai, text: '', isTyping: true));
      controller.clear();
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        messages.removeWhere((m) => m.id == 'typing');
        messages.add(AiChatMessage(
          id: 'a${messages.length}',
          sender: AiSender.ai,
          text: _mockReply(text),
        ));
      });
    });
  }

  String _mockReply(String prompt) {
    return 'Here\'s a research-grade take on "$prompt" — this is a UI placeholder response. '
        'Once connected to a backend, I\'ll pull real citations, summarize papers, and reason step-by-step here.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Symbols.auto_awesome_rounded, color: AppColors.accentSoft, size: 20),
            const SizedBox(width: AppSpacing.sm),
            const Text('Intellecta AI'),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Symbols.history_rounded), onPressed: () {}),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty ? _emptyState() : _conversation(),
          ),
          _composer(),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      children: [
        const SizedBox(height: AppSpacing.xxxl),
        Center(
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(colors: AppColors.heroGradient),
            ),
            alignment: Alignment.center,
            child: const Icon(Symbols.auto_awesome_rounded, color: Colors.white, size: 32),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Center(
          child: Text('Ask me anything about research', style: AppTypography.h2, textAlign: TextAlign.center),
        ),
        const SizedBox(height: AppSpacing.sm),
        Center(
          child: Text(
            'Summarize papers, explain concepts, brainstorm hypotheses.',
            style: AppTypography.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppSpacing.xxxl),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: suggestedPrompts
              .map((p) => _PromptChip(label: p, onTap: () => _send(p)))
              .toList(),
        ),
      ],
    );
  }

  Widget _conversation() {
    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: messages.length,
      itemBuilder: (context, i) => _bubble(messages[i]),
    );
  }

  Widget _bubble(AiChatMessage message) {
    final isUser = message.sender == AiSender.user;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(colors: AppColors.heroGradient),
              ),
              alignment: Alignment.center,
              child: const Icon(Symbols.auto_awesome_rounded, color: Colors.white, size: 15),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
              decoration: BoxDecoration(
                color: isUser ? AppColors.accent : AppColors.card,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(AppRadius.lg),
                  topRight: const Radius.circular(AppRadius.lg),
                  bottomLeft: Radius.circular(isUser ? AppRadius.lg : AppRadius.xs),
                  bottomRight: Radius.circular(isUser ? AppRadius.xs : AppRadius.lg),
                ),
                border: isUser ? null : Border.all(color: AppColors.border),
              ),
              child: message.isTyping ? const _TypingDots() : Text(
                message.text,
                style: AppTypography.bodyLarge.copyWith(color: isUser ? Colors.white : AppColors.textPrimary),
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: AppSpacing.sm),
            AppAvatar(imageUrl: DummyUsers.currentUser.avatarUrl, name: DummyUsers.currentUser.name, size: 30),
          ],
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              _quickAction(Symbols.picture_as_pdf_rounded, 'Upload PDF'),
              const SizedBox(width: AppSpacing.sm),
              _quickAction(Symbols.image_rounded, 'Upload Image'),
              const SizedBox(width: AppSpacing.sm),
              _researchModeToggle(),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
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
                    textInputAction: TextInputAction.send,
                    onSubmitted: _send,
                    decoration: const InputDecoration(
                      hintText: 'Ask Intellecta AI…',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              _micButton(),
              const SizedBox(width: AppSpacing.sm),
              _sendButton(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickAction(IconData icon, String label) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs + 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(label, style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _researchModeToggle() {
    return Material(
      color: researchMode ? AppColors.accent.withOpacity(0.16) : AppColors.card,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: () => setState(() => researchMode = !researchMode),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs + 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Symbols.science_rounded, size: 16, color: researchMode ? AppColors.accentSoft : AppColors.textSecondary),
              const SizedBox(width: 4),
              Text('Research Mode', style: AppTypography.labelSmall.copyWith(color: researchMode ? AppColors.accentSoft : AppColors.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _micButton() {
    return Material(
      color: AppColors.card,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () {},
        child: const Padding(
          padding: EdgeInsets.all(AppSpacing.sm + 2),
          child: Icon(Symbols.mic_rounded, size: 20, color: AppColors.textSecondary),
        ),
      ),
    );
  }

  Widget _sendButton() {
    return Material(
      color: AppColors.accent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => _send(controller.text),
        child: const Padding(
          padding: EdgeInsets.all(AppSpacing.sm + 2),
          child: Icon(Symbols.arrow_upward_rounded, size: 20, color: Colors.white),
        ),
      ),
    );
  }
}

class _PromptChip extends StatelessWidget {
  const _PromptChip({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: Text(label, style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary)),
        ),
      ),
    );
  }
}

class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots> with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 14,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(3, (i) {
              final t = (controller.value + i * 0.2) % 1.0;
              final scale = 0.6 + 0.4 * (1 - (t - 0.5).abs() * 2).clamp(0.0, 1.0);
              return Transform.scale(
                scale: scale,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(color: AppColors.textTertiary, shape: BoxShape.circle),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
