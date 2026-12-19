import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:get/get.dart';

/// Controller for the home screen.
class HomeController extends GetxController {
  /// Navigates to the add-product screen.
  void goToAddProduct() {
    Get.toNamed<void>(AppRoutes.addProduct);
  }
}
