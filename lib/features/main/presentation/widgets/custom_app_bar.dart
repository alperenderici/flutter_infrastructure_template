import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/core/managers/auth_manager/auth_manager.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_colors.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_text_styles.dart';

/// Custom app bar
///
/// Displays the page title and user profile icon.
class CustomAppBar extends HookConsumerWidget implements PreferredSizeWidget {
  const CustomAppBar({required this.title, super.key});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authManagerProvider);
    final user = authState.value?.user;

    return AppBar(
      title: Text(
        title,
        style: AppTextStyles.heading3.copyWith(color: AppColors.textOnPrimary),
      ),
      actions: [
        // User profile icon
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Center(
            child: CircleAvatar(
              backgroundColor: AppColors.primaryLight,
              child: Text(
                user?.initials ?? 'U',
                style: AppTextStyles.bodySmallBold.copyWith(
                  color: AppColors.textOnPrimary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
