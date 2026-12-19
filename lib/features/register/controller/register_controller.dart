import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:ecocycle_company/features/auth/utils/auth_feedback.dart';
import 'package:ecocycle_company/features/auth/utils/auth_validators.dart';
import 'package:get/get.dart';

/// Controller managing detailed company registration and admin approval submission.
class RegisterController extends GetxController {
  RegisterController({
    this.submitDelay = const Duration(milliseconds: 400),
    CompanyAuthService? authService,
  }) : _injectedAuthService = authService;

  final Duration submitDelay;
  final CompanyAuthService? _injectedAuthService;

  CompanyAuthService get _authService => _injectedAuthService ??
      (Get.isRegistered<CompanyAuthService>()
          ? Get.find<CompanyAuthService>()
          : Get.put<CompanyAuthService>(
              CompanyAuthService(),
              permanent: true,
            ));

  static const List<String> categories = [
    'Plastic Recycling',
    'E-Waste',
    'Paper & Cardboard',
    'Metal & Glass',
    'Mixed Recycling',
  ];

  final RxString selectedCategory = categories.first.obs;
  final RxBool isPasswordObscured = true.obs;
  final RxBool isConfirmPasswordObscured = true.obs;
  final RxBool isSubmitting = false.obs;
  final RxnString errorMessage = RxnString();

  /// Updates the selected recycling category.
  void setCategory(String? category) {
    if (category != null && categories.contains(category)) {
      selectedCategory.value = category;
    }
  }

  /// Toggles visibility of the primary password field.
  void togglePasswordVisibility() => isPasswordObscured.toggle();

  /// Toggles visibility of the confirmation password field.
  void toggleConfirmPasswordVisibility() => isConfirmPasswordObscured.toggle();

  String? validateCompanyName(String? value) => AuthValidators.requiredField(
    value,
    label: 'your company name',
  );

  String? validateEmail(String? value) => AuthValidators.email(value);

  String? validatePhone(String? value) => AuthValidators.phone(value);

  String? validateRegistrationNumber(String? value) =>
      AuthValidators.requiredField(
        value,
        label: 'registration number',
        minLength: 3,
      );

  String? validateAddress(String? value) => AuthValidators.requiredField(
    value,
    label: 'company address',
    minLength: 5,
  );

  String? validatePassword(String? value) => AuthValidators.password(value);

  String? validateConfirmPassword(String? value, String originalPassword) =>
      AuthValidators.confirmPassword(value, originalPassword);

  /// Submits a detailed company registration request to admin.
  Future<void> submitRegistration({
    required String companyName,
    required String email,
    required String phone,
    required String registrationNumber,
    required String address,
    required String password,
  }) async {
    if (isSubmitting.value) return;
    errorMessage.value = null;

    isSubmitting.value = true;
    try {
      if (submitDelay > Duration.zero) {
        await Future<void>.delayed(submitDelay);
      }
      if (isClosed) return;

      final result = _authService.submitRegistration(
        companyName: companyName,
        email: email,
        phone: phone,
        registrationNumber: registrationNumber,
        address: address,
        category: selectedCategory.value,
        password: password,
      );

      result.fold(
        onSuccess: (registration) {
          AuthFeedback.show(
            'Details submitted. Request sent to admin for approval.',
          );
          Get.offNamed<void>(
            AppRoutes.registrationStatus,
            arguments: registration.id,
          );
        },
        onFailure: (failure) {
          errorMessage.value = failure.message;
          AuthFeedback.show(failure.message, isError: true);
        },
      );
    } finally {
      if (!isClosed) {
        isSubmitting.value = false;
      }
    }
  }

  /// Navigates back to the login screen.
  void goBack() {
    if (Get.key.currentState?.canPop() ?? false) {
      Get.back<void>();
    } else {
      Get.offAllNamed<void>(AppRoutes.login);
    }
  }
}
