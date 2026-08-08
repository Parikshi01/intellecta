import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../data/models/post_model.dart';

/// The universal feed card. Adapts its header label and accent to the
/// post's type (research, paper, project, question, announcement…)
/// while keeping one consistent visual language.
class FeedPostCard extends StatelessWidget {
  const FeedPostCard({
    super.key,
    required this.post,
    required this.onLike,
    required this.onBookmark,
  });

  final PostModel post;
  final VoidCallback onLike;
  final VoidCallback onBookmark;

  String get _typeLabel {
    switch (post.type) {
      case PostType.research:
        return 'Research';
      case PostType.paper:
        return 'Paper';
      case PostType.project:
        return 'Project';
      case PostType.question:
        return 'Question';
      case PostType.announcement:
        return 'Announcement';
      case PostType.conference:
        return 'Conference';
      case PostType.job:
        return 'Opportunity';
      case PostType.funding:
        return 'Funding';
    }
  }

  IconData get _typeIcon {
    switch (post.type) {
      case PostType.research:
        return Symbols.biotech_rounded;
      case PostType.paper:
        return Symbols.description_rounded;
      case PostType.project:
        return Symbols.rocket_launch_rounded;
      case PostType.question:
        return Symbols.help_rounded;
      case PostType.announcement:
        return Symbols.campaign_rounded;
      case PostType.conference:
        return Symbols.groups_rounded;
      case PostType.job:
        return Symbols.work_rounded;
      case PostType.funding:
        return Symbols.paid_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tint = AppColors.fieldColor(post.field);

    return Material(
      color: AppColors.card,
      child: InkWell(
        onTap: () => context.push('/paper/${post.id}'),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.divider)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(tint),
              const SizedBox(height: AppSpacing.md),
              if (post.title != null) ...[
                Text(post.title!, style: AppTypography.h3),
                const SizedBox(height: AppSpacing.sm),
              ],
              Text(
                post.content,
                style: AppTypography.bodyLarge,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
              ),
              if (post.tags.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.xs,
                  children: post.tags
                      .map((t) => Text(t, style: AppTypography.labelMedium.copyWith(color: AppColors.accentSoft)))
                      .toList(),
                ),
              ],
              if (post.hasAiSummary && post.aiSummary != null) ...[
                const SizedBox(height: AppSpacing.md),
                _aiSummaryBadge(post.aiSummary!),
              ],
              if (post.imageUrl != null) ...[
                const SizedBox(height: AppSpacing.md),
                _mediaPreview(post.imageUrl!),
              ],
              if (post.chartAssetHint != null) ...[
                const SizedBox(height: AppSpacing.md),
                _chartStub(tint),
              ],
              const SizedBox(height: AppSpacing.md),
              _actionRow(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(Color tint) {
    return Row(
      children: [
        AppAvatar(imageUrl: post.author.avatarUrl, name: post.author.name, size: 42),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      post.author.name,
                      style: AppTypography.labelLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (post.author.verified) ...[
                    const SizedBox(width: 3),
                    const VerifiedMark(),
                  ],
                  const SizedBox(width: 6),
                  Text('· ${post.timeAgo}', style: AppTypography.bodySmall),
                ],
              ),
              Text(post.author.title, style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        AppBadge(label: _typeLabel, icon: _typeIcon, color: tint),
      ],
    );
  }

  Widget _aiSummaryBadge(String summary) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.accent.withOpacity(0.08),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.accent.withOpacity(0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Symbols.auto_awesome_rounded, size: 16, color: AppColors.accentSoft),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary, height: 1.4),
                children: [
                  TextSpan(text: 'AI Summary  ', style: AppTypography.labelSmall.copyWith(color: AppColors.accentSoft)),
                  TextSpan(text: summary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mediaPreview(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          placeholder: (_, __) => Container(color: AppColors.surface),
          errorWidget: (_, __, ___) => Container(
            color: AppColors.surface,
            child: const Icon(Symbols.image_rounded, color: AppColors.textTertiary),
          ),
        ),
      ),
    );
  }

  /// Stubbed data-viz preview standing in for a real chart/graph render.
  Widget _chartStub(Color tint) {
    final bars = [0.4, 0.65, 0.5, 0.8, 0.95, 1.0];
    return Container(
      height: 140,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(bars.length, (i) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: FractionallySizedBox(
                heightFactor: bars[i],
                alignment: Alignment.bottomCenter,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [tint.withOpacity(0.5), tint],
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _actionRow() {
    return Row(
      children: [
        _action(
          icon: Symbols.favorite_rounded,
          filled: post.liked,
          count: post.likes,
          color: post.liked ? AppColors.error : AppColors.textSecondary,
          onTap: onLike,
        ),
        _action(icon: Symbols.chat_bubble_outline_rounded, count: post.comments, onTap: () {}),
        _action(icon: Symbols.repeat_rounded, count: post.shares, onTap: () {}),
        _action(
          icon: Symbols.format_quote_rounded,
          count: post.citationsCount,
          onTap: () {},
          tooltip: 'Cite',
        ),
        const Spacer(),
        AppIconButton(
          icon: post.bookmarked ? Symbols.bookmark_rounded : Symbols.bookmark_border_rounded,
          selected: post.bookmarked,
          onPressed: onBookmark,
        ),
      ],
    );
  }

  Widget _action({
    required IconData icon,
    required int count,
    required VoidCallback onTap,
    bool filled = false,
    Color color = AppColors.textSecondary,
    String? tooltip,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.sm),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs, horizontal: AppSpacing.xs),
        child: Row(
          children: [
            Icon(icon, size: 18, color: color),
            if (count > 0) ...[
              const SizedBox(width: 4),
              Text(_compact(count), style: AppTypography.bodySmall.copyWith(color: color)),
            ],
          ],
        ),
      ),
    );
  }

  String _compact(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }
}
