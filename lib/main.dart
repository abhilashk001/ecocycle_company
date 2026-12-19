import 'package:ecocycle_company/core/constants/app_constants.dart';
import 'package:ecocycle_company/core/routes/app_pages.dart';
import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/core/theme/app_theme.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

/// Root Flutter application configured with GetX routing starting at splash.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,
      theme: AppTheme.light,
      initialBinding: BindingsBuilder<void>(() {
        Get.put<CompanyAuthService>(CompanyAuthService(), permanent: true);
      }),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
