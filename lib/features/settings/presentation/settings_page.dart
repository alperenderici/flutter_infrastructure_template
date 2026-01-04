import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_constants.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_text_styles.dart';
import 'package:flutter_infrastructure_template/widgets/layouts/responsive_layout.dart';

/// Settings page
///
/// Displays app settings and preferences.
@RoutePage()
class SettingsPage extends HookConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ResponsivePadding(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Settings', style: AppTextStyles.heading2),
            const SizedBox(height: kDefaultPadding),

            // Appearance section
            Card(
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      'Appearance',
                      style: AppTextStyles.bodyLargeBold,
                    ),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Dark Mode'),
                    subtitle: const Text('Enable dark theme'),
                    value: false,
                    onChanged: (value) {
                      // TODO: Implement theme switching
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: kDefaultPadding),

            // Notifications section
            Card(
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      'Notifications',
                      style: AppTextStyles.bodyLargeBold,
                    ),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Email Notifications'),
                    subtitle: const Text('Receive email updates'),
                    value: true,
                    onChanged: (value) {
                      // TODO: Implement notification settings
                    },
                  ),
                  SwitchListTile(
                    title: const Text('Push Notifications'),
                    subtitle: const Text('Receive push notifications'),
                    value: true,
                    onChanged: (value) {
                      // TODO: Implement notification settings
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: kDefaultPadding),

            // About section
            Card(
              child: Column(
                children: [
                  ListTile(
                    title: Text('About', style: AppTextStyles.bodyLargeBold),
                  ),
                  const Divider(height: 1),
                  const ListTile(
                    title: Text('Version'),
                    subtitle: Text('1.0.0'),
                  ),
                  const ListTile(title: Text('Build'), subtitle: Text('100')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
