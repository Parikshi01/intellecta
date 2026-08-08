import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  String role = 'Student';

  static const roles = ['Student', 'Professor', 'Researcher', 'Engineer', 'Founder'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Symbols.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Create your account', style: AppTypography.displayMedium)
                  .animate()
                  .fadeIn()
                  .slideY(begin: 0.1, end: 0),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Join a network built on knowledge, not popularity.',
                style: AppTypography.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xxxl),

              AppTextField(controller: name, label: 'Full name', hint: 'Ada Lovelace', prefixIcon: Symbols.person_rounded),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(controller: email, label: 'Institutional or personal email', hint: 'ada@university.edu', prefixIcon: Symbols.mail_rounded),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(controller: password, label: 'Password', hint: 'At least 8 characters', prefixIcon: Symbols.lock_rounded, obscureText: true),

              const SizedBox(height: AppSpacing.xxl),
              Text('I am a…', style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: roles.map((r) {
                  final selected = r == role;
                  return ChoiceChip(
                    label: Text(r),
                    selected: selected,
                    onSelected: (_) => setState(() => role = r),
                  );
                }).toList(),
              ),

              const SizedBox(height: AppSpacing.xxxl),
              AppButton(
                label: 'Create account',
                fullWidth: true,
                onPressed: () => context.go('/interests'),
              ),
              const SizedBox(height: AppSpacing.lg),
              Center(
                child: Text.rich(
                  TextSpan(
                    style: AppTypography.bodySmall,
                    children: [
                      const TextSpan(text: 'By continuing, you agree to Intellecta\'s '),
                      TextSpan(text: 'Terms', style: AppTypography.bodySmall.copyWith(color: AppColors.accentSoft)),
                      const TextSpan(text: ' and '),
                      TextSpan(text: 'Privacy Policy', style: AppTypography.bodySmall.copyWith(color: AppColors.accentSoft)),
                      const TextSpan(text: '.'),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }
}
