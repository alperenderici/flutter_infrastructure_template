import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_infrastructure_template/core/router/auto_router.dart';
import 'package:flutter_infrastructure_template/features/auth/application/auth_provider.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_colors.dart';
import 'package:flutter_infrastructure_template/shared/constants/app_constants.dart';
import 'package:flutter_infrastructure_template/shared/extensions/context_extensions.dart';
import 'package:flutter_infrastructure_template/shared/utils/validators.dart';
import 'package:flutter_infrastructure_template/widgets/buttons/loading_button.dart';
import 'package:flutter_infrastructure_template/widgets/forms/custom_text_field.dart';

/// Login form widget
///
/// Displays email and password fields with validation and
/// handles the sign-in process.
class LoginForm extends HookConsumerWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Form key for validation
    final formKey = useMemoized(GlobalKey<FormState>.new);

    // Controllers for text fields
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();

    // Loading state
    final isLoading = useState(false);

    // Auth provider
    final authNotifier = ref.watch(authPageProvider);

    // Handle sign in
    Future<void> handleSignIn() async {
      // Validate form
      if (formKey.currentState?.validate() ?? false) {
        try {
          isLoading.value = true;

          // Attempt sign in
          await authNotifier.signIn(
            emailController.text.trim(),
            passwordController.text,
          );

          // Check if sign in was successful
          final authState = authNotifier.authState;
          if (authState.hasValue && authState.value!.isAuthenticated) {
            // Navigate to dashboard
            if (context.mounted) {
              context.router.replace(const DashboardRoute());
              context.showSuccessSnackBar('Welcome back!');
            }
          } else if (authState.hasError) {
            // Show error
            if (context.mounted) {
              context.showErrorSnackBar(authState.error.toString());
            }
          }
        } catch (e) {
          if (context.mounted) {
            context.showErrorSnackBar('Sign in failed: ${e.toString()}');
          }
        } finally {
          if (context.mounted) {
            isLoading.value = false;
          }
        }
      }
    }

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Email field
          EmailTextField(
            controller: emailController,
            validator: Validators.email,
            textInputAction: TextInputAction.next,
            autofocus: true,
          ),
          const SizedBox(height: kDefaultPadding),

          // Password field
          PasswordTextField(
            controller: passwordController,
            validator: Validators.password,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => handleSignIn(),
          ),
          const SizedBox(height: kDefaultMargin),

          // Forgot password link
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                // TODO: Implement forgot password
                context.showSnackBar('Forgot password feature coming soon');
              },
              child: const Text('Forgot password?'),
            ),
          ),
          const SizedBox(height: kDefaultPadding),

          // Sign in button
          LoadingButton(
            onPressed: handleSignIn,
            text: 'Sign In',
            isLoading: isLoading.value,
            icon: Icons.login,
          ),
          const SizedBox(height: kDefaultPadding),

          // Divider
          Row(
            children: [
              const Expanded(child: Divider()),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kDefaultPadding,
                ),
                child: Text(
                  'OR',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ),
              const Expanded(child: Divider()),
            ],
          ),
          const SizedBox(height: kDefaultPadding),

          // Sign up button
          OutlinedButton.icon(
            onPressed: () {
              // TODO: Implement sign up
              context.showSnackBar('Sign up feature coming soon');
            },
            icon: const Icon(Icons.person_add),
            label: const Text('Create Account'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
