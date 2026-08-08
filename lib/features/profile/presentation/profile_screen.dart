import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_chip.dart';
import '../../../data/dummy/dummy_posts.dart';
import '../../../data/dummy/dummy_users.dart';
import '../../../data/models/user_model.dart';
import '../../home/presentation/widgets/feed_post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = DummyUsers.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: DefaultTabController(
        length: 4,
        child: NestedScrollView(
          headerSliverBuilder: (context, inner) => [
            SliverAppBar(
              pinned: true,
              expandedHeight: 260,
              backgroundColor: AppColors.background,
              leading: const SizedBox.shrink(),
              actions: [
                IconButton(icon: const Icon(Symbols.settings_rounded), onPressed: () => context.push('/settings')),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(imageUrl: user.bannerUrl, fit: BoxFit.cover),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, AppColors.background.withOpacity(0.9), AppColors.background],
                        ),
                      ),
                    ),
                    Positioned(
                      left: AppSpacing.lg,
                      bottom: AppSpacing.lg,
                      right: AppSpacing.lg,
                      child: _profileHeader(user),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(child: _statsRow(user)),
            SliverToBoxAdapter(child: _bioAndSkills(user)),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(
                TabBar(
                  controller: tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  tabs: const [
                    Tab(text: 'Publications'),
                    Tab(text: 'Projects'),
                    Tab(text: 'Interests'),
                    Tab(text: 'Achievements'),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            controller: tabController,
            children: [
              _publicationsTab(),
              _projectsTab(),
              _interestsTab(user),
              _achievementsTab(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileHeader(UserModel user) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        AppAvatar(imageUrl: user.avatarUrl, name: user.name, size: 72, ring: true),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name, style: AppTypography.h2),
                Text(user.handle, style: AppTypography.bodySmall),
              ],
            ),
          ),
        ),
        AppButton(label: 'Edit Profile', variant: AppButtonVariant.secondary, size: AppButtonSize.small, onPressed: () => context.push('/edit-profile')),
      ],
    );
  }

  Widget _statsRow(UserModel user) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.lg),
      child: Row(
        children: [
          _stat('${user.publications}', 'Publications'),
          _stat(_compact(user.citations), 'Citations'),
          _stat(_compact(user.followers), 'Followers'),
          _stat(_compact(user.following), 'Following'),
        ],
      ),
    );
  }

  String _compact(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}K' : '$n';

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: AppTypography.h3),
          const SizedBox(height: 2),
          Text(label, style: AppTypography.bodySmall),
        ],
      ),
    );
  }

  Widget _bioAndSkills(UserModel user) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(user.title, style: AppTypography.labelLarge.copyWith(color: AppColors.accentSoft)),
          const SizedBox(height: 2),
          Text(user.institution, style: AppTypography.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          Text(user.bio, style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary, height: 1.5)),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: user.skills.map((s) => AppChip(label: s)).toList(),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }

  Widget _publicationsTab() {
    final posts = DummyPosts.feed.where((p) => p.type.toString().contains('paper') || p.type.toString().contains('research')).toList();
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: posts.length,
      itemBuilder: (context, i) => FeedPostCard(post: posts[i], onLike: () {}, onBookmark: () {}),
    );
  }

  Widget _projectsTab() {
    final posts = DummyPosts.feed.where((p) => p.type.toString().contains('project')).toList();
    if (posts.isEmpty) return _emptyTab('No projects yet', Symbols.rocket_launch_rounded);
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, i) => FeedPostCard(post: posts[i], onLike: () {}, onBookmark: () {}),
    );
  }

  Widget _interestsTab(UserModel user) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: user.interests
            .map((i) => AppChip(label: i, color: AppColors.fieldColor(i), selected: true))
            .toList(),
      ),
    );
  }

  Widget _achievementsTab() {
    final achievements = [
      ('Top 1% Cited Author', Symbols.workspace_premium_rounded, AppColors.warning),
      ('Open Source Contributor', Symbols.code_rounded, AppColors.success),
      ('Conference Speaker — NeurIPS 2025', Symbols.mic_rounded, AppColors.accent),
      ('Community Mentor', Symbols.diversity_3_rounded, const Color(0xFFEC4899)),
    ];
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: achievements.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, i) {
        final (title, icon, color) = achievements[i];
        return Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(AppRadius.sm)),
                alignment: Alignment.center,
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Text(title, style: AppTypography.labelLarge)),
            ],
          ),
        );
      },
    );
  }

  Widget _emptyTab(String label, IconData icon) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: AppColors.textTertiary),
          const SizedBox(height: AppSpacing.sm),
          Text(label, style: AppTypography.bodyMedium),
        ],
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  _TabBarDelegate(this.tabBar);
  final TabBar tabBar;

  @override
  double get minExtent => 48;
  @override
  double get maxExtent => 48;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(color: AppColors.background, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) => false;
}
