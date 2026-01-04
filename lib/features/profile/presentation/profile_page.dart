import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/core/managers/auth_manager/auth_manager.dart';
import 'package:flutter_infrastructure_template/features/profile/application/profile_provider.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_colors.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_constants.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_text_styles.dart';
import 'package:flutter_infrastructure_template/shared/extensions/context_extensions.dart';
import 'package:flutter_infrastructure_template/widgets/layouts/responsive_layout.dart';

/// Profile page
///
/// Displays user profile information.
@RoutePage()
class ProfilePage extends HookConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final authState = ref.watch(authManagerProvider);
    final user = authState.value?.user;

    if (profile == null) {
      return const Center(child: Text('No profile data available'));
    }

    return ResponsivePadding(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Profile header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(kDefaultPadding * 2),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: context.responsive<double>(
                        mobile: 40,
                        desktop: 60,
                      ),
                      backgroundColor: AppColors.primary,
                      child: Text(
                        user?.initials ?? 'U',
                        style: context
                            .responsive<TextStyle>(
                              mobile: AppTextStyles.heading2,
                              desktop: AppTextStyles.heading1,
                            )
                            .copyWith(color: AppColors.white),
                      ),
                    ),
                    const SizedBox(height: kDefaultPadding),
                    Text(profile.name, style: AppTextStyles.heading2),
                    const SizedBox(height: kDefaultMargin / 2),
                    Text(
                      profile.email,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (user?.role != null) ...[
                      const SizedBox(height: kDefaultPadding),
                      Chip(
                        label: Text(user!.role.displayName),
                        backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                        labelStyle: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: kDefaultPadding),

            // Profile details
            Card(
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      'Profile Details',
                      style: AppTextStyles.bodyLargeBold,
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: const Text('Bio'),
                    subtitle: Text(profile.bio ?? 'No bio provided'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.phone_outlined),
                    title: const Text('Phone'),
                    subtitle: Text(profile.phone ?? 'No phone provided'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.location_on_outlined),
                    title: const Text('Location'),
                    subtitle: Text(profile.location ?? 'No location provided'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: kDefaultPadding),

            // Edit profile button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.showSnackBar('Edit profile feature coming soon');
                },
                icon: const Icon(Icons.edit),
                label: const Text('Edit Profile'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
