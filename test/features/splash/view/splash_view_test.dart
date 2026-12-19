import 'package:ecocycle_company/core/constants/app_constants.dart';
import 'package:ecocycle_company/core/routes/app_pages.dart';
import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:ecocycle_company/features/home/view/home_view.dart';
import 'package:ecocycle_company/features/login/view/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  testWidgets('splash renders without circular loading indicator and goes to login', (
    tester,
  ) async {
    Get.put<CompanyAuthService>(CompanyAuthService(), permanent: true);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.splash,
        getPages: AppPages.pages,
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.recycling), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byType(LoginView), findsOneWidget);
  });

  testWidgets('splash routes directly to home when approved company is authorized', (
    tester,
  ) async {
    final service = Get.put<CompanyAuthService>(
      CompanyAuthService(),
      permanent: true,
    );
    final result = service.submitRegistration(
      companyName: 'EcoLoop Ltd',
      email: 'admin@ecoloop.com',
      phone: '9876543210',
      registrationNumber: 'LIC-901',
      address: '88 Green Avenue',
      category: 'Plastic Recycling',
      password: 'password123',
    );
    final id = result.fold(onSuccess: (v) => v.id, onFailure: (_) => '');
    service.approveCompany(id);
    service.login(identifier: 'admin@ecoloop.com', password: 'password123');

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.splash,
        getPages: AppPages.pages,
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byType(HomeView), findsOneWidget);
    expect(find.text('EcoLoop Ltd'), findsOneWidget);
  });
}
