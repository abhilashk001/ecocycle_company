import 'package:ecocycle_company/features/admin_approval/controller/admin_approval_controller.dart';
import 'package:get/get.dart';

/// Registers dependencies for the admin approval portal screen.
class AdminApprovalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminApprovalController>(
      AdminApprovalController.new,
      fenix: true,
    );
  }
}
