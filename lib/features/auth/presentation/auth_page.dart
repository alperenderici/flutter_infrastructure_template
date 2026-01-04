import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/features/auth/presentation/widgets/login_form.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_colors.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_constants.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_text_styles.dart';
import 'package:flutter_infrastructure_template/shared/extensions/context_extensions.dart';

/// Authentication page
///
/// This page displays the login form and handles user authentication.
/// The @RoutePage annotation marks this as a route destination for auto_route.
@RoutePage()
class AuthPage extends HookConsumerWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(
              context.responsive<double>(
                mobile: kDefaultPadding,
                tablet: kDefaultPadding * 2,
                desktop: kDefaultPadding * 3,
              ),
            ),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(kDefaultBorderRadius * 2),
              ),
              child: Container(
                width: context.responsive<double>(
                  mobile: double.infinity,
                  tablet: 450,
                  desktop: 500,
                ),
                padding: EdgeInsets.all(
                  context.responsive<double>(
                    mobile: kDefaultPadding * 2,
                    tablet: kDefaultPadding * 2.5,
                    desktop: kDefaultPadding * 3,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // App Logo / Icon
                    Icon(
                      Icons.lock_outlined,
                      size: context.responsive<double>(
                        mobile: 64,
                        tablet: 72,
                        desktop: 80,
                      ),
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: kDefaultPadding),

                    // App Title
                    Text(
                      kAppTitle,
                      style: context.responsive<TextStyle>(
                        mobile: AppTextStyles.heading3,
                        desktop: AppTextStyles.heading2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: kDefaultMargin),

                    // Subtitle
                    Text(
                      'Sign in to your account',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: kDefaultPadding * 2),

                    // Login Form
                    const LoginForm(),

                    const SizedBox(height: kDefaultPadding * 2),

                    // Demo Account Info
                    Container(
                      padding: const EdgeInsets.all(kDefaultPadding),
                      decoration: BoxDecoration(
                        color: AppColors.info.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(
                          kDefaultBorderRadius,
                        ),
                        border: Border.all(
                          color: AppColors.info.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                size: 20,
                                color: AppColors.info,
                              ),
                              const SizedBox(width: kDefaultMargin),
                              Text(
                                'Demo Accounts',
                                style: AppTextStyles.bodySmallBold.copyWith(
                                  color: AppColors.info,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: kDefaultMargin),
                          _buildDemoAccountInfo('Admin', 'admin@example.com'),
                          const SizedBox(height: kDefaultMargin / 2),
                          _buildDemoAccountInfo(
                            'Manager',
                            'manager@example.com',
                          ),
                          const SizedBox(height: kDefaultMargin / 2),
                          _buildDemoAccountInfo('User', 'user@example.com'),
                          const SizedBox(height: kDefaultMargin),
                          Text(
                            'Password: any 6+ characters',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDemoAccountInfo(String role, String email) {
    return Row(
      children: [
        Container(
          width: 80,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            role,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(width: kDefaultMargin),
        Text(email, style: AppTextStyles.bodySmall),
      ],
    );
  }
}
