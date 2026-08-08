import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final Set<String> selected = {'AI', 'Computer Science'};

  static const fields = [
    ('AI', Symbols.smart_toy_rounded),
    ('Physics', Symbols.satellite_alt_rounded),
    ('Chemistry', Symbols.science_rounded),
    ('Medicine', Symbols.health_and_safety_rounded),
    ('Biology', Symbols.biotech_rounded),
    ('Computer Science', Symbols.terminal_rounded),
    ('Economics', Symbols.trending_up_rounded),
    ('Mathematics', Symbols.functions_rounded),
    ('Astronomy', Symbols.public_rounded),
    ('Engineering', Symbols.precision_manufacturing_rounded),
    ('Quantum', Symbols.blur_on_rounded),
    ('Robotics', Symbols.smart_toy_rounded),
    ('Space', Symbols.rocket_launch_rounded),
    ('Neuroscience', Symbols.psychology_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('What are you into?', style: AppTypography.displayMedium)
                  .animate()
                  .fadeIn()
                  .slideY(begin: 0.1, end: 0),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Pick a few fields — we\'ll tune your feed and suggest people to follow.',
                style: AppTypography.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xxxl),
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.md,
                    children: List.generate(fields.length, (i) {
                      final (label, icon) = fields[i];
                      final isSelected = selected.contains(label);
                      final tint = AppColors.fieldColor(label);
                      return _InterestChip(
                        label: label,
                        icon: icon,
                        selected: isSelected,
                        color: tint,
                        onTap: () => setState(() {
                          isSelected ? selected.remove(label) : selected.add(label);
                        }),
                      ).animate().fadeIn(delay: (40 * i).ms).scale(
                            begin: const Offset(0.9, 0.9),
                            delay: (40 * i).ms,
                          );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                '${selected.length} selected · choose at least 3',
                style: AppTypography.bodySmall,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: 'Continue',
                fullWidth: true,
                onPressed: selected.length >= 3 ? () => context.go('/home') : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InterestChip extends StatelessWidget {
  const _InterestChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? color.withOpacity(0.16) : AppColors.card,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: selected ? color : AppColors.border, width: selected ? 1.4 : 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: selected ? color : AppColors.textSecondary),
              const SizedBox(width: AppSpacing.sm),
              Text(
                label,
                style: AppTypography.labelLarge.copyWith(
                  color: selected ? Colors.white : AppColors.textSecondary,
                ),
              ),
              if (selected) ...[
                const SizedBox(width: AppSpacing.xs),
                Icon(Symbols.check_circle_rounded, size: 16, color: color),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
