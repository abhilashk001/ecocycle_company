import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/admin_approval/binding/admin_approval_binding.dart';
import 'package:ecocycle_company/features/admin_approval/view/admin_approval_view.dart';
import 'package:ecocycle_company/features/dummy_splash/binding/dummy_splash_binding.dart';
import 'package:ecocycle_company/features/dummy_splash/view/dummy_splash_view.dart';
import 'package:ecocycle_company/features/home/binding/home_binding.dart';
import 'package:ecocycle_company/features/home/view/home_view.dart';
import 'package:ecocycle_company/features/login/binding/login_binding.dart';
import 'package:ecocycle_company/features/login/view/login_view.dart';
import 'package:ecocycle_company/features/register/binding/register_binding.dart';
import 'package:ecocycle_company/features/register/view/register_view.dart';
import 'package:ecocycle_company/features/register/view/registration_status_view.dart';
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
    GetPage<void>(
      name: AppRoutes.login,
      page: LoginView.new,
      binding: LoginBinding(),
    ),
    GetPage<void>(
      name: AppRoutes.register,
      page: RegisterView.new,
      binding: RegisterBinding(),
    ),
    GetPage<void>(
      name: AppRoutes.registrationStatus,
      page: RegistrationStatusView.new,
    ),
    GetPage<void>(
      name: AppRoutes.adminApprovals,
      page: AdminApprovalView.new,
      binding: AdminApprovalBinding(),
    ),
    GetPage<void>(
      name: AppRoutes.home,
      page: HomeView.new,
      binding: HomeBinding(),
    ),
  ];
}
