import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/auth/model/company_registration.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:ecocycle_company/features/auth/utils/auth_feedback.dart';
import 'package:ecocycle_company/features/auth/utils/auth_validators.dart';
import 'package:ecocycle_company/features/login/widgets/social_login_row.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Callback signature for custom authentication execution.
typedef AuthenticateCallback =
    Future<void> Function(String identifier, String password);

/// Controller managing login state, validation, and authentication actions.
class LoginController extends GetxController {
  LoginController({
    this.loginDelay = const Duration(milliseconds: 500),
    this.onAuthenticate,
    this.onFeedback,
    CompanyAuthService? authService,
  }) : _injectedAuthService = authService;

  final Duration loginDelay;
  final AuthenticateCallback? onAuthenticate;
  final ValueChanged<String>? onFeedback;
  final CompanyAuthService? _injectedAuthService;

  CompanyAuthService get _authService => _injectedAuthService ??
      (Get.isRegistered<CompanyAuthService>()
          ? Get.find<CompanyAuthService>()
          : Get.put<CompanyAuthService>(
              CompanyAuthService(),
              permanent: true,
            ));

  final RxBool isPasswordObscured = true.obs;
  final RxBool isLoading = false.obs;
  final RxnString errorMessage = RxnString();
  final RxnString lastActionMessage = RxnString();

  /// Toggles password field visibility.
  void togglePasswordVisibility() {
    isPasswordObscured.toggle();
  }

  /// Validates that the identifier is a valid email address or phone number.
  String? validateEmailOrPhone(String? value) =>
      AuthValidators.emailOrPhone(value);

  /// Validates password presence and minimum length.
  String? validatePassword(String? value) => AuthValidators.password(value);

  /// Performs approval-checked sign-in with [identifier] and [password].
  Future<void> login({
    required String identifier,
    required String password,
  }) async {
    if (isLoading.value) return;
    errorMessage.value = null;

    final trimmedIdentifier = identifier.trim();

    isLoading.value = true;
    try {
      if (onAuthenticate != null) {
        await onAuthenticate!(trimmedIdentifier, password);
        if (isClosed) return;
        lastActionMessage.value = 'Signed in as $trimmedIdentifier';
        return;
      }

      if (loginDelay > Duration.zero) {
        await Future<void>.delayed(loginDelay);
      }
      if (isClosed) return;

      final result = _authService.login(
        identifier: trimmedIdentifier,
        password: password,
      );

      result.fold(
        onSuccess: (company) {
          lastActionMessage.value = 'Signed in as ${company.companyName}';
          Get.offAllNamed<void>(AppRoutes.home);
        },
        onFailure: (failure) {
          errorMessage.value = failure.message;
          lastActionMessage.value = failure.message;
          _notify(failure.message, isError: true);

          final match = _authService.findByIdentifier(trimmedIdentifier);
          if (match != null &&
              match.password == password &&
              match.status == CompanyApprovalStatus.pending) {
            Get.toNamed<void>(
              AppRoutes.registrationStatus,
              arguments: match.id,
            );
          }
        },
      );
    } finally {
      if (!isClosed) {
        isLoading.value = false;
      }
    }
  }

  /// Handles tapping the "Forgot Password?" action.
  void onForgotPassword() {
    lastActionMessage.value = 'Forgot Password tapped';
    _notify('Password recovery is coming soon.');
  }

  /// Handles tapping one of the social sign-in buttons.
  void onSocialLogin(SocialLoginProvider provider) {
    final providerName = switch (provider) {
      SocialLoginProvider.google => 'Google',
      SocialLoginProvider.apple => 'Apple',
      SocialLoginProvider.github => 'GitHub',
    };
    lastActionMessage.value = 'Continue with $providerName';
    _notify('$providerName sign-in is coming soon.');
  }

  /// Navigates to the company registration screen.
  void onSignUp() {
    lastActionMessage.value = 'Sign up tapped';
    Get.toNamed<void>(AppRoutes.register);
  }

  /// Navigates to the admin approval portal to review pending requests.
  void openAdminPortal() {
    Get.toNamed<void>(AppRoutes.adminApprovals);
  }

  /// Pops the current route when a previous route exists on the navigation stack.
  void goBack() {
    if (Get.key.currentState?.canPop() ?? false) {
      Get.back<void>();
    }
  }

  void _notify(String message, {bool isError = false}) {
    if (onFeedback != null) {
      onFeedback!(message);
      return;
    }
    AuthFeedback.show(message, isError: isError);
  }
}
