import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/dummy/dummy_communities.dart';
import '../../../data/models/community_model.dart';

class CommunitiesScreen extends StatelessWidget {
  const CommunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final joined = DummyCommunities.items.where((c) => c.joined).toList();
    final discover = DummyCommunities.items.where((c) => !c.joined).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Symbols.arrow_back_rounded), onPressed: () => context.pop()),
        title: const Text('Communities'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 40),
        children: [
          const SectionHeader(title: 'Your Communities'),
          ...joined.map((c) => _CommunityTile(community: c)),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'Discover'),
          ...discover.map((c) => _CommunityTile(community: c)),
        ],
      ),
    );
  }
}

class _CommunityTile extends StatelessWidget {
  const _CommunityTile({required this.community});
  final CommunityModel community;

  @override
  Widget build(BuildContext context) {
    final tint = AppColors.fieldColor(community.field);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: CachedNetworkImage(
              imageUrl: community.coverUrl,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(width: 56, height: 56, color: AppColors.surface),
              errorWidget: (_, __, ___) => Container(width: 56, height: 56, color: AppColors.surface),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(community.name, style: AppTypography.labelLarge),
                const SizedBox(height: 2),
                Text(community.description, style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text('${_compact(community.members)} members · ${community.postsToday} posts today', style: AppTypography.caption),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 6),
              side: BorderSide(color: community.joined ? AppColors.border : tint),
              foregroundColor: community.joined ? AppColors.textSecondary : tint,
            ),
            onPressed: () {},
            child: Text(community.joined ? 'Joined' : 'Join', style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }

  String _compact(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(0)}K' : '$n';
}
