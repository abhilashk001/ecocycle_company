import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:get/get.dart';

/// Controller for the dummy splash screen.
class DummySplashController extends GetxController {
  /// Navigates to the home route and clears previous routes.
  void goToHome() {
    if (isClosed) return;
    Get.offAllNamed<void>(AppRoutes.home);
  }
}
