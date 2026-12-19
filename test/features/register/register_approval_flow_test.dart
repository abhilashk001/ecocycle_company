import 'package:ecocycle_company/core/routes/app_pages.dart';
import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/admin_approval/view/admin_approval_view.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:ecocycle_company/features/home/view/home_view.dart';
import 'package:ecocycle_company/features/login/view/login_view.dart';
import 'package:ecocycle_company/features/register/view/register_view.dart';
import 'package:ecocycle_company/features/register/view/registration_status_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  testWidgets('full company registration, admin approval, and persistent login access flow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    Get.put<CompanyAuthService>(CompanyAuthService(), permanent: true);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.login,
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    // 1. Navigate from Login -> Register via "Sign up".
    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterView), findsOneWidget);

    // 2. Fill detailed company registration form.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Company Name'),
      'EcoCycle Partners',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Business Email'),
      'hello@ecocycle.io',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone Number'),
      '+1 555 234 5678',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Company Registration / License ID'),
      'REG-2026-44',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Company Address'),
      '100 Sustainability Rd, Austin',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'securepass1',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Confirm Password'),
      'securepass1',
    );

    final submitFinder = find.text('Submit for Approval');
    await tester.ensureVisible(submitFinder);
    await tester.tap(submitFinder);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    // 3. Request sent to admin -> lands on RegistrationStatusView (Pending).
    expect(find.byType(RegistrationStatusView), findsOneWidget);
    expect(find.text('Request Sent to Admin'), findsOneWidget);
    expect(find.text('EcoCycle Partners'), findsOneWidget);

    // 4. Open Admin Approval Portal and approve the request.
    await tester.ensureVisible(find.text('Review in Admin Portal'));
    await tester.tap(find.text('Review in Admin Portal'));
    await tester.pumpAndSettle();
    expect(find.byType(AdminApprovalView), findsOneWidget);

    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();
    expect(find.text('Approved'), findsOneWidget);

    // 5. Return to Login and sign in with approved credentials.
    Get.offAllNamed<void>(AppRoutes.login);
    await tester.pumpAndSettle();
    expect(find.byType(LoginView), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email or Phone'),
      'hello@ecocycle.io',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'securepass1',
    );
    await tester.tap(find.text('Login'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    // 6. Approved company gets access to HomeView and can log out & re-enter anytime.
    expect(find.byType(HomeView), findsOneWidget);
    expect(find.text('EcoCycle Partners'), findsOneWidget);
    expect(find.text('Admin Approved'), findsOneWidget);
  });
}
