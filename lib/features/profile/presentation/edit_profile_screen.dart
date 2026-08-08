import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_avatar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_chip.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../data/dummy/dummy_users.dart';
import '../../../data/models/user_model.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final name = TextEditingController(text: DummyUsers.currentUser.name);
  late final title = TextEditingController(text: DummyUsers.currentUser.title);
  late final institution = TextEditingController(text: DummyUsers.currentUser.institution);
  late final bio = TextEditingController(text: DummyUsers.currentUser.bio);
  late final Set<String> skills = {...DummyUsers.currentUser.skills};

  @override
  Widget build(BuildContext context) {
    final user = DummyUsers.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Symbols.close_rounded), onPressed: () => context.pop()),
        title: const Text('Edit Profile'),
        actions: [
          TextButton(onPressed: () => context.pop(), child: const Text('Save')),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          _photosCard(user),
          const SizedBox(height: AppSpacing.xl),
          _sectionCard(
            title: 'Basic Info',
            children: [
              AppTextField(controller: name, label: 'Full name', prefixIcon: Symbols.person_rounded),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(controller: title, label: 'Title / role', prefixIcon: Symbols.badge_rounded),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(controller: institution, label: 'Institution', prefixIcon: Symbols.account_balance_rounded),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          _sectionCard(
            title: 'About',
            children: [
              AppTextField(controller: bio, label: 'Bio', maxLines: 4),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          _sectionCard(
            title: 'Skills',
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  ...skills.map((s) => AppChip(
                        label: s,
                        selected: true,
                        icon: Symbols.close_rounded,
                        onTap: () => setState(() => skills.remove(s)),
                      )),
                  AppChip(
                    label: 'Add skill',
                    icon: Symbols.add_rounded,
                    onTap: () => setState(() => skills.add('New Skill')),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          _sectionCard(
            title: 'Research Interests',
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: user.interests
                    .map((i) => AppChip(label: i, selected: true, color: AppColors.fieldColor(i)))
                    .toList(),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxxl),
          AppButton(label: 'Save Changes', fullWidth: true, onPressed: () => context.pop()),
          const SizedBox(height: AppSpacing.md),
          AppButton(label: 'Cancel', fullWidth: true, variant: AppButtonVariant.ghost, onPressed: () => context.pop()),
        ],
      ),
    );
  }

  Widget _photosCard(UserModel user) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Stack(
          children: [
            Positioned.fill(
              child: CachedNetworkImage(imageUrl: user.bannerUrl, fit: BoxFit.cover),
            ),
            Positioned.fill(
              child: Container(color: AppColors.scrim(0.35)),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: _editBadge(Symbols.photo_camera_rounded),
            ),
            Positioned(
              left: AppSpacing.lg,
              bottom: AppSpacing.lg,
              child: Stack(
                children: [
                  AppAvatar(imageUrl: user.avatarUrl, name: user.name, size: 64, ring: true),
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: _editBadge(Symbols.edit_rounded, size: 26),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _editBadge(IconData icon, {double size = 30}) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Icon(icon, size: size * 0.5, color: Colors.white),
    );
  }

  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.h3),
          const SizedBox(height: AppSpacing.lg),
          ...children,
        ],
      ),
    );
  }
}
