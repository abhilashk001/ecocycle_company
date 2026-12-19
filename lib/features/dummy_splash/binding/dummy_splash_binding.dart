import 'package:ecocycle_company/features/dummy_splash/controller/dummy_splash_controller.dart';
import 'package:get/get.dart';

/// Registers dependencies for the dummy splash screen.
class DummySplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DummySplashController>(DummySplashController.new);
  }
}
