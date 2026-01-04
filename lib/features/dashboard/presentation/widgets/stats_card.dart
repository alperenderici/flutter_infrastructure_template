import 'package:flutter/material.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_constants.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_text_styles.dart';

/// Statistics card widget
///
/// Displays a metric with an icon and color.
class StatsCard extends StatelessWidget {
  const StatsCard({
    required this.title,
    required this.value,
    required this.icon,
    this.color = Colors.blue,
    super.key,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 32),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
              ],
            ),
            const SizedBox(height: kDefaultPadding),
            Text(value, style: AppTextStyles.heading2.copyWith(color: color)),
            const SizedBox(height: kDefaultMargin / 2),
            Text(title, style: AppTextStyles.bodyMedium),
          ],
        ),
      ),
    );
  }
}
