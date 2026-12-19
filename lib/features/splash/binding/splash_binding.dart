import 'package:ecocycle_company/features/splash/controller/splash_controller.dart';
import 'package:get/get.dart';

/// Registers dependencies for the splash screen.
class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(SplashController());
  }
}
