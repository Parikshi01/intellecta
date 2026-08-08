import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_chip.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/dummy/dummy_posts.dart';
import '../../../data/dummy/dummy_users.dart';
import '../../../data/models/user_model.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trendingTopics = ['#QuantumComputing', '#CRISPR', '#LLMs', '#Exoplanets', '#Robotics', '#ClimateModeling'];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Explore'),
        actions: [
          IconButton(icon: const Icon(Symbols.tune_rounded), onPressed: () {}),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: AppSearchBar(onTap: () => context.push('/search')),
          ),
          const SizedBox(height: AppSpacing.xxl),

          const SectionHeader(title: 'Trending Topics', subtitle: 'Hot in the last 24 hours'),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: trendingTopics.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, i) => AppChip(label: trendingTopics[i], icon: Symbols.trending_up_rounded),
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),
          const SectionHeader(title: 'Trending Papers', actionLabel: 'See all'),
          const SizedBox(height: AppSpacing.sm),
          ...List.generate(3, (i) {
            final post = DummyPosts.feed[i];
            return _TrendingPaperTile(
              rank: i + 1,
              title: post.title ?? post.content,
              author: post.author.name,
              field: post.field,
              citations: post.citationsCount,
              onTap: () => context.push('/paper/${post.id}'),
            );
          }),

          const SizedBox(height: AppSpacing.xxl),
          const SectionHeader(title: 'Scientists to Follow', actionLabel: 'See all'),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 190,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: DummyUsers.users.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
              itemBuilder: (context, i) => _ScientistCard(user: DummyUsers.users[i]),
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),
          const SectionHeader(title: 'Research Labs & Universities', actionLabel: 'See all'),
          const SizedBox(height: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Column(
              children: const [
                _LabTile(name: 'MIT CSAIL', field: 'AI · Computer Science', members: '4,200 researchers'),
                _LabTile(name: 'CERN', field: 'Particle Physics', members: '17,000 researchers'),
                _LabTile(name: 'Broad Institute', field: 'Genomics · Medicine', members: '3,100 researchers'),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),
          const SectionHeader(title: 'Upcoming Conferences', actionLabel: 'See all'),
          const SizedBox(height: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: GlassCard(
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(Symbols.groups_rounded, color: AppColors.accentSoft),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('NeurIPS 2026', style: AppTypography.h3),
                        Text('Dec 8–14 · San Diego, CA', style: AppTypography.bodySmall),
                      ],
                    ),
                  ),
                  const Icon(Symbols.chevron_right_rounded, color: AppColors.textTertiary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendingPaperTile extends StatelessWidget {
  const _TrendingPaperTile({
    required this.rank,
    required this.title,
    required this.author,
    required this.field,
    required this.citations,
    required this.onTap,
  });

  final int rank;
  final String title;
  final String author;
  final String field;
  final int citations;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 24,
              child: Text('$rank', style: AppTypography.h3.copyWith(color: AppColors.textTertiary)),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.labelLarge, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text('$author · $field · $citations citations', style: AppTypography.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScientistCard extends StatelessWidget {
  const _ScientistCard({required this.user});
  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppAvatar(imageUrl: user.avatarUrl, name: user.name, size: 48),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Flexible(child: Text(user.name, style: AppTypography.labelLarge, maxLines: 1, overflow: TextOverflow.ellipsis)),
              if (user.verified) const Padding(padding: EdgeInsets.only(left: 3), child: VerifiedMark(size: 12)),
            ],
          ),
          Text(user.title, style: AppTypography.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 6)),
              onPressed: () {},
              child: const Text('Follow', style: TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabTile extends StatelessWidget {
  const _LabTile({required this.name, required this.field, required this.members});
  final String name;
  final String field;
  final String members;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              border: Border.all(color: AppColors.border),
            ),
            alignment: Alignment.center,
            child: const Icon(Symbols.account_balance_rounded, size: 20, color: AppColors.textSecondary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTypography.labelLarge),
                Text('$field · $members', style: AppTypography.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
