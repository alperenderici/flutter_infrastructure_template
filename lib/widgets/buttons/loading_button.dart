import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_colors.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_text_styles.dart';

/// Elevated button with loading state management
///
/// This widget automatically handles loading state during async operations.
/// It disables the button and shows a loading indicator while processing.
///
/// Example usage:
/// ```dart
/// LoadingButton(
///   onPressed: () async {
///     await saveData();
///   },
///   text: 'Save',
/// )
/// ```
class LoadingButton extends HookWidget {
  const LoadingButton({
    required this.onPressed,
    required this.text,
    this.isLoading = false,
    this.width,
    this.height = 48,
    this.backgroundColor,
    this.textColor,
    this.loadingColor,
    this.icon,
    super.key,
  });

  /// Async callback to execute on button press
  final Future<void> Function()? onPressed;

  /// Button text
  final String text;

  /// External loading state (optional)
  final bool isLoading;

  /// Button width (null for auto)
  final double? width;

  /// Button height
  final double height;

  /// Background color (defaults to primary color)
  final Color? backgroundColor;

  /// Text color (defaults to white)
  final Color? textColor;

  /// Loading indicator color (defaults to white)
  final Color? loadingColor;

  /// Optional icon to show before text
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    // Internal loading state
    final isProcessing = useState(false);

    // Handler for button press
    Future<void> handlePress() async {
      isProcessing.value = true;
      try {
        await onPressed?.call();
      } finally {
        // Only update if widget is still mounted
        if (context.mounted) {
          isProcessing.value = false;
        }
      }
    }

    final isButtonLoading = isLoading || isProcessing.value;
    final isButtonDisabled = isButtonLoading || onPressed == null;

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: isButtonDisabled ? null : handlePress,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.primary,
          foregroundColor: textColor ?? AppColors.textOnPrimary,
          disabledBackgroundColor: (backgroundColor ?? AppColors.primary)
              .withValues(alpha: 0.6),
        ),
        child: isButtonLoading
            ? SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    loadingColor ?? AppColors.textOnPrimary,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    text,
                    style: AppTextStyles.button.copyWith(
                      color: textColor ?? AppColors.textOnPrimary,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Text button variant with loading state
class LoadingTextButton extends HookWidget {
  const LoadingTextButton({
    required this.onPressed,
    required this.text,
    this.isLoading = false,
    this.color,
    this.icon,
    super.key,
  });

  final Future<void> Function()? onPressed;
  final String text;
  final bool isLoading;
  final Color? color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final isProcessing = useState(false);

    Future<void> handlePress() async {
      isProcessing.value = true;
      try {
        await onPressed?.call();
      } finally {
        if (context.mounted) {
          isProcessing.value = false;
        }
      }
    }

    final isButtonLoading = isLoading || isProcessing.value;
    final isButtonDisabled = isButtonLoading || onPressed == null;

    return TextButton(
      onPressed: isButtonDisabled ? null : handlePress,
      style: TextButton.styleFrom(foregroundColor: color ?? AppColors.primary),
      child: isButtonLoading
          ? SizedBox.square(
              dimension: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  color ?? AppColors.primary,
                ),
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18),
                  const SizedBox(width: 4),
                ],
                Text(text),
              ],
            ),
    );
  }
}
