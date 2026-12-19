import 'package:ecocycle_company/features/register/controller/register_controller.dart';
import 'package:get/get.dart';

/// Registers dependencies for the company registration screen.
class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterController>(RegisterController.new, fenix: true);
  }
}
