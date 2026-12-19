import 'package:ecocycle_company/core/routes/app_pages.dart';
import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/auth/model/company_registration.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:ecocycle_company/features/auth/utils/auth_feedback.dart';
import 'package:get/get.dart';

/// Controller for the approved company home screen.
class HomeController extends GetxController {
  HomeController({CompanyAuthService? authService})
    : _injectedAuthService = authService;

  final CompanyAuthService? _injectedAuthService;

  CompanyAuthService get _authService => _injectedAuthService ??
      (Get.isRegistered<CompanyAuthService>()
          ? Get.find<CompanyAuthService>()
          : Get.put<CompanyAuthService>(
              CompanyAuthService(),
              permanent: true,
            ));

  /// Currently signed-in approved company profile.
  CompanyRegistration? get company => _authService.currentCompany.value;

  /// Navigates to the add-product screen when registered.
  void goToAddProduct() {
    final hasRoute = AppPages.pages.any(
      (page) => page.name == AppRoutes.addProduct,
    );
    if (hasRoute) {
      Get.toNamed<void>(AppRoutes.addProduct);
    } else {
      AuthFeedback.show('Add Product screen is not configured yet.');
    }
  }

  /// Signs out the current company session and returns to login.
  void logout() {
    _authService.logout();
    Get.offAllNamed<void>(AppRoutes.login);
  }
}
