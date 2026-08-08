import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/dummy/dummy_posts.dart';
import '../../../data/models/post_model.dart';
import 'widgets/feed_post_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late final TabController tabController;
  late List<PostModel> posts;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    posts = List.of(DummyPosts.feed);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  void _toggleLike(int index) {
    final p = posts[index];
    setState(() {
      posts[index] = p.copyWith(liked: !p.liked, likes: p.liked ? p.likes - 1 : p.likes + 1);
    });
  }

  void _toggleBookmark(int index) {
    final p = posts[index];
    setState(() {
      posts[index] = p.copyWith(bookmarked: !p.bookmarked, bookmarks: p.bookmarked ? p.bookmarks - 1 : p.bookmarks + 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: true,
            backgroundColor: AppColors.background.withOpacity(0.92),
            titleSpacing: AppSpacing.lg,
            title: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9),
                    gradient: const LinearGradient(colors: AppColors.heroGradient),
                  ),
                  alignment: Alignment.center,
                  child: Text('i', style: AppTypography.h3.copyWith(color: Colors.white)),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text('Intellecta', style: AppTypography.h3),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Symbols.search_rounded),
                onPressed: () => context.push('/search'),
              ),
              IconButton(
                icon: const Icon(Symbols.mail_outline_rounded),
                onPressed: () => context.push('/messages'),
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(44),
              child: Container(
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: AppColors.divider)),
                ),
                child: TabBar(
                  controller: tabController,
                  tabs: const [Tab(text: 'For You'), Tab(text: 'Following')],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: _fieldsStrip()),

          SliverList.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) => FeedPostCard(
              post: posts[index],
              onLike: () => _toggleLike(index),
              onBookmark: () => _toggleBookmark(index),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _fieldsStrip() {
    final fields = ['All', 'AI', 'Quantum', 'Biology', 'Physics', 'Robotics', 'Space', 'Medicine'];
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        itemCount: fields.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, i) {
          final selected = i == 0;
          final color = i == 0 ? AppColors.accent : AppColors.fieldColor(fields[i]);
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
            decoration: BoxDecoration(
              color: selected ? color.withOpacity(0.16) : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.pill),
              border: Border.all(color: selected ? color : AppColors.border),
            ),
            alignment: Alignment.center,
            child: Text(
              fields[i],
              style: AppTypography.labelMedium.copyWith(
                color: selected ? color : AppColors.textSecondary,
              ),
            ),
          );
        },
      ),
    );
  }
}
