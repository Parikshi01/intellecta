import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool showEmailForm = false;
  final email = TextEditingController();
  final password = TextEditingController();
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.huge),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(colors: AppColors.heroGradient),
                ),
                alignment: Alignment.center,
                child: Text('i', style: AppTypography.h1.copyWith(color: Colors.white)),
              ).animate().fadeIn().scale(begin: const Offset(0.85, 0.85)),
              const SizedBox(height: AppSpacing.xxl),
              Text('Welcome back', style: AppTypography.displayMedium)
                  .animate()
                  .fadeIn(delay: 100.ms)
                  .slideY(begin: 0.15, end: 0, delay: 100.ms),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Sign in to continue the conversation with the world\'s researchers.',
                style: AppTypography.bodyMedium,
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: AppSpacing.xxxl),

              if (!showEmailForm) ...[
                _socialButton(
                  icon: Symbols.language_rounded,
                  label: 'Continue with Google',
                  onTap: () => context.go('/interests'),
                ),
                const SizedBox(height: AppSpacing.md),
                _socialButton(
                  icon: Icons.apple,
                  label: 'Continue with Apple',
                  onTap: () => context.go('/interests'),
                ),
                const SizedBox(height: AppSpacing.md),
                _socialButton(
                  icon: Symbols.mail_rounded,
                  label: 'Continue with Email',
                  onTap: () => setState(() => showEmailForm = true),
                ),
              ] else ...[
                AppTextField(
                  controller: email,
                  label: 'Email',
                  hint: 'you@university.edu',
                  prefixIcon: Symbols.mail_rounded,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  controller: password,
                  label: 'Password',
                  hint: '••••••••',
                  prefixIcon: Symbols.lock_rounded,
                  obscureText: obscure,
                  suffixIcon: obscure ? Symbols.visibility_rounded : Symbols.visibility_off_rounded,
                  onSuffixTap: () => setState(() => obscure = !obscure),
                ),
                const SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Forgot password?'),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                AppButton(
                  label: 'Sign in',
                  fullWidth: true,
                  onPressed: () => context.go('/interests'),
                ),
              ],

              const Spacer(),

              Center(
                child: RichText(
                  text: TextSpan(
                    style: AppTypography.bodyMedium,
                    children: [
                      const TextSpan(text: "Don't have an account? "),
                      TextSpan(
                        text: 'Sign up',
                        style: AppTypography.labelMedium.copyWith(color: AppColors.accentSoft),
                        recognizer: TapGestureRecognizer()..onTap = () => context.push('/signup'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialButton({required IconData icon, required String label, required VoidCallback onTap}) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: AppColors.textPrimary),
              const SizedBox(width: AppSpacing.sm),
              Text(label, style: AppTypography.button),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1, end: 0, delay: 300.ms);
  }
}