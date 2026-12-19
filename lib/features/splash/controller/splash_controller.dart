import 'dart:async';

import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:get/get.dart';

/// Manages the splash screen timer and transitions to the home route.
class SplashController extends GetxController {
  SplashController({this.delay = const Duration(seconds: 2)});

  final Duration delay;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer(delay, goToHome);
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
