import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../data/dummy/dummy_posts.dart';
import '../../../data/dummy/dummy_users.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();

  static const recent = ['sparse attention', 'CRISPR delivery', 'quantum error correction', '#NeurIPS2026'];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          titleSpacing: AppSpacing.sm,
          leading: IconButton(icon: const Icon(Symbols.arrow_back_rounded), onPressed: () => context.pop()),
          title: AppSearchBar(
            controller: controller,
            readOnly: false,
            hint: 'Search papers, people, labs, topics…',
            onChanged: (_) => setState(() {}),
          ),
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(44),
            child: TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: [
                Tab(text: 'Papers'),
                Tab(text: 'People'),
                Tab(text: 'Labs'),
                Tab(text: 'Topics'),
                Tab(text: 'Hashtags'),
              ],
            ),
          ),
        ),
        body: controller.text.isEmpty
            ? _recentSearches()
            : const TabBarView(
                children: [
                  _PapersResults(),
                  _PeopleResults(),
                  _PlaceholderResults(label: 'Labs'),
                  _PlaceholderResults(label: 'Topics'),
                  _PlaceholderResults(label: 'Hashtags'),
                ],
              ),
      ),
    );
  }

  Widget _recentSearches() {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text('Recent Searches', style: AppTypography.h3),
        const SizedBox(height: AppSpacing.md),
        ...recent.map((r) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Symbols.history_rounded, color: AppColors.textTertiary),
              title: Text(r, style: AppTypography.bodyLarge),
              trailing: const Icon(Symbols.north_west_rounded, size: 16, color: AppColors.textTertiary),
              onTap: () => setState(() => controller.text = r),
            )),
      ],
    );
  }
}

class _PapersResults extends StatelessWidget {
  const _PapersResults();

  @override
  Widget build(BuildContext context) {
    final papers = DummyPosts.feed.where((p) => p.title != null).toList();
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: papers.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, i) {
        final p = papers[i];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(p.title!, style: AppTypography.labelLarge),
            const SizedBox(height: 2),
            Text('${p.author.name} · ${p.field} · ${p.citationsCount} citations', style: AppTypography.bodySmall),
          ],
        );
      },
    );
  }
}

class _PeopleResults extends StatelessWidget {
  const _PeopleResults();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: DummyUsers.users.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, i) {
        final u = DummyUsers.users[i];
        return Row(
          children: [
            AppAvatar(imageUrl: u.avatarUrl, name: u.name, size: 44),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(u.name, style: AppTypography.labelLarge),
                  Text(u.title, style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PlaceholderResults extends StatelessWidget {
  const _PlaceholderResults({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('No $label results yet', style: AppTypography.bodyMedium),
    );
  }
}
