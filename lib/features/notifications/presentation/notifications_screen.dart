import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../data/dummy/dummy_notifications.dart';
import '../../../data/models/notification_model.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  IconData _iconFor(NotificationType type) {
    switch (type) {
      case NotificationType.like:
        return Symbols.favorite_rounded;
      case NotificationType.comment:
        return Symbols.chat_bubble_rounded;
      case NotificationType.citation:
        return Symbols.format_quote_rounded;
      case NotificationType.follow:
        return Symbols.person_add_rounded;
      case NotificationType.mention:
        return Symbols.alternate_email_rounded;
      case NotificationType.publication:
        return Symbols.description_rounded;
      case NotificationType.aiDigest:
        return Symbols.auto_awesome_rounded;
      case NotificationType.funding:
        return Symbols.paid_rounded;
    }
  }

  Color _colorFor(NotificationType type) {
    switch (type) {
      case NotificationType.like:
        return AppColors.error;
      case NotificationType.citation:
        return AppColors.accent;
      case NotificationType.follow:
        return AppColors.success;
      case NotificationType.aiDigest:
        return AppColors.accentSoft;
      case NotificationType.funding:
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('Notifications'),
          actions: [
            IconButton(icon: const Icon(Symbols.done_all_rounded), onPressed: () {}),
            const SizedBox(width: AppSpacing.sm),
          ],
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(44),
            child: TabBar(
              tabs: [
                Tab(text: 'All'),
                Tab(text: 'Citations'),
                Tab(text: 'Mentions'),
              ],
            ),
          ),
        ),
        body: ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          itemCount: DummyNotifications.items.length,
          separatorBuilder: (_, __) => const Divider(height: 1, indent: AppSpacing.lg, endIndent: AppSpacing.lg),
          itemBuilder: (context, i) {
            final n = DummyNotifications.items[i];
            return _tile(n);
          },
        ),
      ),
    );
  }

  Widget _tile(NotificationModel n) {
    return Container(
      color: n.read ? Colors.transparent : AppColors.accent.withOpacity(0.05),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (n.actor != null)
            AppAvatar(imageUrl: n.actor!.avatarUrl, name: n.actor!.name, size: 44)
          else
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _colorFor(n.type).withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(_iconFor(n.type), color: _colorFor(n.type), size: 20),
            ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary),
                    children: [
                      if (n.actor != null)
                        TextSpan(text: '${n.actor!.name} ', style: AppTypography.labelLarge),
                      TextSpan(text: n.message),
                    ],
                  ),
                ),
                if (n.contextTitle != null) ...[
                  const SizedBox(height: 2),
                  Text(n.contextTitle!, style: AppTypography.bodySmall.copyWith(color: AppColors.accentSoft), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
                const SizedBox(height: 4),
                Text(n.timeAgo, style: AppTypography.bodySmall),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.sm, top: 4),
            child: Icon(_iconFor(n.type), size: 14, color: _colorFor(n.type)),
          ),
        ],
      ),
    );
  }
}
