import 'package:ecocycle_company/features/login/controller/login_controller.dart';
import 'package:get/get.dart';

/// Registers dependencies for the login screen.
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(LoginController.new, fenix: true);
  }
}
