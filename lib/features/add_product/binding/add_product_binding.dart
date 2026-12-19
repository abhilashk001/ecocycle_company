import 'package:ecocycle_company/features/add_product/controller/add_product_controller.dart';
import 'package:get/get.dart';

/// Registers dependencies for the add-product screen.
class AddProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddProductController>(AddProductController.new);
  }
}
