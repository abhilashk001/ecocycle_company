import 'package:ecocycle_company/features/home/controller/home_controller.dart';
import 'package:get/get.dart';

/// Registers dependencies for the home screen.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(HomeController.new, fenix: true);
  }
}
