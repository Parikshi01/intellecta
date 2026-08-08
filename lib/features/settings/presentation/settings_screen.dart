import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool pushNotifications = true;
  bool aiDigest = true;
  bool publicProfile = true;
  bool darkMode = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Symbols.arrow_back_rounded), onPressed: () => context.pop()),
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          _group('Account', [
            _navTile(Symbols.person_rounded, 'Edit Profile', onTap: () => context.push('/edit-profile')),
            _navTile(Symbols.lock_rounded, 'Privacy & Security'),
            _navTile(Symbols.badge_rounded, 'Verification'),
          ]),
          _group('Preferences', [
            _switchTile(Symbols.notifications_rounded, 'Push Notifications', pushNotifications, (v) => setState(() => pushNotifications = v)),
            _switchTile(Symbols.auto_awesome_rounded, 'Weekly AI Digest', aiDigest, (v) => setState(() => aiDigest = v)),
            _switchTile(Symbols.public_rounded, 'Public Profile', publicProfile, (v) => setState(() => publicProfile = v)),
            _switchTile(Symbols.dark_mode_rounded, 'Dark Mode', darkMode, (v) => setState(() => darkMode = v)),
          ]),
          _group('Content', [
            _navTile(Symbols.interests_rounded, 'Research Interests'),
            _navTile(Symbols.block_rounded, 'Blocked Accounts'),
            _navTile(Symbols.language_rounded, 'Language'),
          ]),
          _group('Support', [
            _navTile(Symbols.help_rounded, 'Help Center'),
            _navTile(Symbols.description_rounded, 'Terms of Service'),
            _navTile(Symbols.privacy_tip_rounded, 'Privacy Policy'),
            _navTile(Symbols.info_rounded, 'About Intellecta'),
          ]),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(foregroundColor: AppColors.error, side: const BorderSide(color: AppColors.error)),
              onPressed: () => context.go('/login'),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Text('Log Out'),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          Center(child: Text('Intellecta v1.0.0', style: AppTypography.caption)),
          const SizedBox(height: AppSpacing.xxxl),
        ],
      ),
    );
  }

  Widget _group(String title, List<Widget> tiles) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
            child: Text(title.toUpperCase(), style: AppTypography.labelSmall),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(children: tiles),
          ),
        ],
      ),
    );
  }

  Widget _navTile(IconData icon, String label, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, size: 20, color: AppColors.textSecondary),
      title: Text(label, style: AppTypography.bodyLarge),
      trailing: const Icon(Symbols.chevron_right_rounded, size: 18, color: AppColors.textTertiary),
      onTap: onTap ?? () {},
    );
  }

  Widget _switchTile(IconData icon, String label, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      secondary: Icon(icon, size: 20, color: AppColors.textSecondary),
      title: Text(label, style: AppTypography.bodyLarge),
      value: value,
      activeColor: AppColors.accent,
      onChanged: onChanged,
    );
  }
}
