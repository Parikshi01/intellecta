import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_chip.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../data/dummy/dummy_papers.dart';

/// Reader for a single paper: preview surface, inline tool rail
/// (highlight / notes / AI summary / translate / explain / cite),
/// and related-work suggestions.
class PaperReaderScreen extends StatefulWidget {
  const PaperReaderScreen({super.key});

  @override
  State<PaperReaderScreen> createState() => _PaperReaderScreenState();
}

class _PaperReaderScreenState extends State<PaperReaderScreen> {
  int activeTool = -1;

  static const tools = [
    (Symbols.border_color_rounded, 'Highlight'),
    (Symbols.sticky_note_2_rounded, 'Notes'),
    (Symbols.auto_awesome_rounded, 'AI Summary'),
    (Symbols.translate_rounded, 'Translate'),
    (Symbols.lightbulb_rounded, 'Explain'),
    (Symbols.format_quote_rounded, 'Cite'),
  ];

  @override
  Widget build(BuildContext context) {
    final paper = DummyPapers.paper;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Symbols.arrow_back_rounded), onPressed: () => context.pop()),
        title: const Text('Paper'),
        actions: [
          IconButton(icon: const Icon(Symbols.bookmark_border_rounded), onPressed: () {}),
          IconButton(icon: const Icon(Symbols.ios_share_rounded), onPressed: () {}),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                Row(
                  children: [
                    AppBadge(label: paper.field, color: AppColors.fieldColor(paper.field)),
                    const SizedBox(width: AppSpacing.sm),
                    Text('${paper.venue} · ${paper.year}', style: AppTypography.bodySmall),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(paper.title, style: AppTypography.h1),
                const SizedBox(height: AppSpacing.sm),
                Text(paper.authors.join(', '), style: AppTypography.bodyMedium.copyWith(color: AppColors.accentSoft)),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    const Icon(Symbols.format_quote_rounded, size: 16, color: AppColors.textTertiary),
                    const SizedBox(width: 4),
                    Text('${paper.citations} citations', style: AppTypography.bodySmall),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),

                if (activeTool == 2) ...[
                  GlassCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Symbols.auto_awesome_rounded, size: 18, color: AppColors.accentSoft),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'AI Summary: This paper demonstrates fault-tolerant error correction at 105 qubits, '
                            'showing logical error rates fall 2.3× per code-distance step — the first below-threshold '
                            'result at this scale, with implications for scalable quantum hardware roadmaps.',
                            style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary, height: 1.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                ],

                // PDF preview surface
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Abstract', style: AppTypography.h3),
                      const SizedBox(height: AppSpacing.md),
                      _SelectableParagraph(text: paper.abstractText, highlighting: activeTool == 0),
                      const SizedBox(height: AppSpacing.xl),
                      _pageMock(1),
                      const SizedBox(height: AppSpacing.lg),
                      _pageMock(2),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xxl),
                Text('Related Work', style: AppTypography.h3),
                const SizedBox(height: AppSpacing.md),
                ...DummyPapers.relatedPapers.map((p) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Symbols.description_rounded, size: 18, color: AppColors.textTertiary),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.title, style: AppTypography.labelLarge),
                                Text('${p.authors.join(', ')} · ${p.venue} ${p.year}', style: AppTypography.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 100),
              ],
            ),
          ),
          _toolRail(),
        ],
      ),
    );
  }

  Widget _pageMock(int n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(6, (i) {
        final width = i == 5 ? 0.5 : (i.isEven ? 1.0 : 0.9);
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: FractionallySizedBox(
            widthFactor: width,
            child: Container(height: 10, decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(3))),
          ),
        );
      }),
    );
  }

  Widget _toolRail() {
    return Container(
      padding: EdgeInsets.only(
        top: AppSpacing.sm,
        bottom: MediaQuery.of(context).padding.bottom + AppSpacing.sm,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(tools.length, (i) {
          final (icon, label) = tools[i];
          final selected = activeTool == i;
          return InkWell(
            onTap: () => setState(() => activeTool = selected ? -1 : i),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 20, color: selected ? AppColors.accentSoft : AppColors.textSecondary),
                  const SizedBox(height: 2),
                  Text(label, style: AppTypography.labelSmall.copyWith(color: selected ? AppColors.accentSoft : AppColors.textTertiary)),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _SelectableParagraph extends StatelessWidget {
  const _SelectableParagraph({required this.text, required this.highlighting});
  final String text;
  final bool highlighting;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: highlighting ? const EdgeInsets.all(AppSpacing.sm) : EdgeInsets.zero,
      decoration: highlighting
          ? BoxDecoration(
              color: AppColors.warning.withOpacity(0.12),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            )
          : null,
      child: Text(text, style: AppTypography.bodyLarge.copyWith(height: 1.6)),
    );
  }
}
