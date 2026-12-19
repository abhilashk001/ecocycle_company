import 'dart:async';

import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:get/get.dart';

/// Manages the splash screen timer and transitions to login or company home.
class SplashController extends GetxController {
  SplashController({this.delay = const Duration(seconds: 2)});

  final Duration delay;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer(delay, _resolveNextRoute);
  }

  void _resolveNextRoute() {
    if (isClosed) return;
    final hasApprovedSession =
        Get.isRegistered<CompanyAuthService>() &&
        Get.find<CompanyAuthService>().isCompanyAuthorized;
    if (hasApprovedSession) {
      goToHome();
    } else {
      goToLogin();
    }
  }

  /// Replaces the splash stack with the login route.
  void goToLogin() {
    if (isClosed) return;
    Get.offAllNamed<void>(AppRoutes.login);
  }

  /// Replaces the splash stack with the home route.
  void goToHome() {
    if (isClosed) return;
    Get.offAllNamed<void>(AppRoutes.home);
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
