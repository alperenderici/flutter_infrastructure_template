import 'package:flutter/material.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_colors.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_constants.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_text_styles.dart';
import 'package:flutter_infrastructure_template/shared/extensions/context_extensions.dart';

/// Reusable modal dialog widget
///
/// This widget provides a consistent dialog design with
/// optional title, actions, and custom content.
///
/// Example usage:
/// ```dart
/// AppDialog.show(
///   context: context,
///   title: 'Confirm Delete',
///   child: Text('Are you sure you want to delete this item?'),
///   actions: [
///     TextButton(
///       onPressed: () => Navigator.pop(context),
///       child: Text('Cancel'),
///     ),
///     ElevatedButton(
///       onPressed: () {
///         // Delete action
///         Navigator.pop(context);
///       },
///       child: Text('Delete'),
///     ),
///   ],
/// );
/// ```
class AppDialog extends StatelessWidget {
  const AppDialog({
    required this.child,
    this.title,
    this.actions,
    this.width,
    this.height,
    this.padding,
    super.key,
  });

  final Widget child;
  final String? title;
  final List<Widget>? actions;
  final double? width;
  final double? height;
  final EdgeInsets? padding;

  /// Show the dialog
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    String? title,
    List<Widget>? actions,
    double? width,
    double? height,
    EdgeInsets? padding,
    bool barrierDismissible = true,
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black54,
      transitionDuration: kDefaultAnimationDuration,
      pageBuilder: (context, animation1, animation2) {
        return AppDialog(
          title: title,
          actions: actions,
          width: width,
          height: height,
          padding: padding,
          child: child,
        );
      },
      transitionBuilder: (ctx, animation, secondaryAnimation, child) {
        // Fade and scale animation
        return FadeTransition(
          opacity: Tween<double>(begin: 0, end: 1).animate(animation),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.8, end: 1).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final dialogWidth =
        width ??
        context.responsive<double>(
          mobile: context.width * 0.9,
          tablet: 500,
          desktop: 600,
        );

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: dialogWidth,
          height: height,
          constraints: BoxConstraints(maxHeight: context.height * 0.8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(kDefaultBorderRadius * 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Title
              if (title != null)
                Padding(
                  padding:
                      padding ??
                      const EdgeInsets.fromLTRB(
                        kDefaultPadding * 1.5,
                        kDefaultPadding * 1.5,
                        kDefaultPadding * 1.5,
                        kDefaultPadding,
                      ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(title!, style: AppTextStyles.heading3),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.of(context).pop(),
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),

              // Content
              Flexible(
                child: SingleChildScrollView(
                  padding:
                      padding ??
                      const EdgeInsets.symmetric(
                        horizontal: kDefaultPadding * 1.5,
                        vertical: kDefaultPadding,
                      ),
                  child: child,
                ),
              ),

              // Actions
              if (actions != null && actions!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(kDefaultPadding),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      for (var i = 0; i < actions!.length; i++) ...[
                        actions![i],
                        if (i < actions!.length - 1)
                          const SizedBox(width: kDefaultMargin),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Confirmation dialog helper
class ConfirmDialog {
  /// Show a confirmation dialog
  static Future<bool> show({
    required BuildContext context,
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    Color? confirmColor,
    bool isDangerous = false,
  }) async {
    final result = await AppDialog.show<bool>(
      context: context,
      title: title,
      child: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(cancelText),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          style: ElevatedButton.styleFrom(
            backgroundColor: isDangerous
                ? AppColors.error
                : (confirmColor ?? AppColors.primary),
          ),
          child: Text(confirmText),
        ),
      ],
    );
    return result ?? false;
  }
}
