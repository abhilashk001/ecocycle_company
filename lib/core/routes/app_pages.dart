import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/dummy_splash/binding/dummy_splash_binding.dart';
import 'package:ecocycle_company/features/dummy_splash/view/dummy_splash_view.dart';
import 'package:ecocycle_company/features/splash/binding/splash_binding.dart';
import 'package:ecocycle_company/features/splash/view/splash_view.dart';
import 'package:get/get.dart';

/// Registered GetX routes and dependency bindings.
abstract final class AppPages {
  static final List<GetPage<dynamic>> pages = [
    GetPage<void>(
      name: AppRoutes.splash,
      page: SplashView.new,
      binding: SplashBinding(),
    ),
    GetPage<void>(
      name: AppRoutes.dummySplash,
      page: DummySplashView.new,
      binding: DummySplashBinding(),
    ),
  ];
}
