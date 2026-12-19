import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:ecocycle_company/features/auth/widgets/auth_scaffold.dart';
import 'package:ecocycle_company/features/login/controller/login_controller.dart';
import 'package:ecocycle_company/features/login/widgets/auth_text_field.dart';
import 'package:ecocycle_company/features/login/widgets/cosmic_planet_illustration.dart';
import 'package:ecocycle_company/features/login/widgets/gradient_login_button.dart';
import 'package:ecocycle_company/features/login/widgets/social_login_row.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Dark cosmic-themed login screen matching the authentication design.
class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailOrPhoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  LoginController get _controller => Get.isRegistered<LoginController>()
      ? Get.find<LoginController>()
      : Get.put<LoginController>(LoginController());

  @override
  void dispose() {
    _emailOrPhoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    _controller.login(
      identifier: _emailOrPhoneController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    return AuthScaffold(
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    _TopBar(
                      onBack: controller.goBack,
                      onAdminTap: controller.openAdminPortal,
                    ),
                    const SizedBox(height: 20),
                    const _LoginHeader(),
                    const SizedBox(height: 34),
                    AuthTextField(
                      controller: _emailOrPhoneController,
                      hintText: 'Email or Phone',
                      prefixIcon: Icons.person_outline_rounded,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [
                        AutofillHints.username,
                        AutofillHints.email,
                      ],
                      validator: controller.validateEmailOrPhone,
                    ),
                    const SizedBox(height: 14),
                    Obx(
                      () => AuthTextField(
                        controller: _passwordController,
                        hintText: 'Password',
                        prefixIcon: Icons.mail_outline_rounded,
                        obscureText: controller.isPasswordObscured.value,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.password],
                        validator: controller.validatePassword,
                        onFieldSubmitted: (_) => _handleSubmit(),
                        suffixIcon: IconButton(
                          onPressed: controller.togglePasswordVisibility,
                          tooltip: controller.isPasswordObscured.value
                              ? 'Show password'
                              : 'Hide password',
                          icon: Icon(
                            controller.isPasswordObscured.value
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.authTextSecondary,
                            size: 21,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: controller.onForgotPassword,
                        borderRadius: BorderRadius.circular(8),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 4,
                          ),
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(
                              color: AppColors.authAccent,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Obx(() {
                      final error = controller.errorMessage.value;
                      if (error == null || error.isEmpty) {
                        return const SizedBox(height: 24);
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 12, bottom: 14),
                        child: Text(
                          error,
                          style: const TextStyle(
                            color: Color(0xFFFF6B6B),
                            fontSize: 13,
                          ),
                        ),
                      );
                    }),
                    Obx(
                      () => GradientLoginButton(
                        label: 'Login',
                        isLoading: controller.isLoading.value,
                        onPressed: _handleSubmit,
                      ),
                    ),
                    const SizedBox(height: 28),
                    const _OrContinueDivider(),
                    const SizedBox(height: 22),
                    SocialLoginRow(onProviderTap: controller.onSocialLogin),
                    const Spacer(),
                    const SizedBox(height: 24),
                    _SignUpFooter(onSignUp: controller.onSignUp),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onBack, required this.onAdminTap});

  final VoidCallback onBack;
  final VoidCallback onAdminTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: onBack,
          borderRadius: BorderRadius.circular(12),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 2, vertical: 8),
            child: Icon(
              Icons.arrow_back,
              color: AppColors.authTextPrimary,
              size: 22,
            ),
          ),
        ),
        InkWell(
          onTap: onAdminTap,
          borderRadius: BorderRadius.circular(999),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.admin_panel_settings_outlined,
                  color: AppColors.authTextMuted,
                  size: 16,
                ),
                SizedBox(width: 5),
                Text(
                  'Admin',
                  style: TextStyle(
                    color: AppColors.authTextMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  'Welcome\nBack!',
                  style: TextStyle(
                    color: AppColors.authTextPrimary,
                    fontSize: 33,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Sign in to your account',
                style: TextStyle(
                  color: AppColors.authTextSecondary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8),
        CosmicPlanetIllustration(size: 132),
      ],
    );
  }
}

class _OrContinueDivider extends StatelessWidget {
  const _OrContinueDivider();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: Divider(color: AppColors.authBorder, thickness: 1, height: 1),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'or continue with',
            style: TextStyle(
              color: AppColors.authTextMuted,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Expanded(
          child: Divider(color: AppColors.authBorder, thickness: 1, height: 1),
        ),
      ],
    );
  }
}

class _SignUpFooter extends StatelessWidget {
  const _SignUpFooter({required this.onSignUp});

  final VoidCallback onSignUp;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Text(
            "Don't have an account? ",
            style: TextStyle(
              color: AppColors.authTextMuted,
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
            ),
          ),
          InkWell(
            onTap: onSignUp,
            borderRadius: BorderRadius.circular(6),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 2, vertical: 4),
              child: Text(
                'Sign up',
                style: TextStyle(
                  color: AppColors.authAccent,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
