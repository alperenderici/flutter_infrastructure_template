import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/core/managers/auth_manager/auth_manager.dart';
import 'package:flutter_infrastructure_template/core/router/auto_router.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_colors.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_constants.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_text_styles.dart';
import 'package:flutter_infrastructure_template/widgets/dialogs/app_dialog.dart';

/// App drawer for mobile navigation
///
/// Displays navigation menu and user profile information.
class AppDrawerWidget extends HookConsumerWidget {
  const AppDrawerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authManagerProvider);
    final user = authState.value?.user;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // User profile header
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primary, AppColors.primaryDark],
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: AppColors.white,
              child: Text(
                user?.initials ?? 'U',
                style: AppTextStyles.heading3.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
            accountName: Text(
              user?.name ?? 'User',
              style: AppTextStyles.bodyLargeBold,
            ),
            accountEmail: Text(
              user?.email ?? '',
              style: AppTextStyles.bodySmall,
            ),
          ),

          // Navigation items
          _DrawerMenuItem(
            icon: Icons.dashboard,
            title: 'Dashboard',
            onTap: () {
              context.router.pop();
              // Auto tabs router will handle navigation
            },
          ),

          _DrawerMenuItem(
            icon: Icons.settings,
            title: 'Settings',
            onTap: () {
              context.router.pop();
            },
          ),

          _DrawerMenuItem(
            icon: Icons.person,
            title: 'Profile',
            onTap: () {
              context.router.pop();
            },
          ),

          const Divider(),

          // Logout
          _DrawerMenuItem(
            icon: Icons.logout,
            title: 'Logout',
            textColor: AppColors.error,
            onTap: () async {
              final confirmed = await ConfirmDialog.show(
                context: context,
                title: 'Logout',
                message: 'Are you sure you want to logout?',
                confirmText: 'Logout',
                isDangerous: true,
              );

              if (confirmed && context.mounted) {
                await ref.read(authManagerProvider.notifier).signOut();
                if (context.mounted) {
                  context.router.replaceAll([const AuthRoute()]);
                }
              }
            },
          ),
        ],
      ),
    );
  }
}

/// Drawer menu item widget
class _DrawerMenuItem extends StatelessWidget {
  const _DrawerMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.textColor,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: textColor ?? AppColors.textPrimary),
      title: Text(
        title,
        style: AppTextStyles.bodyMedium.copyWith(
          color: textColor ?? AppColors.textPrimary,
        ),
      ),
      onTap: onTap,
    );
  }
}
