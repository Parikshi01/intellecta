import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_chip.dart';
import '../../../data/dummy/dummy_users.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final controller = TextEditingController();
  String postType = 'Research';
  String field = 'AI';

  static const types = [
    ('Research', Symbols.biotech_rounded),
    ('Paper', Symbols.description_rounded),
    ('Project', Symbols.rocket_launch_rounded),
    ('Question', Symbols.help_rounded),
    ('Announcement', Symbols.campaign_rounded),
  ];

  static const fields = ['AI', 'Physics', 'Chemistry', 'Medicine', 'Biology', 'Computer Science', 'Mathematics', 'Astronomy', 'Engineering'];

  @override
  Widget build(BuildContext context) {
    final user = DummyUsers.currentUser;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Symbols.close_rounded), onPressed: () => context.pop()),
        title: const Text('Create Post'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.lg),
            child: Center(
              child: AppButton(
                label: 'Post',
                size: AppButtonSize.small,
                onPressed: controller.text.trim().isEmpty ? null : () => context.pop(),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Row(
            children: [
              AppAvatar(imageUrl: user.avatarUrl, name: user.name, size: 42),
              const SizedBox(width: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user.name, style: AppTypography.labelLarge),
                  Text(user.title, style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('Post type', style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: types.map((t) {
              final (label, icon) = t;
              return AppChip(label: label, icon: icon, selected: postType == label, onTap: () => setState(() => postType = label));
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('Field', style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: fields.map((f) {
              return AppChip(label: f, selected: field == f, color: AppColors.fieldColor(f), onTap: () => setState(() => field = f));
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.xl),
          TextField(
            controller: controller,
            maxLines: 8,
            style: AppTypography.bodyLarge,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Share a discovery, ask a question, or start a discussion…',
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
              contentPadding: EdgeInsets.zero,
            ),
          ),
          const Divider(color: AppColors.divider),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              _attachAction(Symbols.image_rounded, 'Image'),
              const SizedBox(width: AppSpacing.md),
              _attachAction(Symbols.picture_as_pdf_rounded, 'PDF'),
              const SizedBox(width: AppSpacing.md),
              _attachAction(Symbols.bar_chart_rounded, 'Chart'),
              const SizedBox(width: AppSpacing.md),
              _attachAction(Symbols.link_rounded, 'Link'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _attachAction(IconData icon, String label) {
    return Column(
      children: [
        Material(
          color: AppColors.card,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Icon(icon, size: 20, color: AppColors.textSecondary),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: AppTypography.caption),
      ],
    );
  }
}
